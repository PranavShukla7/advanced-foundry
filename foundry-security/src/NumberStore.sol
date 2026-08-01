// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract NumberStore {
    uint256 public number;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }
}


