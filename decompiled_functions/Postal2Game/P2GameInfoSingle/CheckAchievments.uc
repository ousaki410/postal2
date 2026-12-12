Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CheckAchievments'
function CheckAchievments()
{
	local bool bDoFOver;

	// End:0x34
	if(GetPlayer().GetEntryLevel().GetAchievementManager().GetAchievement('FridayComplete'))
	{
		bDoFOver = true;
	}
	// End:0x68
	if(GetPlayer().GetEntryLevel().GetAchievementManager().GetAchievement('SundayComplete'))
	{
		bDoGOver = true;
	}
	// End:0x89
	if(__NFUN_132__(bDoFOver, bDoGOver))
	{
		PrepIniStartVals();
		__NFUN_165__(TimesBeatenGame);
	}
	// End:0x126
	if(bDoFOver)
	{
		FOver = __NFUN_147__(5323, GameRefVal);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle Fover"), string(FOver)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle TimesBeatenGame"), string(TimesBeatenGame)));
	}
	// End:0x1C3
	if(bDoGOver)
	{
		GOver = __NFUN_147__(4817, GameRefVal);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle Gover"), string(GOver)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle TimesBeatenGame"), string(TimesBeatenGame)));
	}
	// End:0x23D
	if(GetPlayer().GetEntryLevel().GetAchievementManager().GetAchievement('GameComplete'))
	{
		InfoSeqTime = GetSeqTime();
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle InfoSeqTime"), string(InfoSeqTime)));
	}
	return;
}
