Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.NeededForThisDay'
function NeededForThisDay()
{
	local @NULL CheckA;

	// End:0xBF
	if(__NFUN_154__(TheGameState.CurrentDay, 6))
	{
		GroupString = __NFUN_235__(string(CheckA.Group));
		// End:0x65
		if(__NFUN_130__(__NFUN_114__(DayBlocker(CheckA), none), __NFUN_153__(__NFUN_126__(GroupString, Days[4].UniqueName), 0)))
		{
			NeededFriday = 1;
		}
		super(P2GameInfoSingle).NeededForThisDay(CheckA, NeededApocalypse, SpecifiedDay);
		Needed = byte(__NFUN_158__(int(NeededFriday), int(NeededApocalypse)));
		// End:0xBC
		if(__NFUN_132__(__NFUN_119__(P2WeaponPickup(CheckA), none), __NFUN_119__(P2AmmoPickup(CheckA), none)))
		{
			Needed = 1;
		}		
	}
	else
	{
		super(P2GameInfoSingle).NeededForThisDay(CheckA, Needed, SpecifiedDay);
	}
	return;
}
