// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Challenge 2 - Random Lottery  
 * @dev A lottery contract with number guessing game
 * @author Zokyo CTF Platform
 */
contract Challenge_2 {
    uint256 public prizePool;
    bool public completed = false;
    address public winner;
    uint256 public constant ENTRY_FEE = 0.01 ether;
    uint256 public gamesPlayed = 0;
    
    event LotteryPlayed(address indexed player, uint256 guess, uint256 winningNumber, bool won);
    event ChallengeSolved(address indexed solver, uint256 timestamp);
    
    constructor() payable {
        prizePool = msg.value;
    }
    
    /**
     * @dev Play the lottery with a guess between 0-99
     * @param guess The number to guess (0-99)
     */
    function playLottery(uint256 guess) external payable {
        require(msg.value == ENTRY_FEE, "Must pay exact entry fee");
        require(guess < 100, "Guess must be 0-99");
        require(!completed, "Challenge already completed");
        
        prizePool += msg.value;
        gamesPlayed++;
        
        // Generate winning number using blockchain data
        uint256 winningNumber = uint256(keccak256(abi.encodePacked(
            block.timestamp,
            block.prevrandao, // Updated from block.difficulty 
            block.number,
            msg.sender
        ))) % 100;
        
        bool won = (guess == winningNumber);
        emit LotteryPlayed(msg.sender, guess, winningNumber, won);
        
        if (won) {
            completed = true;
            winner = msg.sender;
            
            // Transfer prize pool to winner
            (bool success, ) = msg.sender.call{value: prizePool}("");
            require(success, "Prize transfer failed");
            
            emit ChallengeSolved(msg.sender, block.timestamp);
            prizePool = 0;
        }
    }
    
    /**
     * @dev Get current prize pool
     */
    function getPrizePool() external view returns (uint256) {
        return prizePool;
    }
    
    /**
     * @dev Check if the challenge is completed
     */
    function isCompleted() external view returns (bool) {
        return completed;
    }
    
    /**
     * @dev Get the winner address
     */
    function getWinner() external view returns (address) {
        return winner;
    }
    
    /**
     * @dev Get number of games played
     */
    function getGamesPlayed() external view returns (uint256) {
        return gamesPlayed;
    }
    
    /**
     * @dev Get current block information for debugging
     */
    function getCurrentBlock() external view returns (uint256 timestamp, uint256 prevrandao, uint256 number) {
        return (block.timestamp, block.prevrandao, block.number);
    }
    
    /**
     * @dev Get entry fee amount
     */
    function getEntryFee() external pure returns (uint256) {
        return ENTRY_FEE;
    }
}