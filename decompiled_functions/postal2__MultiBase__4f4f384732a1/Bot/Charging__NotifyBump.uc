Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Charging.NotifyBump'
event NotifyBump()
{
	local @NULL Other;

	// End:0x74
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(Other, Enemy), __NFUN_119__(Pawn.Weapon, none)), __NFUN_129__(Pawn.Weapon.bMeleeWeapon)), __NFUN_177__(__NFUN_195__(), __NFUN_174__(0.4000000, __NFUN_171__(0.1000000, Skill)))))
	{
		Target = Enemy;
		__NFUN_113__('RangedAttack');
		return false;
	}
	return global.NotifyBump(Other);
	return;
}
