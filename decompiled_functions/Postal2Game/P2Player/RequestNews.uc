Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.RequestNews'
function RequestNews()
{
	// End:0x5A
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x57
		if(__NFUN_130__(__NFUN_129__(MyNewsScreen.IsRunning()), __NFUN_129__(P2GameInfoSingle(Level.Game).IsWeekend())))
		{
			DisplayNews();
		}		
	}
	else
	{
		__NFUN_232__("DisplayLoad() should not be called in multiplayer game.");
	}
	return;
}
