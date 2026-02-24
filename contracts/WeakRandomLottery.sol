// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Challenge 3 - Math Token
 * @dev A token contract with arithmetic operations
 * @author Zokyo CTF Platform
 */
contract Challenge_3 {
    mapping(address => uint256) public balanceOf;
    uint256 public totalSupply;
    bool public completed = false;
    address public winner;
    uint256 public constant INITIAL_SUPPLY = 1000;
    uint256 public constant TARGET_BALANCE = 1000000; // Challenge completion target
    
    string public name = "OverflowToken";
    string public symbol = "OFT";
    uint8 public decimals = 18;
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Mint(address indexed to, uint256 amount);
    event ChallengeSolved(address indexed solver, uint256 timestamp);
    
    constructor() {
        totalSupply = INITIAL_SUPPLY;
        balanceOf[msg.sender] = INITIAL_SUPPLY;
        emit Transfer(address(0), msg.sender, INITIAL_SUPPLY);
    }
    
    function transfer(address to, uint256 amount) external {
        require(to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        
        // Arithmetic operations
        unchecked {
            balanceOf[msg.sender] -= amount;
            balanceOf[to] += amount;
        }
        
        emit Transfer(msg.sender, to, amount);
        
        // Check if someone achieved target balance through overflow
        if (balanceOf[to] >= TARGET_BALANCE && !completed) {
            completed = true;
            winner = to;
            emit ChallengeSolved(to, block.timestamp);
        }
    }
    
    function mint(uint256 amount) external {
        require(amount > 0, "Must mint positive amount");
        
        // Arithmetic operations
        unchecked {
            balanceOf[msg.sender] += amount;
            totalSupply += amount;
        }
        
        emit Mint(msg.sender, amount);
        emit Transfer(address(0), msg.sender, amount);
        
        // Check if someone achieved target balance
        if (balanceOf[msg.sender] >= TARGET_BALANCE && !completed) {
            completed = true;
            winner = msg.sender;
            emit ChallengeSolved(msg.sender, block.timestamp);
        }
    }
    
    function burn(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance to burn");
        
        // Arithmetic operations
        unchecked {
            balanceOf[msg.sender] -= amount;
            totalSupply -= amount;
        }
        
        emit Transfer(msg.sender, address(0), amount);
        
        // Check if someone achieved target balance
        if (balanceOf[msg.sender] >= TARGET_BALANCE && !completed) {
            completed = true;
            winner = msg.sender;
            emit ChallengeSolved(msg.sender, block.timestamp);
        }
    }
    
    function isCompleted() external view returns (bool) {
        return completed;
    }
    
    function getWinner() external view returns (address) {
        return winner;
    }
    
    function getTargetBalance() external view returns (uint256) {
        return TARGET_BALANCE;
    }
}
