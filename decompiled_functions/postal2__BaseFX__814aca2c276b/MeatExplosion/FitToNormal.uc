Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.MeatExplosion.FitToNormal'
function FitToNormal()
{
	local @NULL HNormal;

	i = 0;
	J0x07:

	// End:0x14A [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(Emitters.Length, 1)))
	{
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, __NFUN_171__(HNormal.X, VelMax));
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, __NFUN_171__(HNormal.Y, VelMax));
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, VelMax));
		__NFUN_185__(Emitters[i].StartVelocityRange.X.Min, __NFUN_171__(HNormal.X, VelMax));
		__NFUN_185__(Emitters[i].StartVelocityRange.Y.Min, __NFUN_171__(HNormal.Y, VelMax));
		__NFUN_185__(Emitters[i].StartVelocityRange.Z.Min, __NFUN_171__(HNormal.Z, VelMax));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
