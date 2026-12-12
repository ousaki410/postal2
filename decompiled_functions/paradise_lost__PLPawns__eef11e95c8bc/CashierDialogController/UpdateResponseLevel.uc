Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.CashierDialogController.UpdateResponseLevel'
function UpdateResponseLevel()
{
	local @NULL Response;

	// End:0x6B
	if(bCompletedScript)
	{
		// End:0x3F
		if(Response.bIncrOnComplete)
		{
			Response.ResponseLevel = __NFUN_249__(__NFUN_146__(Response.ResponseLevel, 1), __NFUN_147__(Response.DialogScripts.Length, 1));
		}
		// End:0x68
		if(Response.bDecrOnComplete)
		{
			Response.ResponseLevel = __NFUN_250__(__NFUN_147__(Response.ResponseLevel, 1), 0);
		}		
	}
	else
	{
		// End:0xA1
		if(Response.bIncrOnLeave)
		{
			Response.ResponseLevel = __NFUN_249__(__NFUN_146__(Response.ResponseLevel, 1), __NFUN_147__(Response.DialogScripts.Length, 1));
		}
		// End:0xCA
		if(Response.bDecrOnLeave)
		{
			Response.ResponseLevel = __NFUN_250__(__NFUN_147__(Response.ResponseLevel, 1), 0);
		}
	}
	return;
}
