Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.TurnOffDervish'
function TurnOffDervish()
{
	local bool bDontSetState;

	// End:0x53
	if(bDervish)
	{
		ThrowPrecious();
		CatPawn(MyPawn).TurnOffDervish();
		SetAttacker(none);
		SecondaryEndRadius = default.SecondaryEndRadius;
		// End:0x4B
		if(__NFUN_129__(bDontSetState))
		{
			GotoStateSave('DervishFinish');
		}
		bDervish = false;
	}
	return;
}
