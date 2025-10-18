// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {
    uint256 public constant FAUCET_AMOUNT = 100 * 10 ** 18;
    uint256 public constant COOLDOWN_TIME = 1 days;

    mapping(address => uint256) public lastClaimed;

    constructor() ERC20("My Token", "MTK") Ownable() {
        _mint(msg.sender, 1_000_000 * 10 ** 18);
    }

    function claim() external {
        require(
            block.timestamp - lastClaimed[msg.sender] >= COOLDOWN_TIME,
            "Please wait before claiming again"
        );

        lastClaimed[msg.sender] = block.timestamp;
        _mint(msg.sender, FAUCET_AMOUNT);
    }
}
