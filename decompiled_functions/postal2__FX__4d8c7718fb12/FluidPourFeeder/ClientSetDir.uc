Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeeder.ClientSetDir'
simulated function ClientSetDir()
{
	local @NULL NewPos;

	__NFUN_222__(startdir, float(100));
	Dir = __NFUN_226__(startdir);
	__NFUN_267__(NewPos);
	usevelmag = __NFUN_225__(MyOwner.Velocity);
	// End:0x6F
	if(__NFUN_177__(usevelmag, float(0)))
	{
		addzmag = __NFUN_172__(__NFUN_171__(30.0000000, __NFUN_219__(MyOwner.Velocity, Dir)), usevelmag);		
	}
	else
	{
		addzmag = 0.0000000;
	}
	__NFUN_184__(addzmag, InitialSpeedZPlus);
	OwnerVel = __NFUN_213__(-0.8000000, MyOwner.Velocity);
	__NFUN_223__(Dir, VaryDir);
	i = 0;
	J0xB4:

	// End:0x257 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x24D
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
		goto J0xB4;
	}
	i = 1;
	J0x25E:

	// End:0x367 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x35D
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
		goto J0x25E;
	}
	return;
}
