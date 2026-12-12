Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PrepDeathCrawl.EndFalling'
function EndFalling()
{
	local @NULL Dir;

	MyPawn.ShouldDeathCrawl(true);
	// End:0xCC
	if(MyPawn.bIsDeathCrawling)
	{
		// End:0xBE
		if(__NFUN_119__(MyPawn.MyBodyChem, none))
		{
			Dir = Vector(MyPawn.Rotation);
			checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(8192), Dir));
			SetEndPoint(checkpoint, 70.0000000);
			Focus = none;
			FocalPoint = checkpoint;
			// End:0xA5
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('CowerInABall');
			GotoStateSave('DeathCrawlChem');			
		}
		else
		{
			GotoStateSave('DeathCrawlFromAttacker');
		}		
	}
	else
	{
		__NFUN_113__('PrepDeathCrawl', 'WaitAfterFall');
	}
	return;
}
