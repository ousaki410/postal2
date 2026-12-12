Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.LogDebug'
function LogDebug()
{
	local string Text;

	// End:0x1F
	if(bLogDebug)
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(Name), ": "), Text));
	}
	return;
}
