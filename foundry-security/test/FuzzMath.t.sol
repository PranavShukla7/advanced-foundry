// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/FuzzMath.sol";

contract FuzzMathTest is Test {
    FuzzMath public fuzzMath;

    function setUp() public {
        fuzzMath = new FuzzMath();
    }

    function testFuzz(uint256 randomNumber) public {
        uint256 returnedNumber = fuzzMath.doMoreMath(randomNumber);
        assert(returnedNumber != 0);
    }
}
