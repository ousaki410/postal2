Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DervishAttack'
function DervishAttack()
{
	local @NULL CatAttacker;

	// End:0xBF
	if(__NFUN_119__(CatAttacker, Attacker))
	{
		MyPawn.DropBoltons(MyPawn.Velocity);
		DangerPos = CatAttacker.Location;
		CurrentDist = 0.0000000;
		GenSafeRangeMin();
		InterestPawn = FPSPawn(CatAttacker);
		SetAttacker(CatAttacker);
		// End:0xBF
		if(__NFUN_130__(__NFUN_129__(MyPawn.bWantsToDeathCrawl), __NFUN_129__(MyPawn.bIsDeathCrawling)))
		{
			// End:0xB8
			if(__NFUN_129__(MyPawn.bMissingLegParts))
			{
				GotoStateSave('FleeFromAttacker');				
			}
			else
			{
				DoDeathCrawlAway(true);
			}
		}
	}
	return;
}
