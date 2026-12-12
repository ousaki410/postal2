class P2Weapon extends Weapon
	abstract
	hidecategories(Shadow);

function ();

defaultproperties
{
	ShotCountMaxForNotify=1
	AI_BurstCountMin=1
	PawnHitMarkerMade=Class'Postal2Game.PawnShotMarker'
	bMakeInfiniteForNPCs=true
	NoAmmoChangeState="DownWeapon"
	ReticleTexture=Texture'P2Misc.Reticle.Reticle_Crosshair_Cross'
	ReticleDefaultColor=(R=255,G=255,B=255,A=90)
	ReticleColor=(R=255,G=255,B=255,A=90)
	ShakeRollRate=12000.0000000
	ShakeOffsetTime=1.0000000
	FlashMax=3
	DropWeaponHint1="Press %KEY_ThrowWeapon% to drop your weapon."
	StandStillHint="Stand still to be cuffed."
	TooMuchAmmoHint="You're already at full ammo."
	TooManyOfTheseHint="You already have one of these."
	GroupFullMessage="You can only carry one weapon in group"
	GroupFullMessage2A="You can only carry"
	GroupFullMessage2B="weapons in group"
	bBumpStartsFight=true
	WeaponsPackageStr="FP_Weapons."
	WeaponSpeedLoad=1.0000000
	WeaponSpeedReload=1.0000000
	WeaponSpeedHolster=1.0000000
	WeaponSpeedShoot1=1.0000000
	WeaponSpeedShoot2=1.0000000
	WeaponFirePitchStart=0.9600000
	WeaponFirePitchRand=0.0800000
	WeaponSpeedIdle=0.5000000
	bCanThrowMP=true
	bAllowAimAssist=true
	VeteranModeDropChance=0.3500000
	bShowReloadHints=true
	ReloadHint1="Press %KEY_Reload% to reload manually."
	MFClass=Class'Postal2Game.xMuzzleFlashEmitter'
	ShellScale=1.0000000
	InvShellTex=Texture'Timb.Misc.invisible_timb'
	FireOffset=(X=0.0000000,Y=-1.0000000,Z=0.0000000)
	SelectSound=Sound'WeaponSounds.weapon_select'
	DisplayFOV=70.0000000
	PlayerViewOffset=(X=2.0000000,Y=0.0000000,Z=-10.0000000)
	AmbientGlow=128
	TransientSoundRadius=100.0000000
}
