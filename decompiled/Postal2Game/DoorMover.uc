Couldn't acquire array type for property tag 'DamagedBy' in Class'Postal2Game.DoorMover'.
PropertyTag value size error for 'Postal2Game.DoorMover.DamagedBy: Expected: 13, Actual: 1
class DoorMover extends SplitMover
	hidecategories(Shadow);

state BumpPlayerStandOpenTimedPawn
{
}

defaultproperties
{
	CantOpenSound=Sound'MiscSounds.Props.doorKnob_jiggle01'
	bMakeBuffer=true
	Health=100.0000000
	ExplodeSound=Sound'LevelSoundsToo.library.woodCrash02'
	ExplodeEffect=Class'BaseFX.WoodChunksDoor'
	DestroyedMarkerMade=Class'Postal2Game.GunfireMarker'
	DamagedBy=/* Array type was not detected. */
	ParticleColor=(R=48,G=32,B=8,A=0)
	SecondPathKeyNum=2
	BumpType=1
	NumKeys=4
	DamageThreshold=30.0000000
	OpeningSound=Sound'MiscSounds.Doors.DoorOpen'
	ClosingSound=Sound'MiscSounds.Doors.DoorClose'
	bAutoDoor=true
	InitialState="BumpPlayerStandOpenTimedPawn"
	CollisionRadius=56.0000000
	CollisionHeight=104.0000000
}
