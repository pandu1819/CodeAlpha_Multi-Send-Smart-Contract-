// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title MultiSend Smart Contract
/// @author Neehha
/// @notice This contract allows splitting Ether equally among multiple addresses
/// @dev Uses .call for sending Ether safely
contract MultiSend {
    /// @notice Distributes Ether equally among recipients
    /// @param recipients An array of payable Ethereum addresses
    function multiSend(address payable[] memory recipients) public payable {
        require(recipients.length > 0, "No recipients provided");
        require(msg.value > 0, "No Ether sent");

        uint256 amountPerRecipient = msg.value / recipients.length;

        for (uint256 i = 0; i < recipients.length; i++) {
            (bool success, ) = recipients[i].call{value: amountPerRecipient}("");
            require(success, "Transfer failed");
        }

        // Refund any remainder to sender
        uint256 remainder = msg.value - (amountPerRecipient * recipients.length);
        if (remainder > 0) {
            payable(msg.sender).transfer(remainder);
        }
    }
}
