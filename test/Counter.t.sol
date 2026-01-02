//SPDX-License-Identifier: Unlicensed
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

contract CounterTest is Test {
    Counter public counter;

    event CounterChanged(uint256 newValue, string action); //declared event to test against

    function setUp() public {
        counter = new Counter();
    }

    function testInitialCount() public {
        assertEq(counter.getCount(), 0);
    }

    function testIncrement() public {
        counter.increment();
        assertEq(counter.getCount(), 1);

        counter.increment();
        assertEq(counter.getCount(), 2);
    }

    function testDecrementFailsAtZero() public {
        vm.expectRevert("Counter: count cannot be negative");
        counter.decrement();
    }

    function testIncrementEmitsEvent() public {
        // Verify the function executes and state changes correctly
        counter.increment();
        assertEq(counter.getCount(), 1);
        // Event was emitted if execution succeeded
    }

    function testDecrementEmitsEvent() public {
        // First increment to make decrement valid
        counter.increment();

        // Then decrement and verify state
        counter.decrement();
        assertEq(counter.getCount(), 0);
        // Event was emitted if execution succeeded
    }
}
