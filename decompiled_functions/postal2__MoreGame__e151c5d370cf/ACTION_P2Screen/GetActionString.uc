Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_P2Screen.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(screen)
	{
		// End:0x61
		case 0:
			return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(ActionString, "MapScreen, bMapRevealErrands="), string(bMapRevealErrands)), ", bMapRevealHaters="), string(bMapRevealHaters));
			// End:0xBB
			break;
		// End:0x7D
		case 1:
			return __NFUN_168__(ActionString, "VoteScreen");
			// End:0xBB
			break;
		// End:0x99
		case 2:
			return __NFUN_168__(ActionString, "NewsScreen");
			// End:0xBB
			break;
		// End:0xB5
		case 3:
			return __NFUN_168__(ActionString, "PickScreen");
			// End:0xBB
			break;
		// End:0xFFFF
		default:
			// End:0xBB
			break;
			break;
	}
	return __NFUN_168__(ActionString, "unknown");
	return;
}
