Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ClientHurtBars'
function ClientHurtBars()
{
	local @NULL instigatedBy;

	// End:0x50
	if(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_119__(instigatedBy, Pawn)))
	{
		disttopawn = __NFUN_216__(instigatedBy.Location, Pawn.Location);
		usevec = __NFUN_226__(disttopawn);		
	}
	else
	{
		usevec = Vector(Pawn.Rotation);
	}
	usevec2 = Vector(Rotation);
	hitdot = __NFUN_219__(usevec, usevec2);
	hitcross = __NFUN_220__(usevec, usevec2);
	useunit = __NFUN_172__(__NFUN_174__(__NFUN_186__(hitcross.X), __NFUN_186__(hitcross.Y)), float(2));
	// End:0x113
	if(__NFUN_130__(__NFUN_177__(useunit, 0.3500000), __NFUN_179__(hitdot, float(0))))
	{
		// End:0xFE
		if(__NFUN_177__(usevec2.Z, float(0)))
		{
			HurtBarTime[2] = 1.0000000;			
		}
		else
		{
			HurtBarTime[0] = 1.0000000;
		}
		bUpDown = true;
	}
	// End:0x158
	if(__NFUN_177__(hitdot, 0.8000000))
	{
		i = 0;
		J0x129:

		// End:0x150 [Loop If]
		if(__NFUN_150__(i, 4))
		{
			HurtBarTime[i] = 1.0000000;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x129;
		}
		bCenter = true;
	}
	// End:0x1B8
	if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bUpDown), __NFUN_129__(bCenter)), __NFUN_177__(__NFUN_186__(hitcross.Z), 0.3500000)))
	{
		// End:0x1AA
		if(__NFUN_176__(hitcross.Z, float(0)))
		{
			HurtBarTime[1] = 1.0000000;			
		}
		else
		{
			HurtBarTime[3] = 1.0000000;
		}
	}
	// End:0x1F0
	if(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(MyPawn.HealthMax, 0.3500000)))
	{
		HurtBarTime[4] = 1.0000000;
	}
	return;
}
