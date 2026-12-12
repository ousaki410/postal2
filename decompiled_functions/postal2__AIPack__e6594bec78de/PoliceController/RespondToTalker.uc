Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RespondToTalker'
function RespondToTalker()
{
	local @NULL Talker;

	// End:0x16
	if(__NFUN_119__(MyPawn.MyBodyFire, none))
	{
		return;
	}
	CheckForIntruder(FPSPawn(Talker), StateChange);
	// End:0x3A
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	switch(TalkType)
	{
		// End:0xC5
		case 0:
			// End:0xC2
			if(__NFUN_129__(__NFUN_130__(__NFUN_151__(int(ToldGetDownCount), 2), __NFUN_178__(__NFUN_195__(), __NFUN_172__(float(ToldGetDownCount), 10.0000000)))))
			{
				// End:0xC2
				if(__NFUN_154__(int(MyPawn.Physics), int(1)))
				{
					// End:0xC2
					if(Talker.__NFUN_303__('Bystander'))
					{
						Focus = Talker;
						bPreserveMotionValues = true;
						GotoStateSave('DecideToGetDown');
						StateChange = 1;
						return;
					}
				}
			}
			// End:0xF3
			break;
		// End:0xDD
		case 1:
			DonateSetup(Talker, StateChange);
			// End:0xF3
			break;
		// End:0xF0
		case 3:
			InsultResponse(Talker);
			// End:0xF3
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
