// SPDX-License-Identifier: MIT
// https://solidity-by-example.org/events
pragma solidity ^0.8.30;


contract MessageBoard {
    address public owner;
    string [] public messages;
    event NewMessage(address indexed owner, string message);

    constructor(){
        owner = msg.sender;  
    }
    function postMessage(string memory message) public{
        require(msg.sender == owner, "Only owner can post messages");
        messages.push(message);
        emit NewMessage(msg.sender, message); 
         }
    function getMessageCount() public view returns(uint){
    return messages.length; 
    }
    function getMessage(uint256 _index) public view returns(string memory){
     require(_index < messages.length, "Index out of bounds");
     return messages[_index];   
    }
}