Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.SetTeamSay'
exec function SetTeamSay()
{
	local int Index;

	Index = __NFUN_147__(Index, 1);
	// End:0x66
	if(__NFUN_130__(__NFUN_153__(Index, 0), __NFUN_150__(Index, 8)))
	{
		TSExtra[Index] = Msg;
		__NFUN_536__();
		ClientMessage(__NFUN_112__(__NFUN_112__(__NFUN_112__(TeamSayDoneStart, string(__NFUN_146__(Index, 1))), TeamSayDoneEnd), TSExtra[Index]));
	}
	return;
}
