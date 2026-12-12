Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPGameInfo.UpdateMainMenu'
function UpdateMainMenu()
{
	local string NewMenuURL;

	// End:0x5B
	if(__NFUN_123__(ParseLevelName(Level.GetLocalURL()), MainMenuURL))
	{
		// End:0x38
		if(IsWeekend())
		{
			NewMenuURL = DynamicMainMenuURL[1];			
		}
		else
		{
			NewMenuURL = DynamicMainMenuURL[0];
		}
		default.MainMenuURL = NewMenuURL;
		MainMenuURL = NewMenuURL;
	}
	return;
}
