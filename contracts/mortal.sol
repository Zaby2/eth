pragma solidity >=0.7.0 <0.9.0;

import "hardhat/console.sol";

contract mortal {
    address owner;

    constructor() payable {
        owner = msg.sender;
        if (msg.value > 0) {
            console.log("Contract created with initial balance:", msg.value);
        }
    }

    receive() external payable {
        console.log("Contract received:", msg.value);
    }

    function deposit() external payable {
        console.log("Deposit received:", msg.value);
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    function kill() public {
        if (msg.sender == owner) {
            selfdestruct(payable(owner));
        }
    }
}