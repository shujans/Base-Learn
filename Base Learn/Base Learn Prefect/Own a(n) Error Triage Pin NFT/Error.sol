1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "Error.sol" নামরে একটা File Create করুন
3. "Error.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract ErrorTriageExercise {
    /**
     * Finds the difference between each uint with its neighbor (a to b, b to c, etc.)
     * and returns a uint array with the absolute integer difference of each pairing.
     */
 function diffWithNeighbor(
    uint _a,
    uint _b,
    uint _c,
    uint _d
) public pure returns (uint[] memory) {
    // Declare and initialize a fixed-size array in memory
    uint[] memory results = new uint[](3);

    results[0] = _a > _b ? _a - _b : _b - _a;
    results[1] = _b > _c ? _b - _c : _c - _b;
    results[2] = _c > _d ? _c - _d : _d - _c;

    return results;
}

    /**
     * Changes the _base by the value of _modifier. Base is always >= 1000. Modifiers can be
     * between positive and negative 100.
     */
    function applyModifier(
        uint _base,
        int _modifier
    ) public pure returns (uint) {
        if (_modifier < 0) {
            uint absModifier = uint(-_modifier);
            require(_base >= absModifier, "Result would underflow");
            return _base - absModifier;
        } else {
            return _base + uint(_modifier);
        }
    }

    /**
     * Pop the last element from the supplied array, and return the popped
     * value (unlike the built-in function)
     */
    uint[] arr;

    function popWithReturn() public returns (uint) {
        require(arr.length > 0, "Array is empty");
        uint lastValue = arr[arr.length - 1];
        arr.pop();
        return lastValue;
    }

    // Utility functions
    function addToArr(uint _num) public {
        arr.push(_num);
    }

    function getArr() public view returns (uint[] memory) {
        return arr;
    }

    function resetArr() public {
        delete arr;
    }
}


4. code compile করুন.

5. আপনার metamask wallet থেকে Base sepolia network সিলেক্টেড আছে কিনা সেটা চেক করুন 

6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন

7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 

8. এই লিংকে যান 👉 https://docs.base.org/learn/error-triage/error-triage-exercise

9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 

10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন


