Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.UpdateCollisionBoltonSize'
function UpdateCollisionBoltonSize()
{
	local float Pct;

	PrevScale = __NFUN_172__(CureStages[CurrentStage].StageScale, CureStages[0].StageScale);
	NextScale = __NFUN_172__(CureStages[__NFUN_146__(CurrentStage, 1)].StageScale, CureStages[0].StageScale);
	InterpScale = __NFUN_174__(NextScale, __NFUN_171__(__NFUN_175__(PrevScale, NextScale), __NFUN_175__(float(1), Pct)));
	i = 0;
	J0x77:

	// End:0x109 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0xFF
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.SetDrawScale3D(__NFUN_212__(CollisionBoltons[i].Scale3D, InterpScale));
			CollisionBoltons[i].Bolton.SetRelativeLocation(__NFUN_212__(CollisionBoltons[i].RelLoc, InterpScale));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x77;
	}
	return;
}
