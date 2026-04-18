// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract TipJar {
    // 팁 정보를 저장할 구조체
    struct Tip {
        address sender;    // 보낸 사람
        string message;    // 응원 메시지
        uint256 amount;    // 금액 (Wei 단위)
        uint256 timestamp; // 보낸 시간
    }

    // 팁 목록 저장
    Tip[] private tips;
    address public owner;

    // 새로운 팁이 올 때마다 발생시킬 이벤트 (프론트엔드 연동용)
    event NewTip(address indexed from, uint256 timestamp, string message, uint256 amount);

    constructor() {
        owner = msg.sender; // 컨트랙트 배포자를 주인으로 설정
    }

    // 팁 보내기 함수 (확장 기능: 메시지 포함)
    function sendTip(string memory _message) public payable {
        require(msg.value > 0, unicode"0보다 큰 금액을 보내야 합니다.");
        tips.push(Tip(
            msg.sender,
            _message,
            msg.value,
            block.timestamp
        ));

        emit NewTip(msg.sender, block.timestamp, _message, msg.value);
    }

    // 모든 팁 내역 확인 함수
    function getAllTips() public view returns (Tip[] memory) {
        return tips;
    }

    // 모인 팁 출금 (주인만 가능)
    function withdrawTips() public {
        require(msg.sender == owner, unicode"주인만 출금할 수 있습니다.");
        payable(owner).transfer(address(this).balance);
    }
}