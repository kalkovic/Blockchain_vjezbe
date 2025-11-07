// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DonationBox{
    address public owner;
    uint public totalDonations;
    event DonationReceived(address indexed donor, uint amount);
    event Withdraw(address indexed  to, uint amount);

    constructor() {
        owner = msg.sender;
    }
    function donate() public payable{
        require(msg.value > 0, "Must send ETH to donate");
        totalDonations += msg.value;
        emit DonationReceived(msg.sender, msg.value);
    }
    function Withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint amount = address(this).balance;
        payable(owner), transfer;
    }
    
}