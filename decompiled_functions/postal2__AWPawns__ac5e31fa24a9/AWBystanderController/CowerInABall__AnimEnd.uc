Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.CowerInABall.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x83
	if(__NFUN_154__(Channel, 0))
	{
		CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
		// End:0x5B
		if(__NFUN_176__(CurrentDist, float(180)))
		{
			__NFUN_113__(__NFUN_284__());			
		}
		else
		{
			// End:0x7C
			if(AWPerson(MyPawn).bMissingLimbs)
			{
				__NFUN_113__('DeathCrawlFromAttacker');				
			}
			else
			{
				__NFUN_113__(MyOldState);
			}
		}
	}
	return;
}
