// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "forge-std/StdInvariant.sol";
import "../src/InvariantMath.sol";

contract InvariantMathTest is StdInvariant, Test {
    InvariantMath public invariantMath;

    function setUp() public {
        invariantMath = new InvariantMath();
        targetContract(address(invariantMath));
    }

    function testFuzzPasses(uint128 randomNumber) public {
        invariantMath.doMoreMathAgain(randomNumber);
        assert(invariantMath.storedValue() != 0);
    }

    function invariant_testMathDoesntReturnZero() public {
        assert(invariantMath.storedValue() != 0);
    }
}
