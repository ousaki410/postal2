Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.BulletTracer.SetDirection'
simulated function SetDirection()
{
	local @NULL Dir;

	// End:0x17E
	if(__NFUN_151__(Emitters.Length, 0))
	{
		Emitters[0].StartVelocityRange.X.Max = __NFUN_171__(10.0000000, Dir.X);
		Emitters[0].StartVelocityRange.X.Min = __NFUN_171__(10.0000000, Dir.X);
		Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(10.0000000, Dir.Y);
		Emitters[0].StartVelocityRange.Y.Min = __NFUN_171__(10.0000000, Dir.Y);
		Emitters[0].StartVelocityRange.Z.Max = __NFUN_171__(10.0000000, Dir.Z);
		Emitters[0].StartVelocityRange.Z.Min = __NFUN_171__(10.0000000, Dir.Z);
		// End:0x130
		if(__NFUN_177__(Dist, float(3000)))
		{
			Dist = 3000.0000000;
		}
		Emitters[0].StartSizeRange.Y.Max = __NFUN_171__(0.6000000, Dist);
		Emitters[0].StartSizeRange.Y.Min = __NFUN_171__(0.6000000, Dist);
	}
	return;
}
