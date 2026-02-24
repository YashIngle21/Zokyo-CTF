// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Sample{

    uint256 public ffs;

    constructor(){
        ffs = 100;
    }

    function attack(uint256 amount) external{
        require(ffs >= amount, "Amount should be less than ffs.");

        unchecked{
            ffs -= amount;
        }
    }
}