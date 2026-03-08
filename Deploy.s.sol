// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/GoalToken.sol";
import "../src/BrawlBank.sol";

/**
 * @title DeployFutbolBrawl
 * @notice Deployment script for FutbolBrawl core contracts on BNB Smart Chain.
 * @dev Run with:
 *   forge script script/Deploy.s.sol:DeployFutbolBrawl \
 *       --rpc-url bsc_mainnet \
 *       --broadcast \
 *       --verify \
 *       --etherscan-api-key $BSCSCAN_API_KEY
 *
 * For BSC testnet deployment:
 *   forge script script/Deploy.s.sol:DeployFutbolBrawl \
 *       --rpc-url bsc_testnet \
 *       --broadcast \
 *       --verify \
 *       --etherscan-api-key $BSCSCAN_API_KEY
 */
contract DeployFutbolBrawl is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("DEPLOYER_PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);

        console.log("Deploying FutbolBrawl contracts to BNB Smart Chain");
        console.log("Deployer:", deployer);
        console.log("Chain ID:", block.chainid);

        // Verify we are on BSC mainnet (56) or BSC testnet (97)
        require(
            block.chainid == 56 || block.chainid == 97,
            "Deploy: Must deploy to BNB Smart Chain (56) or BSC Testnet (97)"
        );

        vm.startBroadcast(deployerPrivateKey);

        // 1. Deploy $GOAL token
        GoalToken goalToken = new GoalToken(deployer);
        console.log("GoalToken deployed at:", address(goalToken));

        // 2. Deploy BrawlBank (requires $GOAL and $CASH addresses)
        //    $CASH token is deployed separately as part of the backend mint system
        //    BrawlBank address is set post-deployment
        //
        //    BrawlBank brawlBank = new BrawlBank(
        //        address(goalToken),
        //        CASH_TOKEN_ADDRESS,
        //        deployer
        //    );
        //    console.log("BrawlBank deployed at:", address(brawlBank));

        // Remaining contracts (BrawlExchange, BrawlMarketplace, BrawlPreSale,
        // BrawlStadiumKing, BrawlTreasury, BrawlUnderground, BrawlItemShop)
        // are deployed in separate scripts with cross-references configured post-deployment.

        vm.stopBroadcast();

        console.log("Deployment complete on BNB Smart Chain");
    }
}
