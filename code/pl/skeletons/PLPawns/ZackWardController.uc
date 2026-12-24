// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.ZackWardController'
class ZackWardController extends P2EAIController
	hidecategories(Shadow);

state ThrowGrenade
{
}

defaultproperties
{
	MoveThinkInterval=0.1000000
	PathWaitTime=1.0000000
	AnimBlendTime=0.1000000
	MoveReachedRadius=128.0000000
	JumpDownHealthPct=0.9000000
	bFireRightWeapon=true
	FireInterval=0.0800000
	FiringRange=1024.0000000
	FireAccuracy=10.0000000
	RunForCoverAmmoPct=0.5000000
	BurstCount=(Min=40.0000000,Max=60.0000000)
	CoverNodeTag="CoverPathNode"
	ReloadTime=3.0000000
	ReloadAnim=(Anim="sb3_reload",AnimTime=4.0300002)
	DroppedAmmoCount=2
	DroppedAmmoClass=Class'Inventory.MachinegunAmmoPickup'
	bCanBeBlinded=true
	ReblindDelay=10.0000000
	BlindStartTime=2.7000000
	BlindTime=2.0000000
	BlindEndTime=1.0300000
	BlindStartAnim=(Anim="pl_blindreaction_in",AnimTime=2.7000000)
	BlindAnim=(Anim="pl_blindreaction_loop",Rate=1.0000000,AnimTime=2.3599999)
	BlindEndAnim=(Anim="pl_blindreaction_out",AnimTime=1.0300000)
	bCanThrowGrenade=true
	GrenadeThrowSpeed=1280.0000000
	MolotovThrowSpeed=1280.0000000
	GrenadeGravity=1500.0000000
	MolotovGravity=1500.0000000
	MolotovHealthPct=0.5000000
	GrenadeThrowTime=2.0000000
	GrenadeThrowCooldownTime=10.0000000
	CoverFlushGridXSize=5
	CoverFlushGridYSize=5
	CoverFlushGridSize=128.0000000
	GrenadeThrowAnim=(Anim="sb2_throw_quick",AnimTime=2.0300000)
	GrenadeClass=Class'PLPawns.ZackWardGrenadeProjectile'
	MolotovClass=Class'Inventory.MolotovProjectile'
	PillarCheckOffsets=/* Array type was not detected. */
	PainSoundInterval=(Min=7.0000000,Max=10.0000000)
	StationaryTauntInterval=(Min=10.0000000,Max=15.0000000)
	CombatTauntInterval=(Min=10.0000000,Max=15.0000000)
	GrenadeThrowTaunts=/* Array type was not detected. */
	PainSounds=/* Array type was not detected. */
	StationaryTaunts=/* Array type was not detected. */
	CombatTaunts=/* Array type was not detected. */
	VictoryTaunts=/* Array type was not detected. */
	DanceAnimBlendTime=0.1000000
	GestureAnims=/* Array type was not detected. */
	DanceAnims=/* Array type was not detected. */
	bPlayPainSound=true
}
