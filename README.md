# Ethernaut — Force Hack (Foundry Solution)

This repository contains my solution to the **Force** level from the Ethernaut wargame.  
The challenge is simple: the target contract has **no payable function**, meaning it cannot receive ETH directly.

However, in Solidity, any contract **can be forced to receive ETH** using `selfdestruct`.  
This repository contains a minimal helper contract that self-destructs and sends ETH to the Ethernaut Force instance.

---

## 🧩 Challenge Idea

The Ethernaut _Force_ level tests the following concepts:

- A contract **cannot reject ETH sent by `selfdestruct`**
- Even if a contract has no `payable` function, its balance can be increased
- Anyone can force ETH into _any_ contract

---

## 📂 Project Structure
