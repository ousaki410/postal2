Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.StatsScreen.Show'
function Show()
{
	local string URLin;

	URL = URLin;
	gamest = GetGameSingle().TheGameState;
	PlayerRank = gamest.GetPlayerRanking();
	// End:0x60
	if(GetGameSingle().InClassicMode())
	{
		classicmode = GetGameSingle().ClassicSaveText;		
	}
	else
	{
		classicmode = "";
	}
	// End:0xA0
	if(__NFUN_151__(gamest.startday, 0))
	{
		DayName = GetGameSingle().DayNames[gamest.startday];
	}
	AfterFadeInScreen = 'RevealScreen1';
	StatNum = 0;
	Start();
	return;
}
