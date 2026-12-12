Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireWoof.SetSize'
function SetSize()
{
	local float Radius;

	NewMax = __NFUN_171__(Radius, 0.4500000);
	userad = __NFUN_171__(Radius, 0.7000000);
	NewMax = float(P2GameInfo(Level.Game).ModifyByFireDetail(int(NewMax)));
	SuperSpriteEmitter(Emitters[0]).SetMaxParticles(int(NewMax));
	Emitters[0].InitialParticlesPerSecond = __NFUN_171__(4.0000000, float(Emitters[0].MaxParticles));
	Emitters[0].StartLocationRange.X.Max = userad;
	Emitters[0].StartLocationRange.X.Min = __NFUN_169__(userad);
	Emitters[0].StartLocationRange.Y.Max = userad;
	Emitters[0].StartLocationRange.Y.Min = __NFUN_169__(userad);
	__NFUN_184__(Emitters[0].StartLocationRange.Z.Max, __NFUN_172__(Radius, float(8)));
	return;
}
