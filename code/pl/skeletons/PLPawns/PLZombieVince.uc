// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLZombieVince'
class PLZombieVince extends PLZombie
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	HeadSkin=Texture'PLCharacterSkins.Zombie_Head.ZombieVince'
	HeadMesh=SkeletalMesh'heads.AvgMale'
	bRandomizeHeadScale=false
	bStartupRandomization=false
	DialogClass=Class'PLPawns.DialogZombieVince'
	bPersistent=true
	bCanTeleportWithPlayer=false
	bKeepForMovie=true
	ActorID="PLZombieVince"
	Mesh=SkeletalMesh'Characters.Avg_M_SS_Pants_D'
	Skins=/* Array type was not detected. */
}
