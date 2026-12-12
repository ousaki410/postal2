Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.FindPostalDude'
function FindPostalDude()
{
	// End:0x24
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', PostalDude)
	{
		// End:0x23
		if(__NFUN_119__(AWDude(PostalDude), none))
		{
			// End:0x24
			break;
		}		
	}	
	// End:0x3A
	if(__NFUN_119__(PostalDude, none))
	{
		__NFUN_113__('MoveTowardEntranceNode');		
	}
	else
	{
		LogDebug("ERROR: Couldn't find the Postal Dude");
	}
	// End:0xCB
	if(__NFUN_130__(__NFUN_129__(bIsClone), __NFUN_123__(FightSongName, "")))
	{
		FightSongHandle = FPSGameInfo(Level.Game).PlayMusicExt(FightSongName, FightSongFadeInTime);
		LogDebug("Play that kickass song!");
	}
	return;
}
