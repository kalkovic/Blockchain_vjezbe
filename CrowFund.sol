// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CrowdFund {
    struct Campaign {
        string title;
        address owner;
        uint goal;
        uint deadline;
        uint totalRaised;
        bool goalReached;
        bool fundsWithdrawn;
        mapping(address => uint) contributions;
    }

    uint public campaignCount;
    mapping(uint => Campaign) public campaigns;

    event CampaignCreated(uint campaignId, string title, uint goal, uint deadline, address owner);
    event Donated(uint campaignId, address donor, uint amount);
    event FundsWithdrawn(uint campaignId, uint amount);
    event Refunded(uint campaignId, address donor, uint amount);

    function createCampaign(string memory _title, uint _goal, uint _durationMinutes) public {
        require(_goal > 0 && _durationMinutes > 0);
        campaignCount++;
        Campaign storage c = campaigns[campaignCount];
        c.title = _title;
        c.owner = msg.sender;
        c.goal = _goal;
        c.deadline = block.timestamp + (_durationMinutes * 1 minutes);
        emit CampaignCreated(campaignCount, _title, _goal, c.deadline, msg.sender);
    }

    function donateTo(uint _id) public payable {
        Campaign storage c = campaigns[_id];
        require(bytes(c.title).length > 0 && block.timestamp < c.deadline && msg.value > 0);
        c.contributions[msg.sender] += msg.value;
        c.totalRaised += msg.value;
        emit Donated(_id, msg.sender, msg.value);
        if (c.totalRaised >= c.goal) c.goalReached = true;
    }

    function withdrawFunds(uint _id) public {
        Campaign storage c = campaigns[_id];
        require(msg.sender == c.owner && block.timestamp >= c.deadline && c.goalReached && !c.fundsWithdrawn);
        c.fundsWithdrawn = true;
        uint amount = c.totalRaised;
        payable(c.owner).transfer(amount);
        emit FundsWithdrawn(_id, amount);
    }

    function refund(uint _id) public {
        Campaign storage c = campaigns[_id];
        require(block.timestamp >= c.deadline && !c.goalReached);
        uint amount = c.contributions[msg.sender];
        require(amount > 0);
        c.contributions[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
        emit Refunded(_id, msg.sender, amount);
    }

    function getTimeLeft(uint _id) public view returns (uint) {
        Campaign storage c = campaigns[_id];
        if (block.timestamp >= c.deadline) return 0;
        return c.deadline - block.timestamp;
    }

    function getBalance(uint _id) public view returns (uint) {
        return campaigns[_id].totalRaised;
    }

    function getContribution(uint _id, address _user) public view returns (uint) {
        return campaigns[_id].contributions[_user];
    }
}
