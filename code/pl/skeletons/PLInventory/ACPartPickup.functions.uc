// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.ACPartPickup.TakeAmountFromInv

function TakeAmountFromInv()
{
	local @NULL p2inv;

	p2inv.ReduceAmount(amounttoremove,, NewMesh, IsTainted, true);
	SetStaticMesh(NewMesh);
	return;
}
