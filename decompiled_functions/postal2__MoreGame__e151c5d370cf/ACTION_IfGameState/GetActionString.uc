Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_IfGameState.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(test)
	{
		// End:0x41
		case 0:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if bFirstLevelOfGame is "), string(Is));
			// End:0x278
			break;
		// End:0x7A
		case 1:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if bFirstLevelOfDay is "), string(Is));
			// End:0x278
			break;
		// End:0xAE
		case 2:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if bDudeIsGood is "), string(Is));
			// End:0x278
			break;
		// End:0xE0
		case 3:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if CurrentDay is "), string(Number));
			// End:0x278
			break;
		// End:0x110
		case 5:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if CurrentDay is "), Name);
			// End:0x278
			break;
		// End:0x155
		case 4:
			return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(ActionString, "check if errand "), Name), " completed is "), string(Is));
			// End:0x278
			break;
		// End:0x19A
		case 6:
			return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(ActionString, "check if errand "), Name), " activated is "), string(Is));
			// End:0x278
			break;
		// End:0x1D6
		case 7:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if cops wanting player is "), string(Is));
			// End:0x278
			break;
		// End:0x20A
		case 8:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if bApocalypse is "), string(Is));
			// End:0x278
			break;
		// End:0x23C
		case 9:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if jesus run is "), string(Is));
			// End:0x278
			break;
		// End:0x272
		case 10:
			return __NFUN_112__(__NFUN_168__(ActionString, "check if Ludicrous run is "), string(Is));
			// End:0x278
			break;
		// End:0xFFFF
		default:
			// End:0x278
			break;
			break;
	}
	return __NFUN_168__(ActionString, "unknown");
	return;
}
