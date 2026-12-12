Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.DervishAttack'
function DervishAttack()
{
	local @NULL CatAttacker;

	// End:0xC4
	if(__NFUN_119__(CatAttacker, Attacker))
	{
		MyPawn.DropBoltons(MyPawn.Velocity);
		DangerPos = CatAttacker.Location;
		CurrentDist = 0.0000000;
		GenSafeRangeMin();
		InterestPawn = FPSPawn(CatAttacker);
		SetAttacker(CatAttacker);
		// End:0xC4
		if(__NFUN_130__(__NFUN_129__(MyPawn.bWantsToDeathCrawl), __NFUN_129__(MyPawn.bIsDeathCrawling)))
		{
			// End:0xBD
			if(__NFUN_129__(AWPerson(MyPawn).bMissingLegParts))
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
