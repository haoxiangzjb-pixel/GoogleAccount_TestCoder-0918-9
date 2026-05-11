// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PayableContract {
    address public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
    }

    /// @notice A payable function that accepts ETH and records the sender's balance
    receive() external payable {
        _deposit();
    }

    /// @notice Fallback function to handle direct transfers
    fallback() external payable {
        _deposit();
    }

    /// @notice Explicit payable function to deposit ETH
    function deposit() external payable {
        _deposit();
    }

    /// @notice Internal function to handle deposits
    function _deposit() internal {
        require(msg.value > 0, "Must send ETH");
        balances[msg.sender] += msg.value;
    }

    /// @notice Withdraw accumulated balance
    function withdraw() external {
        uint256 balance = balances[msg.sender];
        require(balance > 0, "No balance to withdraw");
        
        balances[msg.sender] = 0;
        
        (bool success, ) = payable(msg.sender).call{value: balance}("");
        require(success, "Withdrawal failed");
    }

    /// @notice Get contract balance
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
