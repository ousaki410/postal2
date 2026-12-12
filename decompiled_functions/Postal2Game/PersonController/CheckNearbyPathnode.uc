Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchAttackerHighUp.CheckNearbyPathnode'
function CheckNearbyPathnode()
{
	local @NULL pnode;

	// End:0x10F
	if(__NFUN_119__(MyPawn.Anchor, none))
	{
		i = __NFUN_167__(MyPawn.Anchor.PathList.Length);
		// End:0x7E
		if(__NFUN_151__(MyPawn.Anchor.PathList.Length, 0))
		{
			pnode = MyPawn.Anchor.PathList[i].End;
		}
		// End:0x10F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(pnode, none), __NFUN_119__(MyPawn.Anchor, pnode)), __NFUN_176__(__NFUN_225__(__NFUN_216__(pnode.Location, MyPawn.Location)), float(700))))
		{
			Focus = pnode;
			SetEndGoal(pnode, 70.0000000);
			bStraightPath = UseStraightPath();
			SetNextState('WatchAttackerHighUp');
			GotoStateSave('RunToTargetIgnoreAll');
		}
	}
	return;
}
