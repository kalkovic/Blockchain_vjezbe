// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProvjeraSredstava {

    mapping(address => uint256) public sredstva;

    function uplati() public payable {
        sredstva[msg.sender] += msg.value;
    }
    
    function pogledajStanje(address korisnik) public view returns (uint256) {
        return sredstva[korisnik];
    }

    function podigni(uint256 iznos) public {
        require(sredstva[msg.sender] >= iznos, "Nemate dovoljno sredstava!");
        sredstva[msg.sender] -= iznos;
        payable(msg.sender).transfer(iznos);
    }
}