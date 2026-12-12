Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.CowerInABallShocked.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x106
	if(__NFUN_154__(Channel, 0))
	{
		CurrentFloat = __NFUN_175__(CurrentFloat, float(1));
		// End:0xAC
		if(AWPerson(MyPawn).bMissingLimbs)
		{
			Dir = Vector(MyPawn.Rotation);
			checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(8192), Dir));
			SetEndPoint(checkpoint, 70.0000000);
			Focus = none;
			FocalPoint = checkpoint;
			__NFUN_113__('DeathCrawlFromAttacker');			
		}
		else
		{
			// End:0xE0
			if(__NFUN_177__(CurrentFloat, float(0)))
			{
				MyPawn.PlayCoweringInBallShockedAnim(__NFUN_174__(__NFUN_171__(__NFUN_195__(), CurrentFloat), 0.5000000), 0.1000000);				
			}
			else
			{
				MyPawn.ShouldCower(false);
				MyPawn.ChangeAnimation();
				__NFUN_113__('RestAfterBigHurt');
			}
		}
	}
	return;
}
