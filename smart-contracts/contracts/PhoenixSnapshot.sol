// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PhoenixSnapshot {
    struct Snapshot {
        string ipfsCid;
        bytes32 hash;
        uint256 timestamp;
        address owner;
        string metadata;
        uint256 size;
    }
    
    mapping(bytes32 => Snapshot) public snapshots;
    mapping(address => bytes32[]) public userSnapshots;
    
    event SnapshotCreated(
        bytes32 indexed snapshotId,
        address indexed owner,
        string ipfsCid,
        uint256 size
    );
    
    event SnapshotVerified(
        bytes32 indexed snapshotId,
        bool isValid
    );
    
    function createSnapshot(
        string memory _ipfsCid,
        bytes32 _hash,
        string memory _metadata,
        uint256 _size
    ) public returns (bytes32) {
        bytes32 snapshotId = keccak256(
            abi.encodePacked(_ipfsCid, _hash, block.timestamp, msg.sender)
        );
        
        snapshots[snapshotId] = Snapshot({
            ipfsCid: _ipfsCid,
            hash: _hash,
            timestamp: block.timestamp,
            owner: msg.sender,
            metadata: _metadata,
            size: _size
        });
        
        userSnapshots[msg.sender].push(snapshotId);
        
        emit SnapshotCreated(snapshotId, msg.sender, _ipfsCid, _size);
        
        return snapshotId;
    }
    
    function verifySnapshot(
        bytes32 _snapshotId,
        bytes32 _hash
    ) public returns (bool) {
        bool isValid = snapshots[_snapshotId].hash == _hash;
        emit SnapshotVerified(_snapshotId, isValid);
        return isValid;
    }
    
    function getSnapshot(bytes32 _snapshotId) 
        public 
        view 
        returns (Snapshot memory) 
    {
        return snapshots[_snapshotId];
    }
    
    function getUserSnapshots(address _user)
        public
        view
        returns (bytes32[] memory)
    {
        return userSnapshots[_user];
    }
}
