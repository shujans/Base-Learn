1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "UnburnableToken.sol" নামরে একটা File Create করুন
3. "UnburnableToken.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "hardhat/console.sol";

contract UnburnableToken {
    
    // Custom errors for clarity and gas efficiency
    error TokensClaimed();
    error AllTokensClaimed();
    error UnsafeTransfer(address _to);

    // --- State Variables ---
    mapping(address => uint) public balances;
    mapping(address => bool) private hasClaimed;

    uint public totalSupply;
    uint public totalClaimed;

    // --- Constructor ---
    constructor() {
        totalSupply = 100_000_000;
    }

    // --- Functions ---
    
    /// @dev Allows a wallet to claim a one-time allocation of 1000 tokens.
    function claim() public {
        if (hasClaimed[msg.sender]) {
            revert TokensClaimed();
        }

        if (totalClaimed + 1000 > totalSupply) {
            revert AllTokensClaimed();
        }

        balances[msg.sender] += 1000;
        totalClaimed += 1000;
        hasClaimed[msg.sender] = true;
    }

    /// @dev Transfers tokens safely from the sender to a specified address.
    /// @param _to The recipient's address.
    /// @param _amount The amount of tokens to transfer.
    function safeTransfer(address _to, uint _amount) public {
        // Check for the zero address and a positive ETH balance
        if (_to == address(0) || _to.balance == 0) {
            revert UnsafeTransfer(_to);
        }

        // Standard checks for token transfers
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
    }
}


4. code compile করুন.

5. আপনার metamask wallet থেকে Base sepolia network সিলেক্টেড আছে কিনা সেটা চেক করুন 

6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন

7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 

8. এই লিংকে যান 👉 https://docs.base.org/learn/token-development/minimal-tokens/minimal-tokens-exercise

9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 

10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন

