Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.GrabOption'
function GrabOption()
{
	local string Options;

	// End:0x8A
	if(__NFUN_122__(__NFUN_128__(Options, 1), "?"))
	{
		Result = __NFUN_127__(Options, 1);
		// End:0x45
		if(__NFUN_153__(__NFUN_126__(Result, "?"), 0))
		{
			Result = __NFUN_128__(Result, __NFUN_126__(Result, "?"));
		}
		Options = __NFUN_127__(Options, 1);
		// End:0x7D
		if(__NFUN_153__(__NFUN_126__(Options, "?"), 0))
		{
			Options = __NFUN_127__(Options, __NFUN_126__(Options, "?"));			
		}
		else
		{
			Options = "";
		}
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
