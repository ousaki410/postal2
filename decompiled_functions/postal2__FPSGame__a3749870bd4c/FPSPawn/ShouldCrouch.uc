Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.ShouldCrouch'
function ShouldCrouch()
{
	local bool Crouch;

	// End:0x32
	if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bIsDeathCrawling), __NFUN_129__(bIsKnockedOut)), __NFUN_129__(Crouch)))
	{
		bWantsToCrouch = Crouch;
	}
	return;
}
