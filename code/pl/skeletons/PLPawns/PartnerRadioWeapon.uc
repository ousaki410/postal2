// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerRadioWeapon'
class PartnerRadioWeapon extends P2Weapon
	hidecategories(Shadow);

function ();

defaultproperties
{
	CommandList=/* Array type was not detected. */
	CommandMenuBox=Texture'MpHUD.HUD.field_gray'
	CommandMenuRendering=(Scale=(X=0.5000000,Y=3.5000000),Dimensions=(X=512.0000000,Y=128.0000000))
	SelectedMenuRendering=(Scale=(X=0.6000000,Y=0.5000000),Dimensions=(X=512.0000000,Y=128.0000000))
	CommandMenuItemPosOffset=0.0500000
	CommandMenuItemFont=Font'P2Fonts.Fancy48'
	CommandMenuItemRendering=(pos=(X=0.0200000,Y=0.0200000),Scale=(X=0.5000000,Y=0.5000000))
	ActiveTimeFactor=0.1000000
	PartnerSpawnDelay=0.2500000
	PartnerSpawnRadius=256.0000000
	PartnerSpawnOffset=(X=128.0000000,Y=128.0000000,Z=0.0000000)
	PartnerClass=Class'PLPawns.PLUncleDaveHelper'
	bHasPistol=true
	RadioBoltonBone="Bip01 R Hand"
	DebugTextRendering=(pos=(X=0.0200000,Y=0.7500000),Scale=(X=0.5000000,Y=0.5000000))
	RecognitionDist=600.0000000
	ShotCountMaxForNotify=0
	holdstyle=8
	switchstyle=8
	firingstyle=8
	NoAmmoChangeState="EmptyDownWeapon"
	MinRange=400.0000000
	ShakeOffsetTime=2.0000000
	bBumpStartsFight=false
	FirstPersonMeshSuffix="Grenade"
	WeaponSpeedLoad=1.2500000
	WeaponSpeedReload=1.2500000
	WeaponSpeedHolster=1.5000000
	WeaponSpeedShoot1Rand=0.5000000
	WeaponSpeedShoot2=2.0000000
	WeaponSpeedIdle=0.4000000
	OverrideHUDIcon=Texture'AW7Tex.Icons.hud_copradio'
	AmmoName=Class'Inventory.InfiniteAmmoInv'
	FireSound=Sound'WeaponSounds.grenade_fire'
	InventoryGroup=10
	GroupOffset=99
	PickupClass=Class'PLPawns.PartnerRadioPickup'
	PlayerViewOffset=(X=1.0000000,Y=0.0000000,Z=-10.0000000)
	BobDamping=0.9750000
	AttachmentClass=Class'Inventory.GrenadeAttachment'
	ItemName="Partner Radio"
	Mesh=SkeletalMesh'MP_Weapons.MP_LS_Grenade'
	Skins=/* Array type was not detected. */
}
