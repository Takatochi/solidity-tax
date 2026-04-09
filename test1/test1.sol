// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
// https://sepolia.etherscan.io/address/0xf76Af8b775A1b2F0080A7B957A170DB2C131E720#code
contract HelloWorld {

    string public greet;

    constructor(string memory name) {

        require(bytes(name).length > 0, "name can't be empty");

        greet = string.concat("Hello world, my name is ",

            name);

    }

}