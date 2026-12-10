
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LowLevel {
    uint256 public number;

    // Low-level CALL
    function callSetNumber(address target, uint256 _number) external {
        (bool success, bytes memory data) = target.call(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        require(success, "Call failed");
    }

    // Low-level STATICCALL
    function staticCallGetNumber(address target)
        external
        view
        returns (uint256)
    {
        (bool success, bytes memory data) = target.staticcall(
            abi.encodeWithSignature("getNumber()")
        );

        require(success, "Staticcall failed");

        return abi.decode(data, (uint256));
    }

    // Low-level DELEGATECALL
    function delegateCallSetNumber(address target, uint256 _number) external {
        (bool success, bytes memory data) = target.delegatecall(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        require(success, "Delegatecall failed");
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
