Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetToBeScaredOfPlayer'
function SetToBeScaredOfPlayer()
{
	local @NULL PlayerP;

	// End:0x1A
	if(__NFUN_114__(PlayerP, none))
	{
		keepp = GetRandomPlayer();		
	}
	else
	{
		keepp = P2Player(PlayerP.Controller);
	}
	// End:0xCD
	if(__NFUN_119__(keepp, none))
	{
		SetAttacker(keepp.MyPawn);
		InterestPawn = Attacker;
		DangerPos = Attacker.Location;
		MyPawn.DropBoltons(MyPawn.Velocity);
		UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
		SetNextState('FleeFromAttacker');
	}
	return;
}
