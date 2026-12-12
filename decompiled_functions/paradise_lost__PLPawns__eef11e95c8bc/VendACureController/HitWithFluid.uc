Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.HitWithFluid'
function HitWithFluid()
{
	local byte ftype;

	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	// End:0x91
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ftype), int(2)), __NFUN_176__(UrineAmount, DeactivateUrineAmount)), IsLocationInFacingAngle(HitLocation, UrineHitAngle)))
	{
		UrineAmount = __NFUN_244__(__NFUN_174__(UrineAmount, SavedDeltaTime), DeactivateUrineAmount);
		ResetTimer('ExitDazedState');
		// End:0x7B
		if(__NFUN_129__(__NFUN_281__('Dazed')))
		{
			__NFUN_113__('Dazed');
		}
		// End:0x91
		if(__NFUN_180__(UrineAmount, DeactivateUrineAmount))
		{
			__NFUN_113__('DeActivate');
		}
	}
	return;
}
