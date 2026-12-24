// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.RevolverPickup'
class RevolverPickup extends P2DualWieldWeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

function ();

defaultproperties
{
	AmmoGiveCount=6
	DeadNPCAmmoGiveRange=(Min=2.0000000,Max=5.0000000)
	BounceSound=Sound'MiscSounds.PickupSounds.gun_bounce'
	MPAmmoGiveCount=20
	ShortSleeveType=Class'PLInventory.RevolverWeapon'
	InventoryType=Class'PLInventory.RevolverWeapon'
	PickupMessage="You picked up a Revolver"
	DrawType=8
	StaticMesh=StaticMesh'PLPickupMesh.Weapons.PU_Revolver'
	DrawScale=1.0000000
	CollisionRadius=40.0000000
	CollisionHeight=5.0000000
}
