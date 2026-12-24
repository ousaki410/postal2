// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.MutantChamp'
class MutantChamp extends DogPawn
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	bNoDismemberment=true
	HealthMax=1250.0000000
	bCanBeBaseForPawns=true
	ControllerClass=Class'PLPawns.MutantChampController'
	Mesh=SkeletalMesh'PLAnimals.meshDog_Mutant'
	DrawScale=5.0000000
	PrePivot=(X=0.0000000,Y=0.0000000,Z=265.0000000)
	Skins=/* Array type was not detected. */
	AmbientGlow=30
	TransientSoundVolume=255.0000000
	TransientSoundRadius=600.0000000
	CollisionHeight=60.0000000
	bBlockZeroExtentTraces=false
}
