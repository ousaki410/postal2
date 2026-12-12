Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrineStreamMP.SetDir'
function SetDir()
{
	local @NULL newloc;

	addzmag = InitialSpeedZPlus;
	i = 0;
	J0x12:

	// End:0x1B5 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x1AB
		if(__NFUN_119__(Emitters[i], none))
		{
			Emitters[i].StartVelocityRange.X.Max = __NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.X), __NFUN_169__(OwnerVel.X));
			Emitters[i].StartVelocityRange.X.Min = Emitters[i].StartVelocityRange.X.Max;
			Emitters[i].StartVelocityRange.Y.Max = __NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.Y), __NFUN_169__(OwnerVel.Y));
			Emitters[i].StartVelocityRange.Y.Min = Emitters[i].StartVelocityRange.Y.Max;
			Emitters[i].StartVelocityRange.Z.Max = __NFUN_174__(__NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.Z), __NFUN_169__(OwnerVel.Z)), addzmag);
			Emitters[i].StartVelocityRange.Z.Min = Emitters[i].StartVelocityRange.Z.Max;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	i = 1;
	J0x1BC:

	// End:0x2C5 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x2BB
		if(__NFUN_119__(Emitters[i], none))
		{
			__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, SpeedVariance);
			__NFUN_185__(Emitters[i].StartVelocityRange.X.Min, SpeedVariance);
			__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, SpeedVariance);
			__NFUN_185__(Emitters[i].StartVelocityRange.Y.Min, SpeedVariance);
			__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, SpeedVariance);
			__NFUN_185__(Emitters[i].StartVelocityRange.Z.Min, SpeedVariance);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1BC;
	}
	return;
}
