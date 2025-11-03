// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30; // Stating our Version

contract SimpleStorage {
  //favourite initialize to 0 if no value is given
    
    uint256 public myfavoriteNumber;

    // uint256[] public listOfFavoriteNumber;



    struct Person{
        uint256 favoriteNumber;
        string name;
    }
    Person [] public listOfPeople;

    mapping (string => uint256) public nameToFavoriteNumber; // mapping (key => value)
    
    // Person public user = Person({favoriteNumber: 2, name: "Pat"});

    function store(uint256 _favoriteNumber) public virtual   {
        myfavoriteNumber = _favoriteNumber;
        
            }

            function retrieve() public view returns(uint256){
            return myfavoriteNumber; 
            }

            function addPerson ( string memory _name, uint256 _favoriteNumber) public{
              // Person memory newPerson = Person(_favoriteNumber, _name);
              listOfPeople.push(Person(_favoriteNumber, _name));
              nameToFavoriteNumber[_name] = _favoriteNumber;
            }
}

contract SimpleStorage2{

}