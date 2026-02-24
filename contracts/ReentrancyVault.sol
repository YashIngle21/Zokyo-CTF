// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Challenge 1 - Vault Contract
 * @dev A vault contract for depositing and withdrawing funds
 * @author Zokyo CTF Platform
 */
contract Challenge_1 {
    mapping(address => uint256) public balances;
    bool public completed = false;
    address public winner;
    uint256 public prizePool;
    
    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);
    event ChallengeSolved(address indexed solver, uint256 timestamp);
    
    constructor() payable {
        prizePool = msg.value;
    }
    
    function deposit() external payable {
        require(msg.value > 0, "Must deposit some ETH");
        balances[msg.sender] += msg.value;
        prizePool += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
    
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        // External call to transfer funds
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        balances[msg.sender] -= amount;
        prizePool -= amount;
        emit Withdrawal(msg.sender, amount);
        
        // Check if challenge is completed (vault drained)
        if (address(this).balance == 0 && !completed) {
            completed = true;
            winner = msg.sender;
            emit ChallengeSolved(msg.sender, block.timestamp);
        }
    }
    
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
    
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
    
    function isCompleted() external view returns (bool) {
        return completed;
    }
    
    function getWinner() external view returns (address) {
        return winner;
    }
    
    function getPrizePool() external view returns (uint256) {
        return prizePool;
    }
}