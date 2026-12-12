Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.SetPause'
function SetPause()
{
	local bool bPause;

	// End:0x3F
	if(bPause)
	{
		SM = P.GetCurrentSceneManager();
		// End:0x3F
		if(__NFUN_130__(__NFUN_119__(SM, none), SM.bForbidPausing))
		{
			return false;
		}
	}
	// End:0xB7
	if(__NFUN_132__(__NFUN_132__(bPauseable, P.__NFUN_303__('Admin')), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))))
	{
		// End:0xA2
		if(bPause)
		{
			Level.Pauser = P.PlayerReplicationInfo;			
		}
		else
		{
			Level.Pauser = none;
		}
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
