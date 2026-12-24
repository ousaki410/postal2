// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLUncleDaveHelper'
class PLUncleDaveHelper extends PartnerPawn
	config(Footsteps)
	hidecategories(Shadow);

defaultproperties
{
	bMPAnims=true
	ExtraAnims=/* Array type was not detected. */
	HeadSkin=Texture'ChamelHeadSkins.Special.UncleDave'
	HeadMesh=SkeletalMesh'heads.AvgMale'
	bRandomizeHeadScale=false
	bIsTrained=true
	Boltons=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.UncleDave.HugeAfro_Vtex',Skin=Texture'PLCharacterSkins.UncleDave.Davefro',bAttachToHead=true)
	BlockMeleeFreq=0.7500000
	RandomizedBoltons=/* Array type was not detected. */
	Cajones=1.0000000
	PainThreshold=0.9500000
	Rebel=1.0000000
	Stomach=0.9500000
	VoicePitch=1.1500000
	TakesShotgunHeadShot=0.2000000
	TakesRifleHeadShot=0.3000000
	TakesShovelHeadShot=0.3000000
	TakesOnFireDamage=0.3000000
	TakesAnthraxDamage=0.4000000
	TakesShockerDamage=0.1000000
	TakesPistolHeadShot=0.3000000
	BaseEquipment=/* Array type was not detected. */
	TakesChemDamage=0.3000000
	bPlayerIsFriend=true
	Gang="Fanatics"
	bPersistent=true
	bCanTeleportWithPlayer=false
	bKeepForMovie=true
	ControllerClass=Class'PLPawns.PLUncleDaveController'
	ActorID="PLUncleDave"
	Mesh=SkeletalMesh'Characters.Avg_M_SS_Pants'
	Skins=/* Array type was not detected. */
}
