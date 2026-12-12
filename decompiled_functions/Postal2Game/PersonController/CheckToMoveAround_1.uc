Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttackerDistance.CheckToMoveAround'
function CheckToMoveAround()
{
	local @NULL pnode;

	// End:0x126
	if(__NFUN_154__(firecount, 0))
	{
		// End:0x45
		if(__NFUN_176__(__NFUN_195__(), 0.8000000))
		{
			SetEndPoint(LastAttackerPos, 70.0000000);
			SetNextState('ShootAtAttacker', 'WaitTillFacing');
			GotoStateSave('RunToAttacker');			
		}
		else
		{
			// End:0x126
			if(__NFUN_119__(MyPawn.Anchor, none))
			{
				i = __NFUN_167__(MyPawn.Anchor.PathList.Length);
				// End:0xC3
				if(__NFUN_151__(MyPawn.Anchor.PathList.Length, 0))
				{
					pnode = MyPawn.Anchor.PathList[i].End;
				}
				// End:0x126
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
	return;
}
