Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PukePourFeeder.SetDir'
simulated function SetDir()
{
	local @NULL newloc;

	// End:0x83
	if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_119__(HeadOwner, none)), __NFUN_129__(HeadOwner.bDeleteMe)))
	{
		checkcoords = HeadOwner.GetBoneCoords('lower_lip');
		__NFUN_267__(checkcoords.Origin);
		newloc = checkcoords.Origin;
		startdir = checkcoords.YAxis;
	}
	CollisionStart = newloc;
	Dir = __NFUN_226__(startdir);
	usevelmag = __NFUN_225__(MyOwner.Velocity);
	// End:0xEA
	if(__NFUN_177__(usevelmag, float(0)))
	{
		addzmag = __NFUN_172__(__NFUN_171__(20.0000000, __NFUN_219__(MyOwner.Velocity, Dir)), usevelmag);		
	}
	else
	{
		addzmag = 0.0000000;
	}
	__NFUN_184__(addzmag, InitialSpeedZPlus);
	OwnerVel = __NFUN_213__(-0.8000000, MyOwner.Velocity);
	CollisionVelocity = __NFUN_216__(__NFUN_213__(InitialPourSpeed, Dir), OwnerVel);
	__NFUN_184__(CollisionVelocity.Z, addzmag);
	i = 0;
	J0x14D:

	// End:0x2DF [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].StartVelocityRange.X.Max = __NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.X), __NFUN_169__(OwnerVel.X));
		Emitters[i].StartVelocityRange.X.Min = Emitters[i].StartVelocityRange.X.Max;
		Emitters[i].StartVelocityRange.Y.Max = __NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.Y), __NFUN_169__(OwnerVel.Y));
		Emitters[i].StartVelocityRange.Y.Min = Emitters[i].StartVelocityRange.Y.Max;
		Emitters[i].StartVelocityRange.Z.Max = __NFUN_174__(__NFUN_174__(__NFUN_171__(InitialPourSpeed, Dir.Z), __NFUN_169__(OwnerVel.Z)), addzmag);
		Emitters[i].StartVelocityRange.Z.Min = Emitters[i].StartVelocityRange.Z.Max;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14D;
	}
	// End:0x3B1
	if(__NFUN_151__(Emitters.Length, 1))
	{
		__NFUN_184__(Emitters[1].StartVelocityRange.X.Max, SpeedVariance);
		__NFUN_185__(Emitters[1].StartVelocityRange.X.Min, SpeedVariance);
		__NFUN_184__(Emitters[1].StartVelocityRange.Y.Max, SpeedVariance);
		__NFUN_185__(Emitters[1].StartVelocityRange.Y.Min, SpeedVariance);
		__NFUN_184__(Emitters[1].StartVelocityRange.Z.Max, SpeedVariance);
		__NFUN_185__(Emitters[1].StartVelocityRange.Z.Min, SpeedVariance);
	}
	// End:0x3C0
	if(bInitArc)
	{
		EstimateArc();
	}
	return;
}
