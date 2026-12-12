Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokeHitPuff.FitToNormal'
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
