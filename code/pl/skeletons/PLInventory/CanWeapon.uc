// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.CanWeapon'
class CanWeapon extends ClipboardWeapon
	hidecategories(Shadow);

state Idle
{
}

defaultproperties
{
	DonationTable=/* Array type was not detected. */
	MoneyReceivedLots=Sound'PL_WeaponSnd.CC-MultiCoin11'
	MoneyReceivedLittle=Sound'PL_WeaponSnd.CC-SingleCoin03'
	HudHint2="someone to donate money."
	FirstPersonMeshSuffix="Collection_SM"
	AmmoName=Class'PLInventory.CanAmmoInv'
	PickupClass=Class'PLInventory.CanPickup'
	AttachmentClass=Class'PLInventory.CanAttachment'
	ItemName="Collection Can"
	Mesh=SkeletalMesh'MrD_PL_Anims.Collection_SM'
	Skins=/* Array type was not detected. */
}
