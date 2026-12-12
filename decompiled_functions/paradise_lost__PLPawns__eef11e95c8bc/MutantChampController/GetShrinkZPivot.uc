Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.GetShrinkZPivot'
function GetShrinkZPivot()
{
	local float Pct;

	PrevPivot = CureStages[CurrentStage].StageZPivot;
	NextPivot = CureStages[__NFUN_146__(CurrentStage, 1)].StageZPivot;
	return __NFUN_174__(NextPivot, __NFUN_171__(__NFUN_175__(PrevPivot, NextPivot), __NFUN_175__(float(1), Pct)));
	return;
}
