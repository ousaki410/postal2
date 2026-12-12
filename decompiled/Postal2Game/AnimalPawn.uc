class AnimalPawn extends FPSPawn
	config(User)
	hidecategories(Shadow);

state Dying
{
}

defaultproperties
{
	BurnSkin=Texture'ChameleonSkins.Special.BurnVictim'
	TakeDamageModifier=1.0000000
	ExplodeSound=Sound'WeaponSounds.flesh_explode'
	HealthMax=50.0000000
	bCanCrouch=false
	bCanPickupInventory=false
	ControllerClass=Class'Postal2Game.AnimalController'
	bReplicateMovementAnim=false
}
