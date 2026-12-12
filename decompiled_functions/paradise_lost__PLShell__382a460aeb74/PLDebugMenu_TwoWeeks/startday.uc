Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLDebugMenu_TwoWeeks.startday'
function startday()
{
	local int dayno;

	PSG = P2GameInfoSingle(GetPlayerOwner().Level.Game);
	// End:0x30
	if(__NFUN_114__(PSG, none))
	{
		return;
	}
	switch(dayno)
	{
		// End:0x52
		case 0:
			URL = PSG.StartFirstDayURL;
			// End:0x9B
			break;
		// End:0xFFFF
		default:
			URL = PSG.Days[dayno].StartDayURL;
			// End:0x98
			if(__NFUN_122__(URL, ""))
			{
				URL = PSG.StartNextDayURL;
			}
			// End:0x9B
			break;
			break;
	}
	PSG.SetDay(__NFUN_146__(dayno, 1), URL);
	return;
}
