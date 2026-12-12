Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.TellHimToFreeze.DecideNextStateBasedOnAttacker'
function DecideNextStateBasedOnAttacker()
{
	local bool bStart;

	// End:0x6E
	if(__NFUN_129__(__NFUN_514__(Attacker)))
	{
		// End:0x41
		if(MyPawn.bTeamLeader)
		{
			FollowLeadersState('RunToArrestee', 'LookingForAttacker', 'None', none, LastAttackerPos, 400.0000000, false, true);
		}
		SetNextState('LookingForAttacker', 'None');
		SetEndPoint(LastAttackerPos, 400.0000000);
		GotoStateSave('RunToArrestee');
		return;
	}
	// End:0xB9
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bStart), __NFUN_119__(GasCanWeapon(Attacker.Weapon), none)), Attacker.Weapon.IsFiring()))
	{
		GoKilling();
		return;
	}
	// End:0x17B
	if(Attacker.NoLegMotion())
	{
		// End:0x12F
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(LeaderSensesWeapon()), Attacker.ViolentWeaponNotEquipped()), __NFUN_129__(Attacker.HasPantsDown())))
		{
			NeedToWalkCloser(400.0000000, StateChange);
			// End:0x11F
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
			GotoStateSave('PrepareToArrestHim');
			return;			
		}
		else
		{
			NeedToWalkCloser(__NFUN_174__(__NFUN_171__(700.0000000, __NFUN_175__(1.0000000, MyPawn.Anger)), float(400)), StateChange);
			// End:0x16E
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
			GotoStateSave('TellHimToDropWeapon');
			return;
		}
	}
	return;
}
