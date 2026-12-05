-- Grounded in bch-covenant-vault-ai (contracts/BCHCOVProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_covenant_vault_aiUnitCostWei : Nat := 100000
def bch_covenant_vault_aiMaxCap : Nat := 10000
def bch_covenant_vault_aiDecimals : Nat := 9
inductive BchCovenantVaultAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
