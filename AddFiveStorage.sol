// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {SimpleStorage} from "./SimpleStorage.sol";
//Inheritance
contract AddFiveStorage is SimpleStorage {
    // function sayHello() public pure returns (string memory) {
    //     return "Hello World";
    // }
    // function addFive() public {
    //     uint256 currentValue = retrieve();
    //     store(currentValue + 5);
    // }

    function store (uint256 _newNumber) public  override {
        myfavoriteNumber = _newNumber + 5;
    }
}