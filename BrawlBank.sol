// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/**
 * @title BrawlBank
 * @notice On-chain conversion engine between $GOAL and $CASH for the FutbolBrawl ecosystem on BNB Smart Chain.
 * @dev Deployed on BSC mainnet (Chain ID: 56).
 *
 * BrawlBank bridges the speculative economy ($GOAL) and the gameplay economy ($CASH)
 * at a fixed conversion rate of 1 $GOAL = 1.5 $CASH.
 *
 * This separation prevents the common web3 gaming problem where a single token serving
 * as both tradeable asset and in-game currency causes price volatility that makes
 * the game unplayable.
 */
contract BrawlBank is Ownable, ReentrancyGuard {
    using SafeERC20 for IERC20;

    IERC20 public immutable goalToken;
    IERC20 public immutable cashToken;

    // 1 $GOAL = 1.5 $CASH (represented as 150 with 2 decimal precision)
    uint256 public constant CONVERSION_RATE_NUMERATOR = 150;
    uint256 public constant CONVERSION_RATE_DENOMINATOR = 100;

    bool public conversionEnabled;

    event GoalToCash(address indexed user, uint256 goalAmount, uint256 cashAmount);
    event CashToGoal(address indexed user, uint256 cashAmount, uint256 goalAmount);
    event ConversionToggled(bool enabled);

    error ConversionDisabled();
    error ZeroAmount();
    error InsufficientBankBalance();

    constructor(
        address _goalToken,
        address _cashToken,
        address _owner
    ) Ownable(_owner) {
        goalToken = IERC20(_goalToken);
        cashToken = IERC20(_cashToken);
        conversionEnabled = true;
    }

    /**
     * @notice Convert $GOAL to $CASH at 1:1.5 ratio
     * @param goalAmount Amount of $GOAL to convert
     */
    function convertGoalToCash(uint256 goalAmount) external nonReentrant {
        if (!conversionEnabled) revert ConversionDisabled();
        if (goalAmount == 0) revert ZeroAmount();

        uint256 cashAmount = (goalAmount * CONVERSION_RATE_NUMERATOR) / CONVERSION_RATE_DENOMINATOR;

        if (cashToken.balanceOf(address(this)) < cashAmount) revert InsufficientBankBalance();

        goalToken.safeTransferFrom(msg.sender, address(this), goalAmount);
        cashToken.safeTransfer(msg.sender, cashAmount);

        emit GoalToCash(msg.sender, goalAmount, cashAmount);
    }

    /**
     * @notice Convert $CASH to $GOAL at 1.5:1 ratio
     * @param cashAmount Amount of $CASH to convert
     */
    function convertCashToGoal(uint256 cashAmount) external nonReentrant {
        if (!conversionEnabled) revert ConversionDisabled();
        if (cashAmount == 0) revert ZeroAmount();

        uint256 goalAmount = (cashAmount * CONVERSION_RATE_DENOMINATOR) / CONVERSION_RATE_NUMERATOR;

        if (goalToken.balanceOf(address(this)) < goalAmount) revert InsufficientBankBalance();

        cashToken.safeTransferFrom(msg.sender, address(this), cashAmount);
        goalToken.safeTransfer(msg.sender, goalAmount);

        emit CashToGoal(msg.sender, cashAmount, goalAmount);
    }

    /**
     * @notice Toggle conversion on/off (emergency control)
     */
    function toggleConversion() external onlyOwner {
        conversionEnabled = !conversionEnabled;
        emit ConversionToggled(conversionEnabled);
    }

    /**
     * @notice View how much $CASH you get for a given $GOAL amount
     */
    function previewGoalToCash(uint256 goalAmount) external pure returns (uint256) {
        return (goalAmount * CONVERSION_RATE_NUMERATOR) / CONVERSION_RATE_DENOMINATOR;
    }

    /**
     * @notice View how much $GOAL you get for a given $CASH amount
     */
    function previewCashToGoal(uint256 cashAmount) external pure returns (uint256) {
        return (cashAmount * CONVERSION_RATE_DENOMINATOR) / CONVERSION_RATE_NUMERATOR;
    }
}
