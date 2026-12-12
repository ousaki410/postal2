Couldn't acquire array type for property tag 'Emitters' in Class'Postal2Game.xMuzzleFlashEmitter'.
PropertyTag value size error for 'Postal2Game.xMuzzleFlashEmitter.Emitters: Expected: 4, Actual: 1
class xMuzzleFlashEmitter extends P2Emitter
	hidecategories(Shadow);

state DynamicLight
{
}

defaultproperties
{
	MaxTickCount=4
	FlashAmbientGlow=180
	FlashLightType=1
	Emitters=/* Array type was not detected. */
	bDynamicLight=true
	bReplicateMovement=true
	RemoteRole=0
	LifeSpan=1.0000000
	LightHue=10
	LightSaturation=180
	LightRadius=30.0000000
	LightPeriod=108
}
