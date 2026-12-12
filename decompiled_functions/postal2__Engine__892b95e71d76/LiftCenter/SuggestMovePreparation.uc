Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LiftCenter.SuggestMovePreparation'
function SuggestMovePreparation()
{
	local @NULL Other;

	// End:0x1A
	if(__NFUN_114__(Other.Base, MyLift))
	{
		return false;
	}
	__NFUN_267__(__NFUN_215__(MyLift.Location, LiftOffset));
	__NFUN_298__(MyLift);
	// End:0x7D
	if(__NFUN_132__(MyLift.bInterpolating, __NFUN_129__(ProceedWithMove(Other))))
	{
		Other.Controller.WaitForMover(MyLift);
		return true;
	}
	return false;
	return;
}
