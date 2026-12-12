Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_FadeView.StillTicking'
function StillTicking()
{
	local @NULL C;

	V = __NFUN_216__(C.GetInstigator().PhysicsVolume.ViewFlash, __NFUN_212__(__NFUN_216__(C.Instigator.PhysicsVolume.default.ViewFlash, TargetFlash), __NFUN_172__(DeltaTime, FadeTime)));
	// End:0x94
	if(__NFUN_176__(V.X, TargetFlash.X))
	{
		V.X = TargetFlash.X;
		bXDone = true;
	}
	// End:0xCA
	if(__NFUN_176__(V.Y, TargetFlash.Y))
	{
		V.Y = TargetFlash.Y;
		bYDone = true;
	}
	// End:0x100
	if(__NFUN_176__(V.Z, TargetFlash.Z))
	{
		V.Z = TargetFlash.Z;
		bZDone = true;
	}
	C.GetInstigator().PhysicsVolume.ViewFlash = V;
	// End:0x148
	if(__NFUN_130__(__NFUN_130__(bXDone, bYDone), bZDone))
	{
		return false;
	}
	return true;
	return;
}
