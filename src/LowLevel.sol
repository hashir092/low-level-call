// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LowLevel {
    uint256 public number;

    // Low-level CALL
    function callSetNumber(address target, uint256 _number) external {
        (bool success,) = target.call(abi.encodeWithSignature("setNumber(uint256)", _number));

        require(success, "Call failed");
    }

    // Fallback
    fallback() external payable {
        number = 100;
    }

    receive() external payable {}
}

contract Target {
    uint256 public number;

    function setNumber(uint256 _number) external {
        number = _number;
    }

    function getNumber() external view returns (uint256) {
        return number;
    }
}
