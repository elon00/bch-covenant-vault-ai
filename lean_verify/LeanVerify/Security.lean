import LeanVerify.Invariants
namespace LeanVerify
theorem bch_covenant_vault_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_covenant_vault_aiMint st amt val = none := by
  simp [bch_covenant_vault_aiMint, hLock]

theorem bch_covenant_vault_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_covenant_vault_aiUnitCostWei) : bch_covenant_vault_aiMint st amt val = none := by
  unfold bch_covenant_vault_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_covenant_vault_ai_zero_owner_rejected (st : ContractState) :
    bch_covenant_vault_aiAcceptOwner st 0 = none := by
  simp [bch_covenant_vault_aiAcceptOwner]
end LeanVerify
