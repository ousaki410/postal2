Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.BuyParadiseLost'
function BuyParadiseLost()
{
	local bool ReturnValue;

	N = FileSize("..\\Paradise Lost\\System\\PLGame.u");
	// End:0x45
	if(__NFUN_151__(N, -1))
	{
		DLCInstalled = true;
	}
	return __NFUN_130__(__NFUN_130__(__NFUN_129__(GetLevel().SteamOwnsDLC(360960)), GetLevel().IsSteamBuild()), __NFUN_129__(DLCInstalled));
	return;
}
