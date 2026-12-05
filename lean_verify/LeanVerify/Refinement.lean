import LeanVerify.Correctness
namespace LeanVerify
def bryan_parno_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bryan_parno_aiMint bryan_parno_aiInit 2 (2 * bryan_parno_aiUnitCostWei)).isSome = true := by decide
example : bryan_parno_aiMint { bryan_parno_aiInit with locked := 2 } 1 bryan_parno_aiUnitCostWei = none := by decide
example : bryan_parno_aiAcceptOwner bryan_parno_aiInit 0 = none := by decide
end LeanVerify
