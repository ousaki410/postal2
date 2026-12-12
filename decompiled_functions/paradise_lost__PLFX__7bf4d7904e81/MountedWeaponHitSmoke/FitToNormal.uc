Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MountedWeaponHitSmoke.FitToNormal'
simulated function FitToNormal()
{
	local @NULL HNormal;

	__NFUN_184__(Emitters[0].StartVelocityRange.X.Max, __NFUN_171__(HNormal.X, VelMax));
	__NFUN_184__(Emitters[0].StartVelocityRange.Y.Max, __NFUN_171__(HNormal.Y, VelMax));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, VelMax));
	Emitters[0].VelocityLossRange.X.Max = __NFUN_186__(__NFUN_171__(HNormal.X, velloss));
	Emitters[0].VelocityLossRange.X.Min = Emitters[0].VelocityLossRange.X.Max;
	Emitters[0].VelocityLossRange.Y.Max = __NFUN_186__(__NFUN_171__(HNormal.Y, velloss));
	Emitters[0].VelocityLossRange.Y.Min = Emitters[0].VelocityLossRange.Y.Max;
	Emitters[0].VelocityLossRange.Z.Max = __NFUN_186__(__NFUN_171__(HNormal.Z, velloss));
	Emitters[0].VelocityLossRange.Z.Min = Emitters[0].VelocityLossRange.Z.Max;
	return;
}
