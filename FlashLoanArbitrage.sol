
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * Flash Loan Arbitrage Bot
 * Network: Ethereum Mainnet
 * Planned: Aave V3 + Curve + Uniswap
 * Initial version: SAFE TEST SHELL
 *
 * No real trades or flash loans are enabled.
 */

contract FlashLoanArbitrage {

    address public owner;
    bool public paused;

    event ContractPaused();
    event ContractUnpaused();

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "Contract is paused");
        _;
    }

    constructor() {
        owner = msg.sender;
        paused = true;
    }

    function pause() external onlyOwner {
        paused = true;
        emit ContractPaused();
    }

    function unpause() external onlyOwner {
        paused = false;
        emit ContractUnpaused();
    }

    function getStatus()
        external
        view
        returns (address, bool)
    {
        return (owner, paused);
    }
}
