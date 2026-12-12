Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBossEye.ScaleEffects'
function ScaleEffects()
{
	// End:0x22F
	if(__NFUN_151__(Emitters.Length, 2))
	{
		Emitters[0].StartSizeRange.X.Max = __NFUN_174__(40.0000000, float(__NFUN_144__(HeadCount, 13)));
		Emitters[0].StartSizeRange.X.Min = __NFUN_174__(30.0000000, float(__NFUN_144__(HeadCount, 13)));
		Emitters[1].StartSizeRange.X.Max = __NFUN_174__(10.0000000, float(__NFUN_144__(HeadCount, 4)));
		Emitters[1].StartSizeRange.X.Min = __NFUN_174__(10.0000000, float(__NFUN_144__(HeadCount, 3)));
		Emitters[2].StartVelocityRange.X.Max = __NFUN_174__(Emitters[0].StartSizeRange.X.Max, float(50));
		Emitters[2].StartVelocityRange.X.Min = __NFUN_169__(__NFUN_174__(Emitters[0].StartSizeRange.X.Min, float(50)));
		Emitters[2].StartVelocityRange.Y.Max = __NFUN_174__(Emitters[0].StartSizeRange.Y.Max, float(50));
		Emitters[2].StartVelocityRange.Y.Min = __NFUN_169__(__NFUN_174__(Emitters[0].StartSizeRange.Y.Min, float(50)));
		Emitters[2].StartVelocityRange.Z.Max = __NFUN_174__(Emitters[0].StartSizeRange.Z.Max, float(50));
		Emitters[2].StartVelocityRange.Z.Min = __NFUN_169__(__NFUN_174__(Emitters[0].StartSizeRange.Z.Min, float(50)));
	}
	return;
}
