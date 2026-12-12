class P2AmmoPickup extends Ammo
	abstract
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

state Sleeping
{
}

defaultproperties
{
	bRecordAfterPickup=true
	bAllowMovement=true
	BounceSound=Sound'MiscSounds.PickupSounds.PickupBounce'
	PickupSound=Sound'WeaponSounds.weapon_picked_up'
	DrawType=8
	AmbientGlow=255
	CollisionRadius=30.0000000
	CollisionHeight=20.0000000
	RotationRate=(Pitch=0,Yaw=0,Roll=0)
	MessageClass=Class'FPSGame.PickupMessagePlus'
}
