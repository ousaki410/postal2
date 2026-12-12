Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.TellHimToDropWeapon.DecideNextStateBasedOnAttacker'
function DecideNextStateBasedOnAttacker()
{
	local bool bStart;

	CheckForTooCloseAttacker(StateChange);
	// End:0x1A
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	// End:0x61
	if(__NFUN_129__(__NFUN_514__(Attacker)))
	{
		SetNextState(GetAggressiveState(), 'LookForAttacker');
		SetEndPoint(LastAttackerPos, 400.0000000);
		ReportAsWanted(Attacker, true);
		GotoStateSave('RunToArrestee');
		return;
	}
	// End:0xAC
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bStart), __NFUN_119__(GasCanWeapon(Attacker.Weapon), none)), Attacker.Weapon.IsFiring()))
	{
		GoKilling();
		return;
	}
	// End:0x19E
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(LeaderSensesWeapon()), Attacker.ViolentWeaponNotEquipped()), __NFUN_129__(Attacker.HasPantsDown())))
	{
		// End:0x183
		if(Attacker.NoLegMotion())
		{
			// End:0x134
			if(MyPawn.bTeamLeader)
			{
				NeedToWalkCloser(400.0000000, StateChange);
				// End:0x124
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
				// End:0x173
				if(__NFUN_154__(int(StateChange), 1))
				{
					return;
				}
				GotoStateSave('BackupLeader');
				return;
			}			
		}
		else
		{
			// End:0x19B
			if(__NFUN_129__(CheckToGoKilling(true)))
			{
				GotoStateSave(GetAggressiveState());
			}
		}		
	}
	else
	{
		// End:0x1CD
		if(__NFUN_129__(Attacker.NoLegMotion()))
		{
			// End:0x1CA
			if(__NFUN_129__(CheckToGoKilling(true)))
			{
				GotoStateSave(GetAggressiveState());
			}			
		}
		else
		{
			// End:0x1DF
			if(__NFUN_129__(bStart))
			{
				CheckToGoKilling(true);
			}
		}
	}
	return;
}
