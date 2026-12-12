Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Wind.GenAcc'
function GenAcc()
{
	local float AngDelta;

	OldAcc = Acc;
	AngDelta = __NFUN_171__(float(__NFUN_146__(__NFUN_167__(__NFUN_147__(AngleChangeMax, AngleChangeMin)), AngleChangeMin)), 0.0174600);
	// End:0x48
	if(__NFUN_154__(__NFUN_167__(2), 1))
	{
		__NFUN_184__(angle, AngDelta);		
	}
	else
	{
		__NFUN_185__(angle, AngDelta);
	}
	// End:0x72
	if(__NFUN_177__(angle, 6.2800002))
	{
		__NFUN_185__(angle, 6.2800002);		
	}
	else
	{
		// End:0x8B
		if(__NFUN_176__(angle, float(0)))
		{
			__NFUN_184__(angle, 6.2800002);
		}
	}
	usemag = __NFUN_146__(__NFUN_167__(__NFUN_147__(MagMax, MagMin)), MagMin);
	Acc.X = __NFUN_171__(float(usemag), __NFUN_188__(angle));
	Acc.Y = __NFUN_171__(float(usemag), __NFUN_187__(angle));
	return;
}
