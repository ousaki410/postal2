// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLZombieVince.PlayLaughingAnim

simulated function PlayLaughingAnim()
{
	ChangePhysicsAnimUpdate(false);
	__NFUN_259__(GetAnimLaugh(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.PLZombieVince.PlayYourFiredAnim

simulated function PlayYourFiredAnim()
{
	ChangePhysicsAnimUpdate(false);
	__NFUN_259__('s_fired', 1.0000000, 0.1500000);
	return;
}
