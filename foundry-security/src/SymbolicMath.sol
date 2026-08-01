// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract SymbolicMath {

    function functionOne(int128 x) public pure {
        if (x / 4 == -2022) {
            return;
        }
    }

    function functionOneSymbolic(int128 x) public pure {
        if (x / 4 == -2022) {
            return;
        }
        assert(x / 4 != -2022);
    }
}