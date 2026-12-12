Couldn't acquire array type for property tag 'Emitters' in Class'Postal2Game.ChemTorsoEmitter'.
PropertyTag value size error for 'Postal2Game.ChemTorsoEmitter.Emitters: Expected: 7, Actual: 1
class ChemTorsoEmitter extends P2Emitter
	hidecategories(Shadow);

state WaitAfterFade
{
}

defaultproperties
{
	Damage=30.0000000
	MyDamageType=Class'BaseFX.ChemDamage'
	HurtTime=1.0000000
	Emitters=/* Array type was not detected. */
	AutoDestroy=true
	bReplicateMovement=true
	Physics=10
	CollisionRadius=150.0000000
	CollisionHeight=150.0000000
}
