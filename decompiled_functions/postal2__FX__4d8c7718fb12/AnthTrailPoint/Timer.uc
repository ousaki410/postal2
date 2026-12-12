Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.Timer'
function Timer()
{
	local @NULL newhit;

	OldAcc = vect(0.0000000, 0.0000000, 0.0000000);
	colpt1 = Location;
	colpt2 = __NFUN_215__(__NFUN_213__(float(5), Velocity), colpt1);
	// End:0x80
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, colpt2, colpt1, false), none))
	{
		Velocity = __NFUN_214__(__NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), newnormal), __NFUN_219__(Velocity, newnormal))), float(4));
	}
	// End:0x141
	if(__NFUN_119__(Next, none))
	{
		checkv = __NFUN_216__(Next.Location, Location);
		Dist = __NFUN_225__(checkv);
		// End:0xFB
		if(__NFUN_176__(Dist, float(350)))
		{
			checkv = __NFUN_213__(float(4), __NFUN_226__(checkv));
			__NFUN_224__(MainAcc, checkv);
			__NFUN_223__(Next.MainAcc, checkv);			
		}
		else
		{
			checkv = __NFUN_213__(float(4), __NFUN_226__(checkv));
			__NFUN_223__(MainAcc, checkv);
			__NFUN_224__(Next.MainAcc, checkv);
		}
		Next.__NFUN_280__(0.1000000, false);
	}
	__NFUN_184__(CollisionTime, 2.0000000);
	// End:0x162
	if(__NFUN_177__(CollisionTime, float(100)))
	{
		__NFUN_113__('WaitAndFade');
	}
	return;
}
