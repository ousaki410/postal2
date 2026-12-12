Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.DisplayNews'
function DisplayNews()
{
	// End:0x7D
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x7A
		if(__NFUN_129__(MyNewsScreen.IsRunning()))
		{
			MyNewsScreen.Show(P2GameInfoSingle(Level.Game).TheGameState.bIsApocalypse);
			CurrentScreen = MyNewsScreen;
			SetMyOldState();
			__NFUN_113__('WaitScreen');
		}		
	}
	else
	{
		__NFUN_232__("DisplayLoad() should not be called in multiplayer game.");
	}
	return;
}
