// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title SimplePayableContract
 * @dev A simple contract demonstrating payable functions
 */
contract SimplePayableContract {
    
    // Mapping to track user balances
    mapping(address => uint256) public balances;
    
    // Owner of the contract
    address public owner;
    
    // Event emitted on deposit
    event Deposit(address indexed from, uint256 amount);
    
    // Event emitted on withdrawal
    event Withdrawal(address indexed to, uint256 amount);
    
    constructor() {
        owner = msg.sender;
    }
    
    /**
     * @dev Payable function to accept ETH deposits
     */
    function deposit() external payable {
        require(msg.value > 0, "Must send ETH to deposit");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
    
    /**
     * @dev Withdraw function to get back deposited ETH
     */
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
        
        emit Withdrawal(msg.sender, amount);
    }
    
    /**
     * @dev Get contract's total balance
     */
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
    
    /**
     * @dev Receive function to accept plain ETH transfers
     */
    receive() external payable {
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
    
    /**
     * @dev Fallback function for calls with no matching function signature
     */
    fallback() external payable {
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
}
