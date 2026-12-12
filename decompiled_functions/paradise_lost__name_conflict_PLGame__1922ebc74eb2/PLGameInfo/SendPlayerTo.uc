Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.SendPlayerTo'
function SendPlayerTo()
{
	local @NULL Player;

	// End:0x1D
	if(__NFUN_154__(TheGameState.CurrentDay, 6))
	{
		bShowHatersDuringLoad = false;
	}
	super(P2GameInfoSingle).SendPlayerTo(Player, URL, bMaybePawnless);
	return;
}
