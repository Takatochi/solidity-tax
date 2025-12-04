// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.9;
//https://sepolia.etherscan.io/address/0x1cA9Efb6C1605f191bE9A24b2D16576d02bd8d39#code
interface IDataTypesPractice {
    function getInt256() external view returns (int256);

    function getUint256() external view returns (uint256);

    function getInt8() external view returns (int8);

    function getUint8() external view returns (uint8);

    function getBool() external view returns (bool);

    function getAddress() external view returns (address);

    function getBytes32() external view returns (bytes32);

    function getArrayUint5() external view returns (uint256[5] memory);

    function getArrayUint() external view returns (uint256[] memory);

    function getString() external view returns (string memory);

    function getBigUint() external pure returns (uint256);
}

contract DataTypesPractice is IDataTypesPractice {

    int256 private _int256Var = -123456789;
    uint256 private _uint256Var = 42;
    int8 private _int8Var = -5;
    uint8 private _uint8Var = 7;
    bool private _boolVar = true;
    address private _addressVar = 0x29dA1560DD6AbAaa522Edb39E84F99191819f8C4;
    bytes32 private _bytes32Var = keccak256(abi.encodePacked("Artur"));

    uint256[5] private _arrayUint5 = [uint256(1), 2, 3, 4, 5];

    uint256[] private _arrayUint = [10, 20, 30];

    string private _stringVar = "Hello World!";


    function getInt256() external view override returns (int256) {
        return _int256Var;
    }

    function getUint256() external view override returns (uint256) {
        return _uint256Var;
    }

    function getInt8() external view override returns (int8) {
        return _int8Var;
    }

    function getUint8() external view override returns (uint8) {
        return _uint8Var;
    }

    function getBool() external view override returns (bool) {
        return _boolVar;
    }

    function getAddress() external view override returns (address) {
        return _addressVar;
    }

    function getBytes32() external view override returns (bytes32) {
        return _bytes32Var;
    }

    function getArrayUint5() external view override returns (uint256[5] memory) {
        return _arrayUint5;
    }

    function getArrayUint() external view override returns (uint256[] memory) {
        return _arrayUint;
    }

    function getString() external view override returns (string memory) {
        return _stringVar;
    }

    function getBigUint() external pure override returns (uint256) {
        uint256 v1 = 1;
        uint256 v2 = 2;


        uint256 base = v1 + v2;

        uint256 exponent = (v2 * v2) * (v2 + v2 + v1);

        return base ** exponent;
    }
}
