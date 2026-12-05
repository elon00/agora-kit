import LeanVerify.Correctness
namespace LeanVerify
def agora_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (agora_kitMint agora_kitInit 2 (2 * agora_kitUnitCostWei)).isSome = true := by decide
example : agora_kitMint { agora_kitInit with locked := 2 } 1 agora_kitUnitCostWei = none := by decide
example : agora_kitAcceptOwner agora_kitInit 0 = none := by decide
end LeanVerify
