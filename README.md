# Fundraising (Basic)

A basic Fundraising solidity smart contract built on Foundry development framework.

## Overview

This Fundraising smart contract allows anyone to send funds and is able to track donors and their contributions, This contract accepts ether donations but
ensure a minimum USD value for each contribution regardless of ETH price fluctuations, This is made possible by integrating this contract with external price feed through a Chainlink oracle to get reliable USD/ETH price data on-chain, Access control implementation makes sure only authorized parties can withdraw funds.

## Functionality

- ```sendMoney()``` function allows donations greater than or equal to 10 USD, which is checked by converting ETH to USD.
  
- Live conversions are handled by ```convertETHToUSD()``` function which is part of a dedicated library placed inside "ETHtoUSDConverter.sol".

- This library also contains ```priceOfOneETHinUSD()``` function which is connected to Chainlink Oracle price feed contract to get live prices of ETH/USD.

- ```withdraw()``` function with ```onlyTheOwnerCanExecute()``` access control modifier allows only the owner of this contract to withdraw funds  

- ```receive()``` and ```fallback()``` functions can handle donations directly to the contract if ```sendMoney()``` function is not triggered 
