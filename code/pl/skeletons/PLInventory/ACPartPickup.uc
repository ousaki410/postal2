// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.ACPartPickup'
class ACPartPickup extends OwnedPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

function ();

defaultproperties
{
	bUseForErrands=true
	InventoryType=Class'PLInventory.ACPartInv'
	PickupMessage="You picked up some air conditioning parts."
	DrawType=8
	StaticMesh=StaticMesh'PLPickupMesh.aircon.ac_motor'
}
