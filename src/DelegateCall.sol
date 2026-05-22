        // SPDX-License-Identifier: MIT
        pragma solidity ^0.8.20;

        contract DelegateCall {
            // SAME storage layout as Logic contract
            uint256 public num;

            address public logicAddress;

            constructor(address _logicAddress) {
                logicAddress = _logicAddress;
            }

            function setLogic(address _logicAddress) public {
                logicAddress = _logicAddress;
            }

            // delegatecall wrapper
            function setNum(uint256 _num) public {
                (bool success, ) = logicAddress.delegatecall(
                    abi.encodeWithSignature("setNum(uint256)", _num)
                );
                require(success, "delegatecall failed");
            }

            function increment() public {
                (bool success, ) = logicAddress.delegatecall(
                    abi.encodeWithSignature("increment()")
                );
                require(success, "delegatecall failed");
            }
        }