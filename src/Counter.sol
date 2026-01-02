//SPDX-License-Identifier: Unlicensed
pragma solidity ^0.8.13;

contract Counter {
     uint256 private count;

     event CounterChanged(uint256 newValue, string action);

     function getCount() public view returns (uint256) {
          return count;
     }

    function increment() public {
            count += 1;
            emit CounterChanged(count, "incremented");
    }

    function decrement() public {
        require(count > 0, "Counter: count cannot be negative");
        count -= 1;
        emit CounterChanged(count, "decremented");
     } 


}