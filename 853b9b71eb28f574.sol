// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public totalBalance;

    // Event to log deposits
    event DepositReceived(address indexed sender, uint256 amount);
    event FundsWithdrawn(address indexed recipient, uint256 amount);

    // Constructor to set the owner
    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        totalBalance += msg.value;
        
        // Emit event when deposit is made
        emit DepositReceived(msg.sender, msg.value);
    }

    // Another payable function example
    function payForService() public payable {
        require(msg.value >= 0.1 ether, "Minimum payment of 0.1 ether required");
        
        totalBalance += msg.value;
        
        emit DepositReceived(msg.sender, msg.value);
    }

    // Function to withdraw funds - only owner can call this
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw funds");
        require(address(this).balance > 0, "No funds to withdraw");
        
        uint256 amount = address(this).balance;
        totalBalance = 0;
        
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit FundsWithdrawn(owner, amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        totalBalance += msg.value;
        emit DepositReceived(msg.sender, msg.value);
    }

    // Receive function to handle direct Ether transfers
    receive() external payable {
        totalBalance += msg.value;
        emit DepositReceived(msg.sender, msg.value);
    }
}