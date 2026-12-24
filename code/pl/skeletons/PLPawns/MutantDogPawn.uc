// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.MutantDogPawn'
class MutantDogPawn extends DogPawn
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	Barks[0]=Sound'PLAnimalSounds.dogg.mutdog_bark1'
	Barks[1]=Sound'PLAnimalSounds.dogg.mutdog_bark2'
	Barks[2]=Sound'PLAnimalSounds.dogg.mutdog_bark3'
	MeanBark=Sound'PLAnimalSounds.dogg.mutdog_meanbark2'
	BitingSounds[0]=Sound'PLAnimalSounds.dogg.mutdog_biting2'
	BitingSounds[1]=Sound'PLAnimalSounds.dogg.mutdog_biting3'
	GrowlSounds[0]=Sound'PLAnimalSounds.dogg.mutdog_growl2'
	GrowlSounds[1]=Sound'PLAnimalSounds.dogg.mutdog_growl3'
	PantSound=Sound'PLAnimalSounds.dogg.mutdog_pant'
	WhimperSound=Sound'PLAnimalSounds.dogg.mutdog_whimper2'
	HurtSounds[0]=Sound'PLAnimalSounds.dogg.mutdog_hit1'
	HurtSounds[1]=Sound'PLAnimalSounds.dogg.mutdog_hit2'
	sniff=Sound'PLAnimalSounds.dogg.mutdog_sniffing'
	CatchProjFreq=0.6000000
	bNoDismemberment=true
	HealthMax=100.0000000
	GroundSpeed=600.0000000
	ControllerClass=Class'PLPawns.MutantDogController'
	Mesh=SkeletalMesh'PLAnimals.meshDog_Mutant'
	DrawScale=1.0000000
	Skins=/* Array type was not detected. */
	AmbientGlow=30
	CollisionHeight=60.0000000
}
