// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.ZackWard'
class ZackWard extends PLBossPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	GrenadeBoltonBone="MALE01 L Hand"
	GrenadeRelativeLocation=(X=0.0000000,Y=1.0000000,Z=-0.3000000)
	GrenadeRelativeRotation=(Pitch=0,Yaw=0,Roll=32768)
	GrenadeStaticMesh=StaticMesh'TP_Weapons.Grenade3'
	MolotovRelativeLocation=(X=0.0000000,Y=1.0000000,Z=-0.3000000)
	MolotovRelativeRotation=(Pitch=0,Yaw=0,Roll=32768)
	MolotovStaticMesh=StaticMesh'TP_Weapons.Molotov3'
	GrenadePinPullSound=Sound'WeaponSounds.grenade_pullpin'
	GrenadeThrowSound=Sound'WeaponSounds.grenade_fire'
	MolotovLightSound=Sound'WeaponSounds.molotov_lightstart'
	MolotovThrowSound=Sound'WeaponSounds.molotov_fire'
	DudeHeadMesh=SkeletalMesh'MoreHeads.AW_Dude'
	AlphaSkin=Texture'AW_Characters.Special.Alphatex'
	LieberModeWeapon="Inventory.ShovelWeapon"
	ExtraAnims=/* Array type was not detected. */
	HeadSkin=Texture'PLCharacterSkins.ZackWard.Zack_Head'
	HeadMesh=SkeletalMesh'PLHeads.Head_Zack'
	Boltons=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.ZackWard.crockett_avgmale',Skin=Texture'PLCharacterSkins.ZackWard.fur_hat',bAttachToHead=true)
	bCellUser=false
	Psychic=1.0000000
	Champ=1.0000000
	Cajones=1.0000000
	Temper=1.0000000
	Compassion=0.0000000
	Beg=0.0000000
	PainThreshold=1.0000000
	Confidence=1.0000000
	Rebel=1.0000000
	WillDodge=0.8500000
	WillKneel=0.5000000
	WillUseCover=0.0000000
	Stomach=1.0000000
	TalkWhileFighting=1.0000000
	DialogClass=Class'PLPawns.DialogZackWard'
	BaseEquipment=/* Array type was not detected. */
	HealthMax=2000.0000000
	Gang="Farcii"
	ControllerClass=Class'PLPawns.ZackWardController'
	ActorID="ZackWard"
	Mesh=SkeletalMesh'Characters.Avg_M_Jacket_Pants'
	Skins=/* Array type was not detected. */
}
