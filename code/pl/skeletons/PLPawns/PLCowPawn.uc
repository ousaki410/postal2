// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLCowPawn'
class PLCowPawn extends AWCowPawn
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	CowMilkMax=5.0000000
	HitWallSound=Sound'LevelSoundsToo.library.woodCrash03'
	ControllerClass=Class'PLPawns.PLCowController'
	Mesh=SkeletalMesh'PLAnimals.meshCow_PL'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
	CollisionRadius=80.0000000
	CollisionHeight=90.0000000
}
