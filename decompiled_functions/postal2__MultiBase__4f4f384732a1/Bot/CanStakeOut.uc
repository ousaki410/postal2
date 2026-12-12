Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.CanStakeOut'
function CanStakeOut()
{
	local bool ReturnValue;

	relstr = RelativeStrength(Enemy);
	// End:0xDA
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(bFrustrated, __NFUN_129__(bEnemyInfoValid)), __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), __NFUN_171__(0.5000000, __NFUN_174__(float(2000), __NFUN_171__(__NFUN_175__(__NFUN_171__(__NFUN_195__(), relstr), CombatStyle), float(2000)))))), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, __NFUN_245__(LastSeenTime, AcquireTime)), __NFUN_174__(2.5000000, __NFUN_245__(-1.0000000, __NFUN_171__(3.0000000, __NFUN_174__(__NFUN_195__(), __NFUN_171__(float(2), __NFUN_175__(relstr, CombatStyle)))))))), __NFUN_129__(ClearShot(LastSeenPos, false))))
	{
		return false;
	}
	return true;
	return;
}
