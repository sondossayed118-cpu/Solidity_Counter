pragma solidity ^0.8.0;

contract Counter {

    int private count;
    address public owner;

    event ValueChanged(int newValue);

    constructor() {
        owner = msg.sender;
        count = 0;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function add() public {
        count += 1;
        emit ValueChanged(count);
    }

    function minus() public {
        require(count > 0, "Cannot go below zero");
        count -= 1;
        emit ValueChanged(count);
    }

    function reset() public onlyOwner {
        count = 0;
        emit ValueChanged(count);
    }

    function show() public view returns (int) {
        return count;
    }
}
