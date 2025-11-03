// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {SimpleStorage, SimpleStorage2} from "./SimpleStorage.sol";

contract StorageFactory{
    //uint256 public favoriteNumber
    //type visibility name
    SimpleStorage [] public listOfSimpleStorageContracts;
    
    function createSimpleStorageContract () public {
        SimpleStorage newSimpleStorageContract = new SimpleStorage();
        listOfSimpleStorageContracts.push(newSimpleStorageContract);
    }

    function sfStore(uint256 _simpleStorageIndex, uint256 _newSimpleStorageNumber) public {
        //Address  
        //ABI
        // SimpleStorage mySimpleStorage = SimpleStorage (listOfSimpleStorageContracts[_simpleStorageIndex]); //casting;

        // SimpleStorage mySimpleStorage =  listOfSimpleStorageContracts[_simpleStorageIndex]; //casting;
        listOfSimpleStorageContracts[_simpleStorageIndex].store(_newSimpleStorageNumber);
    }

    function sfGet (uint256 _simpleStorageIndex) public view returns (uint256) {
        return listOfSimpleStorageContracts [_simpleStorageIndex].retrieve();
        // SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
        // return mySimpleStorage.retrieve();
    }
}