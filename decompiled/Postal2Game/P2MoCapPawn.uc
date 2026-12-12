Couldn't acquire array type for property tag 'BodyHitSounds' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.BodyHitSounds: Expected: 5, Actual: 1
Couldn't acquire array type for property tag 'ChameleonMeshPkgs' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.ChameleonMeshPkgs: Expected: 3, Actual: 1
Couldn't acquire array type for property tag 'ChamelHeadMeshPkgs' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.ChamelHeadMeshPkgs: Expected: 3, Actual: 1
Couldn't acquire array type for property tag 'RandomizedBoltons' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.RandomizedBoltons: Expected: 109, Actual: 1
Couldn't acquire array type for property tag 'FootstepSounds' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.FootstepSounds: Expected: 3406, Actual: 1
Couldn't acquire array type for property tag 'SurfaceTypeTensions' in Class'Postal2Game.P2MoCapPawn'.
PropertyTag value size error for 'Postal2Game.P2MoCapPawn.SurfaceTypeTensions: Expected: 111, Actual: 1
class P2MoCapPawn extends P2Pawn
	abstract
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	HeadScale=(X=1.0000000,Y=1.0000000,Z=1.0000000)
	bRandomizeHeadScale=true
	NormalStepSound=Sound'MiscSounds.People.footstep'
	FirstPersonMeshPrefix="FP_Dude_"
	CombatRotationRate=(Pitch=0,Yaw=48000,Roll=0)
	ProtestingPct=0.5000000
	MarchingPct=1.0000000
	SingleGunWalkPct=0.4000000
	DoubleGunWalkPct=0.3500000
	GhettoFemWalkPct=0.3000000
	GhettoWalkPct=0.3000000
	FemWalkPct=0.3000000
	DeathVelMag=150.0000000
	BodyHitSounds=/* Array type was not detected. */
	TimeBetweenPainSounds=0.5000000
	CoreMeshAnim=MeshAnimation'Characters.animAvg'
	ChameleonMeshPkgs=/* Array type was not detected. */
	ChamelHeadMeshPkgs=/* Array type was not detected. */
	BlockMeleeFreq=0.0500000
	RandomizedBoltons=/* Array type was not detected. */
	HoldingVase=-1
	HoldingCigarette=-1
	FootstepSounds=/* Array type was not detected. */
	bDoFootsteps=true
	IdleCellPct=0.0010000
	IdleFartPct=0.0009000
	IdleSneezePct=0.0010000
	SurfaceTypeTensions=/* Array type was not detected. */
	GroundSpeedMult=1.0000000
	DeathCrawlingPct=0.0200000
	DeathCrawlRotationRate=(Pitch=0,Yaw=500,Roll=0)
	DeathCrawlRadius=80.0000000
	DeathCrawlHeight=12.0000000
	bPhysicsAnimUpdate=true
	MovementAnims[0]="s_walk1"
	MovementAnims[1]="s_walkback"
	MovementAnims[2]="s_strafel"
	MovementAnims[3]="s_strafer"
	TurnLeftAnim="s_turn1"
	TurnRightAnim="s_turn1"
	RootBone="MALE01"
	HeadBone="MALE01 head"
	SpineBone1="MALE01 spine1"
	SpineBone2="MALE01 spine2"
	bDoTorsoTwist=true
	RotationRate=(Pitch=0,Yaw=35000,Roll=0)
}
