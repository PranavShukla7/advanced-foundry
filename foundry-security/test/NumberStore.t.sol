// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/NumberStore.sol";

contract NumberStoreTest is Test {
    NumberStore public numberStore;

    function setUp() public {
        numberStore = new NumberStore();
    }

    function testSetNumber() public {
        uint256 myNumber = 55;
        numberStore.setNumber(myNumber);
        assertEq(myNumber, numberStore.number());
    }
}
