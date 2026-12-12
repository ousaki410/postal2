Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.MoveToDudePathed.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Pawn.GroundSpeed = CureStages[CurrentStage].StageRunSpeed;
	// End:0x7B
	if(__NFUN_153__(CurrentStage, FreeMovementStage))
	{
		Pawn.__NFUN_260__(runanim.Anim, CureStages[CurrentStage].StageRunAnimRate);		
	}
	else
	{
		Pawn.__NFUN_260__(WalkAnim.Anim, CureStages[CurrentStage].StageRunAnimRate);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}
