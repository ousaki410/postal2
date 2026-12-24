// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.WeedPickup'
class WeedPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

function ();

defaultproperties
{
	AmmoGiveCount=10
	DeadNPCAmmoGiveRange=(Min=5.0000000,Max=10.0000000)
	BounceSound=Sound'MiscSounds.Doors.MetalCrateDoor'
	ShortSleeveType=Class'PLInventory.WeedWeapon'
	InventoryType=Class'PLInventory.WeedWeapon'
	PickupMessage="You picked up a weed whacker."
	DrawType=8
	Rotation=(Pitch=0,Yaw=-16384,Roll=0)
	StaticMesh=StaticMesh'PL_WeedWhackerStatics.weedeater_static'
	DrawScale=1.0000000
}
