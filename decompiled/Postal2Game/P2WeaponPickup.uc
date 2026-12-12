class P2WeaponPickup extends WeaponPickup
	abstract
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

state Sleeping
{
}

defaultproperties
{
	AmmoGiveCount=1
	bRecordAfterPickup=true
	bAllowMovement=true
	DeadNPCAmmoGiveRange=(Min=1.0000000,Max=1.0000000)
	BounceSound=Sound'MiscSounds.PickupSounds.PickupBounce'
	AnimalClassString="People.DogPawn"
	bAllowedToRespawn=true
	MPAmmoGiveCount=1
	ZombieCheckRad=500.0000000
	GroupFullMessage="You can only carry one weapon in group"
	GroupFullMessage2A="You can only carry"
	GroupFullMessage2B="weapons in group"
	MeleeModeMessage="You can't carry any of these in this game mode!"
	PickupSound=Sound'WeaponSounds.weapon_pickup'
	DrawScale=1.5000000
	AmbientGlow=255
	CollisionRadius=50.0000000
	CollisionHeight=10.0000000
	RotationRate=(Pitch=0,Yaw=0,Roll=0)
	MessageClass=Class'FPSGame.PickupMessagePlus'
}
