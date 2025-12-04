// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;
//https://sepolia.etherscan.io/address/0x8bD39d554dC654c0FD09A08bB4B300166D129B2d#code
abstract contract ArrayStorage {
    uint256[] private array;

    function collide() external virtual;

    function getArray() external view returns (uint256[] memory) {
        return array;
    }
}

contract StorageCollider is ArrayStorage {
    function collide() external override {
        uint256 length = 13;

        assembly {

            sstore(0, length)

            let dataStart := keccak256(0, 32)


            for { let i := 0 } lt(i, length) { i := add(i, 1) } {
                let value := add(i, 1)

                let elementSlot := add(dataStart, i)
                sstore(elementSlot, value)
            }
        }
    }
}