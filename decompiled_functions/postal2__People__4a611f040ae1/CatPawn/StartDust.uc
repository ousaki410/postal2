Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.StartDust'
function StartDust()
{
	StopDust();
	// End:0x2D
	if(__NFUN_119__(DustClass, none))
	{
		MyDust = __NFUN_278__(DustClass, self);
		MyDust.__NFUN_298__(self);
	}
	return;
}
