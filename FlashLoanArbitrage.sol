// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FlashLoanArbitrage {
    address public owner;
    bool public paused = true;

    constructor() {
        owner = msg.sender;
    }

    function getStatus() public view returns (address, bool) {
        return (owner, paused);
    }
}
