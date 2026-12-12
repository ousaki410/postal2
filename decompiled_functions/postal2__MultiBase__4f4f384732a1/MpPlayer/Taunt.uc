Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.Taunt'
exec function Taunt()
{
	local name Sequence;

	// End:0x2C
	if(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_151__(Pawn.Health, 0)))
	{
		ServerTaunt(Sequence);
	}
	return;
}
