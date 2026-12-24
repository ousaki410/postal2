// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLKumquat'
class PLKumquat extends Bystander
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	HeadSkin=Texture'PLCharacterSkins.Fanatic_Head.PL_Kumquat_Head'
	HeadMesh=SkeletalMesh'heads.FemSHCropped'
	bRandomizeHeadScale=false
	Boltons=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.kumquort.PL_Burka',Skin=Texture'PLCharacterSkins.Fanatic.TD_burka_cloth',bAttachToHead=true)
	bIsHindu=true
	bCellUser=false
	RandomizedBoltons=/* Array type was not detected. */
	TalkWhileFighting=0.0000000
	Gang="Fanatics"
	bIsFemale=true
	ControllerClass=Class'AIPack.KumquatController'
	ActorID="PLKumquat"
	Mesh=SkeletalMesh'Characters.Fem_LS_Skirt'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
}
