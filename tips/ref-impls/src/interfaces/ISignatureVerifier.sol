// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20 <0.9.0;

/// @title ISignatureVerifier
/// @notice TIP-1020 signature verification precompile interface.
interface ISignatureVerifier {

    error InvalidFormat();
    error InvalidSignature();

    function recover(bytes32 hash, bytes calldata signature) external view returns (address signer);

    function verify(
        address signer,
        bytes32 hash,
        bytes calldata signature
    )
        external
        view
        returns (bool);

}
