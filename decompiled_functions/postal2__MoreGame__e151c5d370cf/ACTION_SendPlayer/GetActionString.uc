Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_SendPlayer.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(Where)
	{
		// End:0x25
		case 0:
			return __NFUN_168__(ActionString, "to first day");
			// End:0xD1
			break;
		// End:0x42
		case 1:
			return __NFUN_168__(ActionString, "to next day");
			// End:0xD1
			break;
		// End:0x66
		case 2:
			return __NFUN_168__(ActionString, "home at end of day");
			// End:0xD1
			break;
		// End:0x7F
		case 3:
			return __NFUN_168__(ActionString, "to jail");
			// End:0xD1
			break;
		// End:0x9F
		case 4:
			return __NFUN_112__(__NFUN_168__(ActionString, "to URL="), URL);
			// End:0xD1
			break;
		// End:0xCB
		case 5:
			return __NFUN_168__(ActionString, "EW_MainMenu_Quit is obsolete!");
		// End:0xFFFF
		default:
			// End:0xD1
			break;
			break;
	}
	return __NFUN_168__(ActionString, "unknown");
	return;
}
