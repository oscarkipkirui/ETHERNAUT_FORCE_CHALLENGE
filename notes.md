# Ethernaut — Force Hack Notes

This document contains all the notes and explanations behind the solution for the **Force** level from the Ethernaut wargame.  
It focuses on the concepts, reasoning, and Solidity behaviors encountered while building the exploit.

---

## 🧩 Problem Summary

The Ethernaut target contract:

- has **no** `receive()` function
- has **no** `fallback()`
- has **no** `payable` functions

Therefore, it cannot accept ETH through normal transfers such as:

- `transfer`
- `send`
- `call{value: ... }`

However, the challenge asks us to _increase its balance_, even though it cannot accept ETH the normal way.

---

## 🔥 Key Insight — Forcing ETH With `selfdestruct`

Solidity allows a contract to send all of its ETH to **any address**, even if that address is not payable, by using:

```solidity
selfdestruct(payableAddress);
```
