// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/Logic.sol";
import "../src/DelegateCall.sol";

contract Deploy is Script {
    function run() external {
        vm.startBroadcast();

        Logic logic = new Logic();
        DelegateCall proxy = new DelegateCall(address(logic));

        vm.stopBroadcast();

        console.log("Logic:", address(logic));
        console.log("Proxy:", address(proxy));
    }
}