Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_Errand.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(ErrandAction)
	{
		// End:0x30
		case 0:
			return __NFUN_112__(__NFUN_168__(ActionString, "activate errand "), UniqueName);
			// End:0x5A
			break;
		// End:0x54
		case 1:
			return __NFUN_112__(__NFUN_168__(ActionString, "goal met "), string(UniqueTag));
			// End:0x5A
			break;
		// End:0xFFFF
		default:
			// End:0x5A
			break;
			break;
	}
	return __NFUN_168__(ActionString, "unknown");
	return;
}
