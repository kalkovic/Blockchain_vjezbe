// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OwnerExample{
    address public owner;
    constructor() {
        owner = msg.sender;
    }
    modifier onlyOwner(){
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    function changeOwner(address _newOwner) public{
        require(msg.sender == owner, "Only owner can change owner");
        owner = _newOwner;
    }
}