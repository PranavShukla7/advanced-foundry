// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    uint256 STARTING_AMOUNT = 100 ether;
    uint256 public constant INITIAL_SUPPLY = 1_000_000 ether;
    OurToken public ot;
    DeployOurToken public deployer;

    address pranav = makeAddr("pranav");
    address shukla = makeAddr("shukla");

    function setUp() public {
        deployer = new DeployOurToken();
        ot = deployer.run();
    }

    function testInitialSupply() public view {
        uint256 expectedSupply = 1000 ether;
        assertEq(ot.totalSupply(), expectedSupply);
    }

    function testTransfer() public {
        address recipient = address(0x123);
        uint256 transferAmount = 100 ether;

        // Transfer tokens from the deployer (msg.sender) to the recipient
        require(ot.transfer(recipient, transferAmount));

        // Check balances
        assertEq(ot.balanceOf(address(this)), 900 ether); // Deployer's balance after transfer
        assertEq(ot.balanceOf(recipient), transferAmount); // Recipient's balance after transfer
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000;

        // Fund `pranav` so they can approve and have balance for transferFrom
        require(ot.transfer(pranav, STARTING_AMOUNT));

        // Bob approves Alice to spend tokens on his behalf

        vm.prank(pranav);
        ot.approve(shukla, initialAllowance);
        uint256 transferAmount = 500;

        vm.prank(shukla);
        require(ot.transferFrom(pranav, shukla, transferAmount));
        assertEq(ot.balanceOf(shukla), transferAmount);
        assertEq(ot.balanceOf(pranav), STARTING_AMOUNT - transferAmount);
    }
}
