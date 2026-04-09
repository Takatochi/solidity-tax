// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
// https://sepolia.etherscan.io/address/0x7F247C6735C632b3dd683EB573818a1dAb13421A#code
interface IWhitelist {
    function addToWhitelist(address candidate) external;
    function removeFromWhitelist(address candidate) external;
}

abstract contract BaseToken is IWhitelist, ERC20 {
    mapping(address => bool) internal _whitelist;
    uint8 private _decimals;

    constructor(string memory name, string memory symbol, uint8 decimals) ERC20(name, symbol) {
        _decimals = decimals;
    }

    function mintTo(address account, uint256 amount) external virtual {}
    function addToWhitelist(address candidate) external virtual override {}
    function removeFromWhitelist(address candidate) external virtual override {}

    function isMember(address account) public view returns (bool) {
        return _whitelist[account];
    }

    function decimals() public view override returns (uint8) {
        return _decimals;
    }

    function _beforeTokenTransfer(address from, address to, uint256 amount) internal virtual {}
}

contract MyToken is BaseToken {
    address private _owner;

    constructor() BaseToken("My Token", "MT", 4) {
        _owner = msg.sender;
    }

    function owner() external view returns (address) {
        return _owner;
    }

    function transferOwnership(address newOwner_) external {
        require(msg.sender == _owner, "Not owner");
        _owner = newOwner_;
    }

    modifier onlyOwner() {
        require(msg.sender == _owner, "Not owner");
        _;
    }

    modifier onlyWhitelistedOrEOA(address to) {
        uint256 size;
        assembly {
            size := extcodesize(to)
        }
        if (size > 0 && to != address(0xdEaD) && !_whitelist[to]) {
            revert("Token transfer to non-whitelisted contract");
        }
        _;
    }

    function mintTo(address account, uint256 amount) external override onlyOwner {
        _mint(account, amount);
    }

    function addToWhitelist(address candidate) external override onlyOwner {
        _whitelist[candidate] = true;
    }

    function removeFromWhitelist(address candidate) external override onlyOwner {
        _whitelist[candidate] = false;
    }

    function transfer(address to, uint256 amount)
    public
    override
    onlyWhitelistedOrEOA(to)
    returns (bool)
    {
        return super.transfer(to, amount);
    }

    function transferFrom(
        address from,
        address to,
        uint256 amount
    )
    public
    override
    onlyWhitelistedOrEOA(to)
    returns (bool)
    {
        return super.transferFrom(from, to, amount);
    }
}