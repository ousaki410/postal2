// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.FGrenadeWeapon'
class FGrenadeWeapon extends GrenadeWeapon
	hidecategories(Shadow);

function ();

defaultproperties
{
	AltHint1="Alt Fire %KEY_AltFire% to"
	HudHint1="Hold Fire %KEY_Fire%"
	HudHint2="to charge them longer."
	AmmoName=Class'PLInventory.FGrenadeAmmoInv'
	FireSound=Sound'PL_FlashGrenadeSound.FlashGrenade_Fire'
	InventoryGroup=7
	PickupClass=Class'PLInventory.FGrenadePickup'
	PlayerViewOffset=(X=5.0000000,Y=2.0000000,Z=-12.0000000)
	AttachmentClass=Class'PLInventory.FGrenadeAttachment'
	ItemName="Flash Grenade"
	Mesh=SkeletalMesh'MrD_PL_Anims.MP_LS_FlashGrenade'
}
