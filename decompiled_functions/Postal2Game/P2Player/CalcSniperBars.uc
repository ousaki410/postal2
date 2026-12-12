Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CalcSniperBars'
function CalcSniperBars()
{
	local float DeltaTime;

	// End:0x1CB
	if(__NFUN_119__(SniperAfterMe, none))
	{
		disttopawn = __NFUN_216__(SniperAfterMe.Location, Pawn.Location);
		usevec = __NFUN_226__(disttopawn);
		usevec2 = Vector(Rotation);
		hitdot = __NFUN_219__(usevec, usevec2);
		hitcross = __NFUN_220__(usevec, usevec2);
		useunit = __NFUN_172__(__NFUN_174__(__NFUN_186__(hitcross.X), __NFUN_186__(hitcross.Y)), float(2));
		// End:0x100
		if(__NFUN_130__(__NFUN_177__(useunit, 0.3500000), __NFUN_179__(hitdot, float(0))))
		{
			// End:0xE0
			if(__NFUN_177__(usevec2.Z, float(0)))
			{
				__NFUN_184__(SniperBarTime[2], DeltaTime);
				SniperNew[2] = 1;				
			}
			else
			{
				__NFUN_184__(SniperBarTime[0], DeltaTime);
				SniperNew[0] = 1;
			}
			bUpDown = true;
		}
		// End:0x154
		if(__NFUN_177__(hitdot, 0.8000000))
		{
			i = 0;
			J0x116:

			// End:0x14C [Loop If]
			if(__NFUN_150__(i, 4))
			{
				__NFUN_184__(SniperBarTime[i], DeltaTime);
				SniperNew[i] = 1;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x116;
			}
			bCenter = true;
		}
		// End:0x1CB
		if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bUpDown), __NFUN_129__(bCenter)), __NFUN_177__(__NFUN_186__(hitcross.Z), 0.3500000)))
		{
			// End:0x1B1
			if(__NFUN_176__(hitcross.Z, float(0)))
			{
				__NFUN_184__(SniperBarTime[1], DeltaTime);
				SniperNew[1] = 1;				
			}
			else
			{
				__NFUN_184__(SniperBarTime[3], DeltaTime);
				SniperNew[3] = 1;
			}
		}
	}
	FadeTime = __NFUN_171__(1.1000000, DeltaTime);
	i = 0;
	J0x1E4:

	// End:0x283 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x216
		if(__NFUN_177__(SniperBarTime[i], UseMax))
		{
			SniperBarTime[i] = UseMax;
		}
		// End:0x25F
		if(__NFUN_154__(int(SniperNew[i]), 0))
		{
			__NFUN_185__(SniperBarTime[i], FadeTime);
			// End:0x25F
			if(__NFUN_176__(SniperBarTime[i], float(0)))
			{
				SniperBarTime[i] = 0.0000000;
			}
		}
		// End:0x279
		if(__NFUN_180__(SniperBarTime[i], float(0)))
		{
			__NFUN_165__(BarsClear);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1E4;
	}
	// End:0x297
	if(__NFUN_154__(BarsClear, 4))
	{
		bSniperBarsClear = true;
	}
	return;
}
