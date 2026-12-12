Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerList.DecodeServerProperties'
function DecodeServerProperties()
{
	local string Data;

	i = __NFUN_126__(Data, "\\worldlog\\");
	// End:0x4B
	if(__NFUN_130__(__NFUN_153__(i, 0), __NFUN_124__(__NFUN_127__(Data, __NFUN_146__(i, 10), 4), "true")))
	{
		bNGWorldStatsActive = true;
	}
	i = __NFUN_126__(Data, "\\wantworldlog\\");
	// End:0x9A
	if(__NFUN_130__(__NFUN_153__(i, 0), __NFUN_124__(__NFUN_127__(Data, __NFUN_146__(i, 14), 4), "true")))
	{
		bNGWorldStats = true;
	}
	i = __NFUN_126__(Data, "\\password\\");
	// End:0xEB
	if(__NFUN_130__(__NFUN_153__(i, 0), __NFUN_124__(__NFUN_127__(Data, __NFUN_146__(i, 10), 4), "true")))
	{
		PasswordRequired = RequiredText;		
	}
	else
	{
		// End:0x102
		if(__NFUN_150__(i, 0))
		{
			PasswordRequired = "?";			
		}
		else
		{
			PasswordRequired = "";
		}
	}
	return super.DecodeServerProperties(Data);
	return;
}
