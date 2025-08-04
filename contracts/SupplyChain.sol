// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SupplyChain {
    struct Item {
        string name;
        string origin;
        string docHash;
        address[] owners;
    }

    mapping(uint => Item) public items;
    uint public itemCount;

    event ItemAdded(uint id, string name, string origin, string docHash);
    event OwnershipTransferred(uint id, address newOwner);

    function addItem(string memory name, string memory origin, string memory docHash) public {
        address[] memory initialOwners = new address[](1);
        initialOwners[0] = msg.sender;
        items[itemCount] = Item(name, origin, docHash, initialOwners);
        emit ItemAdded(itemCount, name, origin, docHash);
        itemCount++;
    }

    function transferOwnership(uint id, address newOwner) public {
        require(items[id].owners[items[id].owners.length - 1] == msg.sender, "Only current owner can transfer");
        items[id].owners.push(newOwner);
        emit OwnershipTransferred(id, newOwner);
    }

    function getOwners(uint id) public view returns (address[] memory) {
        return items[id].owners;
    }
}
