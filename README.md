# **Aleo Private Token — Compliant Private Tokens Workshop (Uyo, Nigeria)**

## **Overview**

**Aleo Private Token** was built during a hands-on workshop on creating **privacy-preserving fungible tokens** on the **Aleo blockchain**.  
It demonstrates **public and private minting**, tested via the **Aleo CLI**, and deployed to the **Aleo Testnet**.  

By integrating the `workshop_ofac.aleo` module, the project combines **on-chain transparency** with **regulatory compliance**, showing how to build privacy-aware, regulation-ready digital assets.

---

## **Purpose**

The workshop trained Aleo developers in Uyo to:

- Build compliant token programs.  
- Use **public mappings** and **private records**.  
- Add **OFAC-style compliance checks**.  
- Apply **zero-knowledge proofs (ZKPs)** for secure operations.

---

## **Core Concepts**

### **Public Operations**

Operate transparently on-chain using mappings.  
Examples:
- `mint_public`: Mints tokens after compliance check.  
- `transfer_public`: Transfers tokens between visible balances.  

### **Private Operations**

Use Aleo’s record system for confidential transfers:
```aleo
record Token {
  owner: address,
  amount: u64
}
```
Examples:
- `mint_private`: Issues encrypted token records.  
- `transfer_private`: Moves tokens privately via record consumption.

### **Compliance Layer**

All functions call:
```aleo
workshop_ofac.aleo/address_check(address)
```
This async check ensures all transactions meet compliance rules **before** state updates.

---

## **Functions**

| Function | Visibility | Description |
| -------- | ----------- | ----------- |
| `mint_public` | Public | Mints tokens after compliance validation. |
| `mint_private` | Private | Issues encrypted token records. |
| `transfer_public` | Public | Transfers visible balances. |
| `transfer_private` | Private | Moves tokens privately. |

---

## **Deployment**

- **Program:** `suiphtfundsleo.aleo`  
- **Dependency:** `workshop_ofac.aleo`  
- **Platform:** Aleo Testnet  
- **Deployment ID:** `at1gj6857shf2z80y6czlflgm8ktpvr7yensrxky0dzsq0cxsn02s9qvmsqyp`  
- **Execution ID:** `at1hvlvj5d3vmhjd2czzt6z3vlc04zll236t5e2xdjds4mmcq5ps5fqzuz8pu`  

**Commands:**
```bash
leo build
leo deploy
leo run mint_public recipient_address 100u64
leo run transfer_private sender_record recipient_address 50u64
```

---

## **Learning Outcomes**

Participants learned to:

- Work with **mappings** and **records**.  
- Write **async compliance logic**.  
- Manage **public and private states** securely.  
- Combine **privacy and accountability** in Aleo programs.

---

## **Summary**

The **Aleo Private Token** showcases how **privacy and compliance can coexist** in decentralized systems.  
It serves as a model for building **compliant, privacy-first token infrastructures** on Aleo — merging confidentiality, transparency, and technical integrity.  
