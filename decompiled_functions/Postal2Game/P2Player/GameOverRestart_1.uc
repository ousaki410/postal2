Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Dead.GameOverRestart'
exec function GameOverRestart()
{
	local float f;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0xC0
	if(__NFUN_130__(__NFUN_129__(bFrozen), __NFUN_119__(Level.Game, none)))
	{
		// End:0x77
		if(P2GameInfoSingle(Level.Game).bIsDemo)
		{
			P2GameInfoSingle(Level.Game).QuitGame();			
		}
		else
		{
			__NFUN_231__("GameOverRestart is happening while Dead.");
			P2GameInfoSingle(Level.Game).LoadMostRecentGame();
		}
	}
	return;
}
