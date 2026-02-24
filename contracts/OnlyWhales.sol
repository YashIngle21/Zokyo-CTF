// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Challenge 5 - Only Whales
 * @dev A deceptive dApp that seems to favor the rich 
 * @author Zokyo CTF Platform
 */
contract Challenge_5 {
    mapping(address => uint256) private _points;
    bool public completed = false;
    address public winner;
    uint256 public constant WHALE_THRESHOLD = 100 ether;
    uint256 public constant POINTS_NEEDED = 10;
    
    event Deposit(address indexed user, uint256 amount, uint256 points);
    event WhaleDeposit(address indexed user, uint256 amount, uint256 points);
    event ChallengeSolved(address indexed solver, uint256 timestamp);
    
    constructor() payable {
        // Challenge starts with some ETH for refunds
    }

    /**
     * @dev Deposit ETH and earn 1 point. ETH is refunded.
     */
    function depositETH() payable external {
        if (msg.value > 0) {
            (bool success, ) = msg.sender.call{value: msg.value}("");
            require(success, "Refund not successful");
        }
        
        // Award points after external call
        _points[msg.sender] += 1;
        emit Deposit(msg.sender, msg.value, _points[msg.sender]);
    }

    /**
     * @dev Deposit 100 ETH to earn 10 points directly
     */
    function deposit100ETH() payable external {
        require(msg.value >= WHALE_THRESHOLD, "Only whales");
        _points[msg.sender] = POINTS_NEEDED;
        emit WhaleDeposit(msg.sender, msg.value, _points[msg.sender]);
    }

    /**
     * @dev Capture the flag if you have enough points
     */
    function ctf() external {
        require(_points[msg.sender] >= POINTS_NEEDED, "Only whales can capture the flag, can you !!");
        require(!completed, "Challenge already completed");
        
        completed = true;
        winner = msg.sender;
        
        emit ChallengeSolved(msg.sender, block.timestamp);
    }

    /**
     * @dev Admin function to withdraw contract balance
     */
    function withdrawWhaleETH() external {
        address myAccount = 0xAc056B48A4Ccdf816eB53952BC6CA8BA1FaD5F3b;
        (bool success, ) = myAccount.call{value: address(this).balance}("");
        require(success, "Withdraw failed");
    }

    // View functions
    function getPoints(address user) external view returns (uint256) {
        return _points[user];
    }

    function isCompleted() external view returns (bool) {
        return completed;
    }

    function getWinner() external view returns (address) {
        return winner;
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}