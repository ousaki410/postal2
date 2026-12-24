// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.PLSwordPickup'
class PLSwordPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

function ();

defaultproperties
{
	BounceSound=Sound'AWSoundFX.Machete.machetehitground'
	InventoryType=Class'PLInventory.PLSwordWeapon'
	PickupMessage="You picked up the Bitch's katana!"
	DrawType=8
	StaticMesh=StaticMesh'PLPickupMesh.Weapons.PU_PLSword'
}
