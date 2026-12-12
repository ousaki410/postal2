Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFlowTrail.HandlePuddle'
function HandlePuddle()
{
	local float DeltaTime;

	// End:0x52
	if(__NFUN_130__(__NFUN_119__(FPuddle, none), __NFUN_129__(FPuddle.bDeleteMe)))
	{
		FPuddle.AddQuantity(__NFUN_171__(QuantityPerHit, DeltaTime), SuperSpriteEmitter(Emitters[0]).LineEnd, self);
	}
	return;
}
