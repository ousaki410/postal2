Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SendPlayerEx'
function SendPlayerEx()
{
	local @NULL Player;

	// End:0x25
	if(__NFUN_153__(__NFUN_126__(URL, "?load="), 0))
	{
		TravelType = 0;
		TravelItems = 1;
	}
	PreTravelGameState = GameState(P2Pawn(Player.Pawn).FindInventoryType(GameStateClass));
	// End:0xE6
	if(__NFUN_119__(PreTravelGameState, none))
	{
		// End:0xC8
		if(__NFUN_132__(bQuitting, bGameIsOver))
		{
			PreTravelGameState.TimeStart = vect(0.0000000, 0.0000000, 0.0000000);
			PreTravelGameState.PreTravelTime = vect(0.0000000, 0.0000000, 0.0000000);
			PreTravelGameState.TimeStop = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
			PreTravelGameState.PreTravelTime = Level.GetMillisecondsNow();
		}
	}
	// End:0x10A
	if(__NFUN_132__(bQuitting, bGameIsOver))
	{
		TravelType = 0;
		TravelItems = 1;
	}
	super.SendPlayerEx(Player, URL, TravelType, TravelItems);
	return;
}
