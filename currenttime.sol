// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimeStampStorage {
    // Cấu trúc để lưu trữ cả tin nhắn và thời điểm gửi
    struct MessageEntry {
        uint256 timestamp;
        string content;
    }

    // Biến lưu trữ tin nhắn cuối cùng
    MessageEntry public lastEntry;

    // Sự kiện để dễ dàng theo dõi trên Base Scan
    event MessageStored(uint256 timestamp, string content);

    /**
     * @dev Lưu tin nhắn cùng với thời điểm hiện tại của block
     * @param _message Nội dung tin nhắn bạn muốn gửi
     */
    function sendMessage(string memory _message) public {
        // block.timestamp là biến toàn cục có sẵn trong Solidity 
        // Nó trả về thời gian hiện tại của khối (Unix Timestamp)
        lastEntry = MessageEntry({
            timestamp: block.timestamp,
            content: _message
        });

        emit MessageStored(block.timestamp, _message);
    }

    /**
     * @dev Hàm hỗ trợ xem thời gian lưu trữ dưới dạng con số
     */
    function getLastTimestamp() public view returns (uint256) {
        return lastEntry.timestamp;
    }
}