// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RealEstateRegistry {

    struct Property {
        uint id;
        string addressInfo;
        uint area;
        address owner;
    }

    uint public propertyCount;

    mapping(uint => Property) public properties;

    event PropertyRegistered(
        uint id,
        string addressInfo,
        uint area,
        address owner
    );

    event OwnershipTransferred(
        uint propertyId,
        address oldOwner,
        address newOwner
    );

    function registerProperty(
        string memory _addressInfo,
        uint _area
    ) public {

        propertyCount++;

        properties[propertyCount] = Property(
            propertyCount,
            _addressInfo,
            _area,
            msg.sender
        );

        emit PropertyRegistered(
            propertyCount,
            _addressInfo,
            _area,
            msg.sender
        );
    }

    function transferOwnership(
        uint _propertyId,
        address _newOwner
    ) public {

        require(
            properties[_propertyId].owner == msg.sender,
            "You are not owner"
        );

        address oldOwner =
            properties[_propertyId].owner;

        properties[_propertyId].owner =
            _newOwner;

        emit OwnershipTransferred(
            _propertyId,
            oldOwner,
            _newOwner
        );
    }

    function getProperty(
        uint _propertyId
    )
        public
        view
        returns(
            uint,
            string memory,
            uint,
            address
        )
    {
        Property memory p =
            properties[_propertyId];

        return (
            p.id,
            p.addressInfo,
            p.area,
            p.owner
        );
    }
}
