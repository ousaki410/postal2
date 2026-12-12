Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.MorbidAttention.PlayerDoingSomethingDifferent'
function PlayerDoingSomethingDifferent()
{
	local @NULL LookAtMe;

	// End:0xA8
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(LookAtMe.Controller), none), __NFUN_155__(int(P2Player(LookAtMe.Controller).SightReaction), 0)), __NFUN_155__(int(P2Player(LookAtMe.Controller).SightReaction), int(PlayerSightReaction))))
	{
		// End:0x81
		if(__NFUN_114__(LookAtMe, InterestPawn))
		{
			InterestPawn = none;
		}
		PlayerSightReaction = P2Player(LookAtMe.Controller).SightReaction;
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
