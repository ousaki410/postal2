// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.LawmenBase'
class LawmenBase extends Police
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	StumpClass=Class'PLPawns.StumpLawmen'
	LimbClass=Class'PLPawns.LimbLawmen'
	Boltons[0]=(Bone="cop_badge",StaticMesh=StaticMesh'PLCharacterMeshes.IAmTheLaw.Cowboy_Badge')
	Boltons[1]=(Bone="MALE01 spine",StaticMesh=StaticMesh'Boltons_Package.Cops.Gunbelt_M_Avg',bInActive=true)
	StumpAdjust=(X=5.0000000,Y=0.0000000,Z=0.0000000)
	Gang="Lawmen"
	ActorID="Lawman"
	AmbientGlow=30
}
