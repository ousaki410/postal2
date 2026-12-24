// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.PL_DildoPickup'
class PL_DildoPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

function ();

defaultproperties
{
	BounceSound=Sound'MiscSounds.Props.woodhitsground1'
	InventoryType=Class'PLInventory.PL_DildoWeapon'
	PickupMessage="You picked up a Dildo."
	DrawType=8
	RelativeRotation=(Pitch=0,Yaw=0,Roll=16383)
	StaticMesh=StaticMesh'MrD_PL_Mesh.Weapons.GimpsDildoWeapon'
	DrawScale=1.0000000
}
