Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.pukepuddle.AddQuantity'
function AddQuantity()
{
	local float MoreQ;

	UpdateCollisionFromNewQuantity(MoreQ, InputPoint, InputFluid);
	Emitters[0].StartSizeRange.X.Min = __NFUN_172__(UseColRadius, float(3));
	Emitters[0].StartSizeRange.X.Max = __NFUN_174__(__NFUN_172__(UseColRadius, float(3)), float(1));
	Emitters[0].StartSizeRange.Y.Min = __NFUN_172__(UseColRadius, float(3));
	Emitters[0].StartSizeRange.Y.Max = __NFUN_174__(__NFUN_172__(UseColRadius, float(3)), float(1));
	Emitters[0].StartVelocityRange.X.Max = UseColRadius;
	Emitters[0].StartVelocityRange.X.Min = __NFUN_169__(UseColRadius);
	Emitters[0].StartVelocityRange.Y.Max = UseColRadius;
	Emitters[0].StartVelocityRange.Y.Min = __NFUN_169__(UseColRadius);
	Emitters[0].SpawnParticle(1);
	return;
}
