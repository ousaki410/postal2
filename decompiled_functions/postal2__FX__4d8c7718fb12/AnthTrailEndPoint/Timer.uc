Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailEndPoint.Timer'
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
	__NFUN_184__(CollisionTime, 2.0000000);
	// End:0xA1
	if(__NFUN_177__(CollisionTime, float(100)))
	{
		__NFUN_113__('WaitAndFade');
	}
	return;
}
