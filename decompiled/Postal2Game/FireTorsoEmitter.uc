Couldn't acquire array type for property tag 'Emitters' in Class'Postal2Game.FireTorsoEmitter'.
PropertyTag value size error for 'Postal2Game.FireTorsoEmitter.Emitters: Expected: 7, Actual: 1
class FireTorsoEmitter extends FireEmitter
	hidecategories(Shadow);

state WaitAfterFade
{
}

defaultproperties
{
	NapalmSpeedRatio=1.4000000
	NapalmTexture=Texture'nathans.Skins.firenapalm'
	Damage=3.0000000
	Health=25.0000000
	FadeTime=2.0000000
	WaitAfterFadeTime=3.0000000
	Emitters=/* Array type was not detected. */
	AutoDestroy=true
	bUpdateSimulatedPosition=true
	Physics=10
	RemoteRole=2
	LifeSpan=30.0000000
	CollisionRadius=150.0000000
	CollisionHeight=150.0000000
}
