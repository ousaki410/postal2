Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.AtCapacity'
function AtCapacity()
{
	local bool bSpectator;

	// End:0x1B
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		return false;
	}
	// End:0x5C
	if(bSpectator)
	{
		return __NFUN_130__(__NFUN_153__(NumSpectators, MaxSpectators), __NFUN_132__(__NFUN_155__(int(Level.NetMode), int(NM_ListenServer)), __NFUN_151__(NumPlayers, 0)));		
	}
	else
	{
		return __NFUN_130__(__NFUN_151__(MaxPlayers, 0), __NFUN_153__(NumPlayers, MaxPlayers));
	}
	return;
}
