Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchThreateningPawn.BeginState'
function BeginState()
{
	local @NULL p2weap;

	PrintThisState();
	// End:0x58
	if(__NFUN_114__(InterestPawn, none))
	{
		PrintStateError(" No interest, watching for violence in general.");
		GotoStateSave('WatchForViolence');
		return;		
	}
	else
	{
		Focus = InterestPawn;
		DangerPos = InterestPawn.Location;
		// End:0xC9
		if(__NFUN_130__(__NFUN_129__(__NFUN_281__('WatchFriend')), __NFUN_132__(SameGang(InterestPawn), __NFUN_130__(InterestPawn.bPlayer, MyPawn.bPlayerIsFriend))))
		{
			GotoStateSave('WatchFriend');
			return;
		}
		// End:0xF7
		if(__NFUN_177__(DistanceRun, __NFUN_171__(MyPawn.Fitness, float(14000))))
		{
			GotoStateSave('RestFromAttacker');
			return;
		}
		// End:0x188
		if(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(P2Weapon(InterestPawn.Weapon), none)))
		{
			p2weap = P2Weapon(InterestPawn.Weapon);
			CurrentFloat = __NFUN_174__(__NFUN_175__(__NFUN_172__(__NFUN_195__(), float(2)), p2weap.GetViolenceRatio()), 0.1000000);
			UseAttribute = float(__NFUN_146__(__NFUN_167__(13), int(p2weap.ViolenceRank)));
			__NFUN_184__(UseAttribute, float(5));			
		}
		else
		{
			CurrentFloat = __NFUN_174__(__NFUN_195__(), 1.0000000);
			UseAttribute = float(__NFUN_167__(13));
			__NFUN_184__(UseAttribute, float(5));
		}
		StateCount = 0;
		MyPawn.StopAcc();
		// End:0x1FE
		if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_132__(__NFUN_176__(__NFUN_195__(), SwitchWeaponFreq), MyPawn.bGunCrazy)))
		{
			SwitchToBestWeapon();
		}
	}
	return;
}
