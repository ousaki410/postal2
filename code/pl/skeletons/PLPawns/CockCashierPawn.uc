// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.CockCashierPawn'
class CockCashierPawn extends CashierDialogPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	HeadSkin=Texture'ChamelHeadSkins.Female.FWF__023__FatFem'
	HeadMesh=SkeletalMesh'heads.FatFem'
	Boltons=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.cockasian.cockhat_fatfem',Skin=Texture'PLCharacterSkins.cockasian.ChicHat',bAttachToHead=true)
	bNoChamelBoltons=true
	bStartupRandomization=false
	DialogClass=Class'BasePeople.DialogFemale'
	Gang="CockAsian"
	bCanEnterHomes=true
	bUsePawnSlider=false
	bIsFemale=true
	Mesh=SkeletalMesh'Characters.Fat_F_SS_Pants'
	Skins=/* Array type was not detected. */
}
