// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.CowRocket'
class CowRocket extends CatRocket
	hidecategories(Shadow);

state Flying
{
}

defaultproperties
{
	CatStartFlying=Sound'AWSoundFX.Cow.cowconfusedmoo'
	CatFlying=Sound'AWSoundFX.Cow.cowconfusedmoo'
	BouncingSound=Sound'AWSoundFX.Cow.CowHeadExplode'
	Mesh=SkeletalMesh'PLAnimals.meshCow_PL'
	Skins=/* Array type was not detected. */
	TransientSoundRadius=500.0000000
	Mass=200.0000000
}
