// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;
//https://sepolia.etherscan.io/address/0x94bA1FBe0ff9c96EEdC9eA4b8cb50c63ef16B2AE#code
struct Point {
    uint256 x;
    uint256 y;
}

contract UintStorage {
    uint256 private one;
    mapping(uint256 => Point) private pointMap;

    constructor() {
        one = 1;
        pointMap[12] = Point(12, 12);
    }

    function setNewValues(uint256 first, Point calldata point) external virtual {}

    function getStorageValuesSum() external view returns (uint256) {
        return one + pointMap[12].x + pointMap[12].y;
    }

    function getMapValue(uint256 key) external view returns (Point memory) {
        return pointMap[key];
    }
}

contract StrangeCalculator is UintStorage {
    function setNewValues(uint256 first, Point calldata point) external override {

        uint256 px = point.x;
        uint256 py = point.y;

        assembly {

            sstore(0, first)

            let ptr := mload(0x40)
            mstore(ptr, 12)
            mstore(add(ptr, 32), 1)
            let baseSlot := keccak256(ptr, 64)

            sstore(baseSlot, px)
            sstore(add(baseSlot, 1), py)
        }
    }
}
