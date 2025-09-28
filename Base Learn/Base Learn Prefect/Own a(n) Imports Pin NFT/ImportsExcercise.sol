1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "ImportsExcercise.sol" নামরে একটা File Create করুন
3. "ImportsExcercise.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

// Importing the SillyStringUtils library
import "./SillyStringUtils.sol";

contract ImportsExercise {
    using SillyStringUtils for string;

    // Public Haiku instance stored in contract
    SillyStringUtils.Haiku public haiku;

    /// @notice Save a new haiku
    /// @param _line1 First line
    /// @param _line2 Second line
    /// @param _line3 Third line
    function saveHaiku(string memory _line1, string memory _line2, string memory _line3) public {
        haiku = SillyStringUtils.Haiku({
            line1: _line1,
            line2: _line2,
            line3: _line3
        });
    }

    /// @notice Returns the haiku as a struct (not as individual strings)
    function getHaiku() public view returns (SillyStringUtils.Haiku memory) {
        return haiku;
    }

    /// @notice Returns a haiku with 🤷 appended to line3 (without modifying the original)
    function shruggieHaiku() public view returns (SillyStringUtils.Haiku memory) {
        SillyStringUtils.Haiku memory modified = haiku;
        modified.line3 = modified.line3.shruggie();
        return modified;
    }
}

4. code compile করুন.

5. আপনার metamask wallet থেকে Base sepolia network সিলেক্টেড আছে কিনা সেটা চেক করুন 

6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন

7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 

8. এই লিংকে যান 👉 https://docs.base.org/learn/imports/imports-exercise

9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 

10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন

