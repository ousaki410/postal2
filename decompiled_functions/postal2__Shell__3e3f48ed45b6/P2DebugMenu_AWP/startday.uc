Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_AWP.startday'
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
			// End:0xD8
			break;
		// End:0x70
		case 5:
			URL = "MovieIntro.fuk";
			// End:0xD8
			break;
		// End:0x8F
		case 6:
			URL = "VincesHouse.fuk";
			// End:0xD8
			break;
		// End:0xFFFF
		default:
			URL = PSG.Days[dayno].StartDayURL;
			// End:0xD5
			if(__NFUN_122__(URL, ""))
			{
				URL = PSG.StartNextDayURL;
			}
			// End:0xD8
			break;
			break;
	}
	PSG.SetDay(__NFUN_146__(dayno, 1), URL);
	return;
}
