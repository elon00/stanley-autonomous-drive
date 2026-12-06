import LeanVerify.State
namespace LeanVerify
def stanley_autonomous_driveMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * stanley_autonomous_driveUnitCostWei then none
  else if st.totalSupply + amount > stanley_autonomous_driveMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def stanley_autonomous_driveAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
