// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title GoalToken
 * @notice $GOAL governance and premium token for the FutbolBrawl ecosystem on BNB Smart Chain.
 * @dev ERC-20 token deployed on BSC mainnet (Chain ID: 56).
 *
 * $GOAL is used for:
 * - Governance voting on game development decisions
 * - Presale participation
 * - High-tier marketplace transactions
 * - Staking rewards
 * - Premium feature access
 *
 * Works in conjunction with BrawlBank for $GOAL <-> $CASH conversion at 1:1.5 ratio.
 */
contract GoalToken is ERC20, ERC20Burnable, Ownable {
    uint256 public constant MAX_SUPPLY = 100_000_000 * 10 ** 18; // 100M tokens

    constructor(address initialOwner) ERC20("FutbolBrawl Goal", "GOAL") Ownable(initialOwner) {
        _mint(initialOwner, MAX_SUPPLY);
    }
}
