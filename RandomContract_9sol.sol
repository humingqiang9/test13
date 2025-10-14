// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract_9 {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdraw() external {
        require(msg.sender == owner, "Only the owner can withdraw");
        owner.transfer(address(this).balance);
    }

    // A payable function that simply accepts Ether
    function deposit() external payable {
        // This function is payable and can receive Ether
        // The Ether sent is stored in the contract's balance
    }

    // Function to check the contract's balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}