// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLRWSBob'
class PLRWSBob extends PLRWSStaff
	config(Footsteps)
	hidecategories(Shadow);

defaultproperties
{
	HeadSkin=Texture'PLCharacterSkins.RWS_CREW.MWA__010__BOB'
	HeadMesh=SkeletalMesh'PLHeads.bob_head'
	Boltons[0]=(Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Hats.BaseballCap_M',Skin=Texture'Boltons_Tex.baseballcap_rws3',bAttachToHead=true)
	Boltons[1]=(Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Shades.Aviators_M',bAttachToHead=true)
	RandomizedBoltons=/* Array type was not detected. */
	ActorID="PLRWSBob"
	Skins=/* Array type was not detected. */
}
