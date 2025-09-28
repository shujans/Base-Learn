1. প্রথমে এই লিংকে যান 👉 https://remix.ethereum.org/ 
2. "Contracts" নামের folder এর মধ্যে "AddressBookFactory.sol" নামরে একটা File Create করুন
3. "AddressBookFactory.sol" File এর মধ্যে নিচের কোড পেষ্ট করুন 

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;
import "./AddressBook.sol";
/// @title AddressBookFactory Contract
contract AddressBookFactory {
    /// @notice Deploy a new AddressBook contract and assign caller as owner
    function deploy() external returns (address) {
        AddressBook newBook = new AddressBook(msg.sender);
        return address(newBook);
    }
}

4. code compile করুন.

5. আপনার metamask wallet থেকে Base sepolia network সিলেক্টেড আছে কিনা সেটা চেক করুন 

6. Run & Deploy বাটনে ক্লিক করে আপনার জন্য একটা contract Deploy করুন

7. নিচের দিকে successful ম্যাসেজ দেখতে পাবেন এবং সেখানে আপনার Contract Address দেখতে পাবেন সেই Contract Address কপি করবেন 

8. এই লিংকে যান 👉 https://docs.base.org/learn/new-keyword/new-keyword-exercise

9. লিংকে গিয়ে স্কলডাউন করে নিচে যাবেন সেখানে আপনার base Wallet connect  করেবেন 

10. copy করা Contract Address  পেষ্ট করুন তারপরে submit বাটনে ক্লিক করুন



