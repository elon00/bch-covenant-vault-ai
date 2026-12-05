import LeanVerify.Correctness
namespace LeanVerify
def bch_covenant_vault_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_covenant_vault_aiMint bch_covenant_vault_aiInit 2 (2 * bch_covenant_vault_aiUnitCostWei)).isSome = true := by decide
example : bch_covenant_vault_aiMint { bch_covenant_vault_aiInit with locked := 2 } 1 bch_covenant_vault_aiUnitCostWei = none := by decide
example : bch_covenant_vault_aiAcceptOwner bch_covenant_vault_aiInit 0 = none := by decide
end LeanVerify
