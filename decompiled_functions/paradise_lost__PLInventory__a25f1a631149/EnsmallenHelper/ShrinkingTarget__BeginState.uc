Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenHelper.ShrinkingTarget.BeginState'
event BeginState()
{
	local @NULL Inv;

	ShrinkTimeStart = Level.TimeSeconds;
	// End:0x223
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_151__(hitpawn.Health, 0)))
	{
		__NFUN_182__(hitpawn.Cajones, 0.2500000);
		__NFUN_182__(hitpawn.Beg, float(2));
		__NFUN_182__(hitpawn.PainThreshold, float(2));
		__NFUN_182__(hitpawn.Confidence, 0.2500000);
		__NFUN_182__(hitpawn.VoicePitch, float(2));
		__NFUN_159__(hitpawn.Health, 0.5000000);
		__NFUN_182__(hitpawn.HealthMax, 0.5000000);
		__NFUN_182__(hitpawn.GroundSpeed, 0.5000000);
		__NFUN_182__(hitpawn.AccelRate, 0.5000000);
		__NFUN_182__(hitpawn.AirSpeed, 0.5000000);
		__NFUN_182__(hitpawn.LadderSpeed, 0.5000000);
		Inv = hitpawn.Inventory;
		J0x12D:

		// End:0x174 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x15D
			if(__NFUN_119__(Weapon(Inv), none))
			{
				TossMe.Insert(0, 1);
				TossMe[0] = Inv;
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x12D;
		}
		i = 0;
		J0x17B:

		// End:0x1D7 [Loop If]
		if(__NFUN_150__(i, TossMe.Length))
		{
			hitpawn.TossThisInventory(__NFUN_215__(__NFUN_212__(Vector(hitpawn.Rotation), float(500)), vect(0.0000000, 0.0000000, 220.0000000)), TossMe[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17B;
		}
		// End:0x1FD
		if(__NFUN_119__(P2MoCapPawn(hitpawn), none))
		{
			P2MoCapPawn(hitpawn).bForbidRagdoll = true;
		}
		// End:0x223
		if(__NFUN_119__(AWPerson(hitpawn), none))
		{
			AWPerson(hitpawn).bNoDismemberment = true;
		}
	}
	return;
}
