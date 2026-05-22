// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Logic {
    // IMPORTANT: same storage layout hona chahiye proxy jaisa

    uint256 public num;

    function setNum(uint256 _num) public {
        num = _num;
    }

    function increment() public {
        num += 5;
    }


}