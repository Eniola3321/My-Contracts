// SPDX-License-Identifier: MIT
// https://solidity-by-example.org/events
pragma solidity ^0.8.30;
import "@thirdweb-dev/contracts/extension/ContractMetadata.sol";

contract ProfileStatus is ContractMetadata{
    address public owner;
    constructor() {
        owner = msg.sender;
    }
    struct Status {
        string statusMessage;
        bool exists;
    }
    mapping(address => Status) public userStatus;
    event StatusCreated(address indexed wallet, string status);
    event StatusUpdated(address indexed wallet, string newStatus);
function createStatus(string memory _status) public {
    require(!userStatus[msg.sender].exists, "Status already exists"); 
     userStatus[msg.sender] = Status({statusMessage: _status, exists: true});
     emit StatusCreated(msg.sender, _status);
}
function updateStatus(string memory _newStatus) public {
    require(userStatus[msg.sender].exists, "Status does not exists"); 
    userStatus[msg.sender].statusMessage = _newStatus;
    emit StatusUpdated(msg.sender, _newStatus);
}
function getStatus(address _wallet) public view returns(string memory){
    require(userStatus[_wallet].exists, "Status does not exist");
    return userStatus[_wallet].statusMessage;
}
function _canSetContractURI() internal view virtual override returns(bool){
    return msg.sender == owner;
}
}