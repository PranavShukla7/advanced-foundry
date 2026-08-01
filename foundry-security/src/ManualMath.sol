// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract ManualMath {
    /*
     * @dev adds 2 to numberToAdd and returns it
     */
    function doMath(uint256 numberToAdd) public pure returns (uint256) {
        return numberToAdd + 2;
    }

    // Keep the function tiny so the expected behavior is obvious.
}
