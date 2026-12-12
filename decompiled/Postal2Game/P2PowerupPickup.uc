class P2PowerupPickup extends Pickup
	abstract
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

state Sleeping
{
}

defaultproperties
{
	AmountToAdd=1.0000000
	bRecordAfterPickup=true
	bAllowMovement=true
	bBreaksWindows=true
	AnimalClassString="People.DogPawn"
	BounceSound=Sound'MiscSounds.PickupSounds.PickupBounce'
	RespawnTime=30.0000000
	PickupSound=Sound'WeaponSounds.weapon_picked_up'
	AmbientGlow=255
	CollisionRadius=25.0000000
	CollisionHeight=10.0000000
	RotationRate=(Pitch=0,Yaw=0,Roll=0)
	MessageClass=Class'FPSGame.PickupMessagePlus'
}
