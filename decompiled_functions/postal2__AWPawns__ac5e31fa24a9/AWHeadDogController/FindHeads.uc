Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadDogController.FindHeads'
function FindHeads()
{
	local @NULL zhead;

	// End:0x95
	foreach __NFUN_313__(Class'BasePeople.ZombieHead', zhead)
	{
		// End:0x94
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(zhead.MyBody, none), __NFUN_129__(zhead.bDeleteMe)), __NFUN_129__(zhead.IsDissolving())))
		{
			HeadToEat = zhead;
			SetEndGoal(zhead, 70.0000000);
			SetNextState('EatHead');
			// End:0x89
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			GotoStateSave('RunToHead');
		}		
	}	
	return;
}
