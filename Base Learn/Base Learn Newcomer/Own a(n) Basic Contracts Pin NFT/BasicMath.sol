1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "BasicMath.sol" নামরে একটা File Create করুন
3. "BasicMath.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract BasicMath {

    // Adder function
    function adder(uint _a, uint _b) public pure returns (uint sum, bool error) {
        // Check for overflow using the safe addition formula
        unchecked {
            uint result = _a + _b;
            if (result < _a) {
                // Overflow has occurred
                return (0, true);
            }
        }
        // No overflow
        return (_a + _b, false);
    }

    // Subtractor function
    function subtractor(uint _a, uint _b) public pure returns (uint difference, bool error) {
        // Check for underflow using the safe subtraction formula
        if (_b > _a) {
            // Underflow has occurred
            return (0, true);
        }
        // No underflow
        return (_a - _b, false);
    }
}

4. code compile করুন.
5. আপনার metamask wallet থেকে Base sepolia network সিলেক্ট করুন 
6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন
7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 
8. এই লিংকে যান 👉 https://docs.base.org/learn/deployment-to-testnet/deployment-to-testnet-exercise
9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 
10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন

