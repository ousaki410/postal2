Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchAttackerHighUp.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0x196
	if(__NFUN_114__(LookAtMe, Attacker))
	{
		StartLoc = MyPawn.Location;
		__NFUN_184__(StartLoc.Z, MyPawn.EyeHeight);
		// End:0x16C
		if(__NFUN_548__(StartLoc, LookAtMe.Location))
		{
			// End:0xD6
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader, none), __NFUN_119__(PoliceController(MyPawn.MyLeader.Controller), none)), __NFUN_129__(__NFUN_548__(LookAtMe.Location, MyPawn.MyLeader.Location))))
			{
				DoLeaderSwap(MyPawn.MyLeader, MyPawn);
			}
			CurrentFloat = 0.0000000;
			Focus = Attacker;
			LastAttackerPos = LookAtMe.Location;
			// End:0x14D
			if(__NFUN_130__(__NFUN_119__(P2Weapon(Attacker.Weapon), none), __NFUN_151__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)))
			{
				GotoStateSave('ShootAtAttackerDistance');				
			}
			else
			{
				// End:0x169
				if(__NFUN_176__(__NFUN_195__(), 0.0500000))
				{
					GotoStateSave('WatchAttackerHighUp', 'MoveAround');
				}
			}			
		}
		else
		{
			// End:0x196
			if(__NFUN_114__(Focus, Attacker))
			{
				FocalPoint = Focus.Location;
				Focus = none;
			}
		}
	}
	return;
}
