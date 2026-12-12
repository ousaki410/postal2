Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.ShouldUseDashAttack'
function ShouldUseDashAttack()
{
	local float OpponentDist;

	return __NFUN_130__(__NFUN_132__(__NFUN_130__(__NFUN_130__(bUseSuperAttacks, __NFUN_177__(OpponentDist, DashAttacks[1].userange)), __NFUN_176__(OpponentDist, DashAttacks[1].Range)), __NFUN_130__(__NFUN_177__(OpponentDist, DashAttacks[0].userange), __NFUN_176__(OpponentDist, DashAttacks[0].Range))), __NFUN_521__(PostalDude.Location));
	return;
}
