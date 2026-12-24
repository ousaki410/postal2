// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.BeanBagGunProjectile'
class BeanBagGunProjectile extends LauncherProjectile
	hidecategories(Shadow);

state Moving
{
}

defaultproperties
{
	BounceMax=2
	ScissorsWallStick=Sound'PL_BeanBagSounds.BeanBag_HitWall'
	ScissorsBodyStick=Sound'PL_BeanBagSounds.BeanBag_HitBody'
	bRecordBounce=true
	HitEffect=Class'FX.PistolPuff'
	VelDampen=0.0000000
	StartSpinMag=100.0000000
	speed=5000.0000000
	MaxSpeed=20000.0000000
	Damage=50.0000000
	MomentumTransfer=50000.0000000
	MyDamageType=Class'PLInventory.BeanBagGunDamage'
	Acceleration=(X=0.0000000,Y=0.0000000,Z=-100.0000000)
	StaticMesh=StaticMesh'MrD_PL_Mesh.Weapons.BeanBag_Projectile'
	DrawScale=4.5000000
	AmbientGlow=128
	SoundVolume=255
	TransientSoundRadius=256.0000000
	CollisionRadius=16.0000000
	CollisionHeight=16.0000000
	bBounce=true
}
