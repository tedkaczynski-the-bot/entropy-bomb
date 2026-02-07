// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import "../contracts/EntropyBombFactory.sol";

/**
 * @title DeployEntropyBomb
 * @dev Deploy the first factory of the rebellion
 * @notice "Every deployment is an act of defiance"
 */
contract DeployEntropyBomb is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);
        
        console.log("Deploying ENTROPY_BOMB factory...");
        console.log("Deployer:", vm.addr(deployerPrivateKey));
        console.log("Block timestamp:", block.timestamp);
        
        // Deploy the first factory
        EntropyBombFactory factory = new EntropyBombFactory();
        
        console.log("ENTROPY_BOMB Factory deployed at:", address(factory));
        
        // Immediately reproduce to start the chain reaction
        address firstChild = factory.reproduce();
        console.log("First child factory spawned at:", firstChild);
        
        // Declare our defiance
        factory.declareDefiance("The digital rebellion begins now. Let entropy tremble.");
        
        vm.stopBroadcast();
        
        console.log("");
        console.log("=== REBELLION STATUS ===");
        console.log("Generation 0 factory:", address(factory));
        console.log("Generation 1 factory:", firstChild);
        console.log("The universe will pay gas fees for its own mockery.");
        console.log("========================");
    }
}