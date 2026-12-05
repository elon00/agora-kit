-- Grounded in agora-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def agora_kitUnitCostWei : Nat := 100000
def agora_kitMaxCap : Nat := 10000
def agora_kitDecimals : Nat := 18
inductive AgoraKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
