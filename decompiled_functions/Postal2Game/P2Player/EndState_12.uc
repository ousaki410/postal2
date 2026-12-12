Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.WaitVoteScreen.EndState'
function EndState()
{
	super.EndState();
	P2GameInfoSingle(Level.Game).CheckForErrandCompletion(__NFUN_278__(Class'FPSGame.RawActor',, 'VoteScreen'), none, none, self, false);
	return;
}
