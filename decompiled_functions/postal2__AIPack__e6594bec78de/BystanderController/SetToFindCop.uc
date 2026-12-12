Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.SetToFindCop'
function SetToFindCop()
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
	// End:0xCF
	if(__NFUN_119__(keepp, none))
	{
		UseSafeRangeMin = __NFUN_174__(__NFUN_225__(__NFUN_216__(MyPawn.Location, keepp.Location)), MyPawn.CollisionRadius);
		PlayerSightReaction = keepp.SightReaction;
		InterestPawn = keepp.MyPawn;
		DangerPos = keepp.Location;
		SetAttacker(keepp.MyPawn);
		SetNextState('LookForCop');
	}
	return;
}
