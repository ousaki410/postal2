Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchPlayer.PlayerStillInteresting'
function PlayerStillInteresting()
{
	local bool ReturnValue;

	// End:0x82
	if(__NFUN_130__(__NFUN_119__(P2Player(InterestPawn.Controller), none), __NFUN_132__(__NFUN_154__(int(P2Player(InterestPawn.Controller).SightReaction), int(MyPawn.14)), __NFUN_154__(int(P2Player(InterestPawn.Controller).SightReaction), int(MyPawn.15)))))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
