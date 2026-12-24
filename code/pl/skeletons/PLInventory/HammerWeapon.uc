// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.HammerWeapon'
class HammerWeapon extends BatonWeapon
	hidecategories(Shadow);

state Active
{
}

defaultproperties
{
	FPAttachmentClass=Class'PLInventory.HammerAttachmentFP'
	BloodTextures=/* Array type was not detected. */
	AltFireSound=Sound'EDWeaponSounds.Fight.Swing2'
	OverrideHUDIcon=Texture'HammerTex.hud_Hammer'
	AmmoName=Class'PLInventory.HammerAmmoInv'
	FireSound=Sound'EDWeaponSounds.Fight.Swing1'
	GroupOffset=25
	PickupClass=Class'PLInventory.HammerPickup'
	AttachmentClass=Class'PLInventory.HammerAttachment'
	ItemName="Hammer"
	Mesh=SkeletalMesh'ED_Weapons.ED_Hammer_NEW'
	Skins=/* Array type was not detected. */
}
