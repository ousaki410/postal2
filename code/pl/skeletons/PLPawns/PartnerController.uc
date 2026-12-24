// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerController'
class PartnerController extends AIController
	hidecategories(Shadow);

state MoveToAttackTarget
{
}

defaultproperties
{
	SupplySearchRadius=1024.0000000
	SupplyPickupRadius=128.0000000
	SupplyInterestSound=Sound'WMaleDialog.wm_hmmmm'
	AttackCone=0.4500000
	AttackRangePistol=2048.0000000
	AttackRangeShotgun=128.0000000
	AttackRangeMachineGun=1024.0000000
	AttackRangeSniperRifle=16384.0000000
	AttackRangePecker=192.0000000
	ThreatFindRadius=3072.0000000
	FollowPlayerRadiuses=(ReachedRadius=256.0000000,CloseRadius=384.0000000,FarRadius=512.0000000)
	HoldPositionRadiuses=(ReachedRadius=96.0000000,CloseRadius=128.0000000,FarRadius=512.0000000)
	IdleThinkInterval=0.5000000
	FollowThinkInterval=0.1000000
	HoldThinkInterval=0.1000000
	PickupThinkInterval=0.1000000
	AttackThinkInterval=0.1000000
}
