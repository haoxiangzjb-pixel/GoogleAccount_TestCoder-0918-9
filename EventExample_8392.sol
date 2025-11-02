// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);

    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }
    
    // 触发Transfer事件的函数
    function sendTokens(address to, uint256 amount) public {
        require(amount > 0, "Amount must be greater than 0");
        emit Transfer(msg.sender, to, amount);
    }
    
    // 触发LogMessage事件的函数
    function logSomething(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
    
    // 触发ValueChanged事件的函数
    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
}