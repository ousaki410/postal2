Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DMMutator.CheckReplacement'
function CheckReplacement()
{
	local @NULL Other;

	bSuperRelevant = 1;
	// End:0xB8
	if(__NFUN_119__(Pawn(Other), none))
	{
		Pawn(Other).AirControl = AirControl;
		Pawn(Other).bAutoActivate = true;
		// End:0xB8
		if(bMegaSpeed)
		{
			__NFUN_182__(Pawn(Other).GroundSpeed, 1.4000000);
			__NFUN_182__(Pawn(Other).WaterSpeed, 1.4000000);
			__NFUN_182__(Pawn(Other).AirSpeed, 1.4000000);
			__NFUN_182__(Pawn(Other).AccelRate, 1.4000000);
		}
	}
	bSuperRelevant = 0;
	return true;
	return;
}
