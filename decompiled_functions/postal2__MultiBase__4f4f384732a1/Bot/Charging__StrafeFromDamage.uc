Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Charging.StrafeFromDamage'
function StrafeFromDamage()
{
	local float Damage;

	// End:0x2E
	if(__NFUN_176__(__NFUN_171__(__NFUN_195__(), Damage), __NFUN_171__(__NFUN_171__(0.1500000, CombatStyle), float(Pawn.Health))))
	{
		return false;
	}
	// End:0x3B
	if(__NFUN_129__(bFindDest))
	{
		return true;
	}
	SideDir = __NFUN_226__(__NFUN_220__(__NFUN_226__(__NFUN_216__(Enemy.Location, Pawn.Location)), vect(0.0000000, 0.0000000, 1.0000000)));
	// End:0x9D
	if(__NFUN_177__(__NFUN_219__(Pawn.Velocity, SideDir), float(0)))
	{
		__NFUN_221__(SideDir, float(-1));
	}
	return TryStrafe(SideDir);
	return;
}
