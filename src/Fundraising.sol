//SPDX-License-Identifier: MIT
pragma solidity 0.8.33;

import {ETHtoUSDConverter} from "./ETHtoUSDConverter.sol";

error Fundraising__NotTheOwner();

contract Fundraising {
    using ETHtoUSDConverter for uint256;
    uint256 public constant MINIMUM_AMOUNT_SENT = 10e18;
    address[] listOfSenders;
    mapping(address sender => uint256 amountSent) public amountSentByAddress;
    address public immutable i_owner;

    constructor() {
        i_owner = msg.sender;
    }

    function sendMoney() public payable {
        require(msg.value.convertETHToUSD() >= MINIMUM_AMOUNT_SENT, "Did not send enough money");
        listOfSenders.push(msg.sender);
        amountSentByAddress[msg.sender] = amountSentByAddress[msg.sender] + msg.value;
    }

    function withdraw() public onlyTheOwnerCanExecute {
        for (uint256 senderIndex = 0; senderIndex < listOfSenders.length; senderIndex++) {
            address sender = listOfSenders[senderIndex];
            amountSentByAddress[sender] = 0;
        }
        listOfSenders = new address[](0);
        (bool callSuccess,) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "call failed");
    }

    modifier onlyTheOwnerCanExecute() {
        if (msg.sender != i_owner) revert Fundraising__NotTheOwner();
        _;
    }

    receive() external payable {
        sendMoney();
    }

    fallback() external payable {
        sendMoney();
    }
}
