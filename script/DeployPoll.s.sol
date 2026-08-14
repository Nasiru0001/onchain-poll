// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {Poll} from "../src/Poll.sol";

contract DeployPoll is Script {
    function run() external returns (Poll) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        string memory question = "Favorite smart contract language?";
        string[] memory options = new string[](3);
        options[0] = "Solidity";
        options[1] = "Rust";
        options[2] = "Vyper";

        vm.startBroadcast(deployerPrivateKey);
        Poll poll = new Poll(question, options);
        vm.stopBroadcast();

        console.log("Poll deployed to:", address(poll));

        return poll;
    }
}
