Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerRadarTargetting.EndState'
function EndState()
{
	super.EndState();
	MyPawn.AmbientSound = none;
	SetViewTarget(MyPawn);
	bBehindView = false;
	// End:0x9B
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_114__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(P2GameInfoSingle(Level.Game).TheGameState.bCheatGod)))
	{
		bGodMode = false;
	}
	return;
}
