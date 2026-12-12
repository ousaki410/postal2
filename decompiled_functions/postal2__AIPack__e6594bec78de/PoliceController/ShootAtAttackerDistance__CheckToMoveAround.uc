Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ShootAtAttackerDistance.CheckToMoveAround'
function CheckToMoveAround()
{
	local byte StateChange;

	// End:0x143
	if(__NFUN_154__(firecount, 0))
	{
		HandleSurrender(Attacker, StateChange);
		// End:0x143
		if(__NFUN_154__(int(StateChange), 0))
		{
			// End:0x62
			if(__NFUN_176__(__NFUN_195__(), 0.8000000))
			{
				SetEndPoint(LastAttackerPos, 70.0000000);
				SetNextState('ShootAtAttacker', 'WaitTillFacing');
				GotoStateSave('RunToAttacker');				
			}
			else
			{
				// End:0x143
				if(__NFUN_119__(MyPawn.Anchor, none))
				{
					i = __NFUN_167__(MyPawn.Anchor.PathList.Length);
					// End:0xE0
					if(__NFUN_151__(MyPawn.Anchor.PathList.Length, 0))
					{
						pnode = MyPawn.Anchor.PathList[i].End;
					}
					// End:0x143
					if(__NFUN_130__(__NFUN_119__(pnode, none), __NFUN_119__(MyPawn.Anchor, pnode)))
					{
						Focus = pnode;
						SetEndGoal(pnode, 70.0000000);
						bStraightPath = UseStraightPath();
						SetNextState('ShootAtAttacker');
						GotoStateSave('RunToAttacker');
					}
				}
			}
		}
	}
	return;
}
