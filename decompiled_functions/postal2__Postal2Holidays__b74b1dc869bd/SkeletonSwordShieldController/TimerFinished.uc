Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonSwordShieldController.TimerFinished'
function TimerFinished()
{
	local name ID;

	super(SkeletonMeleeController).TimerFinished(ID);
	switch(ID)
	{
		// End:0x23
		case 'LoopShieldWalkingAnimation':
			LoopShieldWalkingAnimation();
			// End:0x26
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
