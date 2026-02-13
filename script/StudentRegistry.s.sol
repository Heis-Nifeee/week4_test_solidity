// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "../lib/forge-std/src/Script.sol";
import {StudentRegistry} from "../src/StudentRegistry.sol";

contract StudentRegistryScript is Script {
    StudentRegistry public studentRegistry;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        studentRegistry = new StudentRegistry();

        vm.stopBroadcast();
    }
}
