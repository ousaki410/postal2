Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.MoveToLeapNode.Timer'
function Timer()
{
	local @NULL LeapDir;

	ObeseBitch.AirSpeed = ObeseBitch.default.AirSpeed;
	ObeseBitch.GroundSpeed = ObeseBitch.RunSpeed;
	LeapToNode = GetLeapToPathNode();
	LeapFromNode = GetLeapFromPathNode(LeapToNode.Location);
	LeapDestination = LeapToNode.Location;
	bLeapToDude = false;
	bLeapToLedge = true;
	// End:0x97
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0xB1
		if(__NFUN_129__(IsInArenaVolume(PostalDude)))
		{
			__NFUN_113__('MoveToDude');			
		}
		else
		{
			// End:0xDF
			if(__NFUN_130__(HasReachedLeapFromNode(), CanLeapToPoint(LeapToNode.Location, LeapToLedgeSpeed)))
			{
				__NFUN_113__('LeapPrep');
			}
		}
	}
	return;
}
