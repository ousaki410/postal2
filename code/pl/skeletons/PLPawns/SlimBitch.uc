// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.SlimBitch'
class SlimBitch extends PLBossPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	WalkSpeed=112.0000000
	RunSpeed=750.0000000
	PeacefulTakedownEvent="SlimBitchAteCake"
	ViolentTakedownEvent="SlimBitchGotShot"
	ExtraAnims=/* Array type was not detected. */
	HeadSkin=Texture'PLCharacterSkins.SlimBitch.SlimBitch_Head'
	HeadMesh=SkeletalMesh'heads.FemSH'
	Boltons[0]=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.beeyetch.FemSH_Veil',bAttachToHead=true)
	Boltons[1]=(Bone="SORD",StaticMesh=StaticMesh'PLCharacterMeshes.beeyetch.SamuraiBlade')
	bCellUser=false
	HealthMax=2000.0000000
	bIsFemale=true
	GroundSpeed=750.0000000
	ControllerClass=Class'PLPawns.SlimBitchController'
	ActorID="SlimBitch"
	Mesh=SkeletalMesh'PLCharacters.SlimBitch'
	Skins=/* Array type was not detected. */
}
