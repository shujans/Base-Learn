1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "ControlStructures.sol" নামরে একটা File Create করুন
3. "ControlStructures.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;
contract ControlStructures {
    /// @notice Custom error for after-hours access
    error AfterHours(uint time);

    /// @notice Returns "Fizz", "Buzz", "FizzBuzz", or "Splat" based on divisibility
    /// @param _number Number to check
    function fizzBuzz(uint _number) public pure returns (string memory) {
        if (_number % 3 == 0 && _number % 5 == 0) {
            return "FizzBuzz";
        } else if (_number % 3 == 0) {
            return "Fizz";
        } else if (_number % 5 == 0) {
            return "Buzz";
        } else {
            return "Splat";
        }
    }

    /// @notice Responds based on the given time of day
    /// @param _time The time in 24-hour format (e.g., 1330 for 1:30 PM)
    function doNotDisturb(uint _time) public pure returns (string memory) {
        // Panic if time is invalid (>= 2400)
        assert(_time < 2400);

        // Reject after hours
        if (_time > 2200 || _time < 800) {
            revert AfterHours(_time);
        }

        // At lunch
        if (_time >= 1200 && _time <= 1259) {
            revert("At lunch!");
        }

        // Morning
        if (_time >= 800 && _time <= 1199) {
            return "Morning!";
        }

        // Afternoon
        if (_time >= 1300 && _time <= 1799) {
            return "Afternoon!";
        }

        // Evening
        if (_time >= 1800 && _time <= 2200) {
            return "Evening!";
        }

        // Fallback — should never hit this, but return empty just in case
        return "";
    }
}

4. code compile করুন.

5. আপনার metamask wallet থেকে Base sepolia network সিলেক্টেড আছে কিনা সেটা চেক করুন 

6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন

7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 

8. এই লিংকে যান 👉 https://docs.base.org/learn/control-structures/control-structures-exercise

9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 

10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন