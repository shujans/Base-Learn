1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "SillyStringUtils.sol" নামরে একটা File Create করুন
3. "SillyStringUtils.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

library SillyStringUtils {
    struct Haiku {
        string line1;
        string line2;
        string line3;
    }

    function shruggie(string memory _input) internal pure returns (string memory) {
        return string.concat(_input, unicode" 🤷");
    }
}

এই ফাইলের কোড Compile এবং Deploy  করার কোন দরকার নাই শুধু আপনি সেভ করে রাখলেই হবে 