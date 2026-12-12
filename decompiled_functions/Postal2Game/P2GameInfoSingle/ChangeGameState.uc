Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ChangeGameState'
function ChangeGameState()
{
	local Class NewGameStateClass;

	// End:0xC4
	if(__NFUN_119__(NewGameStateClass, none))
	{
		// End:0x72
		if(__NFUN_119__(TheGameState, none))
		{
			__NFUN_231__(__NFUN_112__(string(self), " ChangeGameState(): Deleting current GameState"));
			GetPlayer().MyPawn.DeleteInventory(TheGameState);
			TheGameState = none;
		}
		TheGameState = __NFUN_278__(NewGameStateClass);
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_112__(string(self), " ChangeGameState(): The new GameState is:"), string(TheGameState)), string(NewGameStateClass)));
	}
	return;
}
