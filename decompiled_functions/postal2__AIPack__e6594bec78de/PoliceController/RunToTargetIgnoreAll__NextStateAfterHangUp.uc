Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RunToTargetIgnoreAll.NextStateAfterHangUp'
function NextStateAfterHangUp()
{
	local byte StateChange;

	// End:0x7B
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_254__(MyNextState, 'ShootAtAttacker')))
	{
		// End:0x68
		if(__NFUN_130__(MyPawn.bHasDistanceWeapon, __NFUN_548__(MyPawn.Location, Attacker.Location)))
		{
			GotoStateSave('ShootAtAttackerDistance');
			StateChange = 1;			
		}
		else
		{
			GotoStateSave('WatchAttackerHighUp');
			StateChange = 1;
		}
	}
	// End:0x8E
	if(__NFUN_154__(int(StateChange), 0))
	{
		super(LegMotionToTarget).NextStateAfterHangUp();
	}
	return;
}
