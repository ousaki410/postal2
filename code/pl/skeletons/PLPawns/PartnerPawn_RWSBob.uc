// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerPawn_RWSBob'
class PartnerPawn_RWSBob extends PartnerPawn
	config(Footsteps)
	hidecategories(Shadow);

defaultproperties
{
	bMPAnims=true
	ExtraAnims=/* Array type was not detected. */
	HeadSkin=Texture'PLCharacterSkins.RWS_CREW.MWA__010__BOB'
	HeadMesh=SkeletalMesh'PLHeads.bob_head'
	bRandomizeHeadScale=false
	bIsTrained=true
	Boltons[0]=(Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Hats.BaseballCap_M',Skin=Texture'Boltons_Tex.baseballcap_rws3',bAttachToHead=true)
	Boltons[1]=(Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Shades.Aviators_M',bAttachToHead=true)
	RandomizedBoltons=/* Array type was not detected. */
	bPersistent=true
	bKeepForMovie=true
	ActorID="PLRWSBob"
	Mesh=SkeletalMesh'Characters.Avg_M_SS_Pants_D'
	Skins=/* Array type was not detected. */
}
