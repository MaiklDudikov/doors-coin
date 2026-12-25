// SPDX-License-Identifier: MIT
pragma solidity 0.8.34;

import {ERC20} from "@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol";

contract DoorsCoin is ERC20 {
    constructor(address recipient) ERC20("Doors Coin", "DOOR") {
        _mint(recipient, 1_000_000 * 10 ** decimals());
    }
}