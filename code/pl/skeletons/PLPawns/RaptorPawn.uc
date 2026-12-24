// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.RaptorPawn'
class RaptorPawn extends AnimalPawn
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	WalkSteps=/* Array type was not detected. */
	RunSteps=/* Array type was not detected. */
	RoarSounds=/* Array type was not detected. */
	BiteSounds=/* Array type was not detected. */
	PounceSounds=/* Array type was not detected. */
	PainSounds=/* Array type was not detected. */
	JumpSounds=/* Array type was not detected. */
	JumpLanding=/* Array type was not detected. */
	JumpLandingFX=Class'PLFX.RaptorLandingDust'
	bGunCrazy=true
	HealthMax=1000.0000000
	Gang="RaptorGang"
	bCanCrouch=true
	GroundSpeed=1000.0000000
	JumpZ=800.0000000
	WalkingPct=0.1500000
	ControllerClass=Class'PLPawns.RaptorController'
	Mesh=SkeletalMesh'PLCharacters.Raptor'
	AmbientGlow=30
	CollisionRadius=60.0000000
	CollisionHeight=95.0000000
	RotationRate=(Pitch=0,Yaw=95000,Roll=2048)
}
