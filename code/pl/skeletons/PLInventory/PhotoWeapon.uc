// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.PhotoWeapon'
class PhotoWeapon extends ClipboardWeapon
	hidecategories(Shadow);

state ReturnToIdle
{
}

defaultproperties
{
	PhotoGestureEndDelay=(Min=0.5000000,Max=0.7500000)
	ReactionSounds=/* Array type was not detected. */
	SamePersonSounds=/* Array type was not detected. */
	DebugFont=Font'P2Fonts.Fancy24'
	WritingSound=none
	HudHint1="Press %KEY_Fire% to"
	HudHint2="ask someone about Champ."
	HudHint3=""
	WeaponSpeedLoad=1.5000000
	WeaponSpeedReload=1.5000000
	WeaponSpeedHolster=3.5000000
	WeaponSpeedShoot1=1.2000000
	WeaponSpeedShoot1Rand=0.3000000
	AmmoName=Class'PLInventory.PhotoAmmoInv'
	PickupClass=Class'PLInventory.PhotoPickup'
	PlayerViewOffset=(X=2.0000000,Y=0.0000000,Z=-7.0000000)
	AttachmentClass=Class'PLInventory.PhotoAttachment'
	ItemName="Photo"
	Mesh=SkeletalMesh'PL_Weapons_Anims.PL_LostDog'
	Skins=/* Array type was not detected. */
}
