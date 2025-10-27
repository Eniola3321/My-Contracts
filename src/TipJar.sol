// SPDX-License-Identifier: MIT
// https://solidity-by-example.org/events
pragma solidity ^0.8.30;
import "@thirdweb-dev/contracts/extension/ContractMetadata.sol";
contract TipJar is ContractMetadata {
    address public owner;
    event TipReceived(address indexed tipper, uint256 amount);
    event TipWithdraw(address indexed owner, uint256 amount); 
constructor() {
    owner = msg.sender;
}
modifier onlyOwner(){
require(msg.sender == owner, "Only owner can call this function");
_;
}
function tip()public payable{
require(msg.value > 0, "You must send some tip ");
emit TipReceived(msg.sender, msg.value);
}
function withdrawalTip() public onlyOwner {
    uint256 checkBalance = address(this).balance;
require(checkBalance > 0, "There is no tip to withdraw. ");
payable(owner).transfer(checkBalance);
emit TipWithdraw(owner, checkBalance);
}
function getBalance() public view returns(uint256){ 
    return address(this).balance;
}
function _canSetContractURI() internal view virtual override returns(bool){
    return msg.sender == owner;
}
}  