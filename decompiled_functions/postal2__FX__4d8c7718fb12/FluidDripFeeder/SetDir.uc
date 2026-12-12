Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidDripFeeder.SetDir'
function SetDir()
{
	local @NULL newloc;

	CollisionVelocity = __NFUN_213__(velmag, Dir);
	// End:0x141
	if(__NFUN_151__(Emitters.Length, 0))
	{
		Emitters[0].StartVelocityRange.X.Max = __NFUN_171__(velmag, Dir.X);
		Emitters[0].StartVelocityRange.X.Min = Emitters[0].StartVelocityRange.X.Max;
		Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(velmag, Dir.Y);
		Emitters[0].StartVelocityRange.Y.Min = Emitters[0].StartVelocityRange.Y.Max;
		Emitters[0].StartVelocityRange.Z.Max = __NFUN_171__(velmag, Dir.Z);
		Emitters[0].StartVelocityRange.Z.Min = Emitters[0].StartVelocityRange.Z.Max;
	}
	// End:0x342
	if(__NFUN_151__(Emitters.Length, 1))
	{
		Emitters[1].StartVelocityRange.X.Max = __NFUN_171__(150.0000000, Dir.X);
		Emitters[1].StartVelocityRange.X.Min = __NFUN_172__(Emitters[1].StartVelocityRange.X.Max, float(4));
		Emitters[1].StartVelocityRange.Y.Max = __NFUN_171__(150.0000000, Dir.Y);
		Emitters[1].StartVelocityRange.Y.Min = __NFUN_172__(Emitters[1].StartVelocityRange.Y.Max, float(4));
		Emitters[1].StartVelocityRange.Z.Max = __NFUN_171__(150.0000000, Dir.Z);
		Emitters[1].StartVelocityRange.Z.Min = __NFUN_172__(Emitters[1].StartVelocityRange.Z.Max, float(4));
		__NFUN_184__(Emitters[1].StartVelocityRange.X.Max, float(60));
		__NFUN_185__(Emitters[1].StartVelocityRange.X.Min, float(60));
		__NFUN_184__(Emitters[1].StartVelocityRange.Y.Max, float(60));
		__NFUN_185__(Emitters[1].StartVelocityRange.Y.Min, float(60));
		__NFUN_184__(Emitters[1].StartVelocityRange.Z.Max, float(60));
		__NFUN_185__(Emitters[1].StartVelocityRange.Z.Min, float(60));
	}
	return;
}
