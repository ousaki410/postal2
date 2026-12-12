Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatRocketController.TurnOffDervish'
function TurnOffDervish()
{
	local bool bDontSetState;

	// End:0x63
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
		Pawn.ChunkUp(0);
	}
	return;
}
