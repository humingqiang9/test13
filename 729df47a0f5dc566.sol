// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PayableContract {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdrawFunds() public {
        require(msg.sender == owner, "Only the owner can withdraw funds");
        owner.transfer(address(this).balance);
    }

    // A payable function that accepts Ether
    function deposit() public payable {
        // The function body can be empty, the 'payable' keyword is what makes it accept Ether
    }

    // Function to check the balance of the contract
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}