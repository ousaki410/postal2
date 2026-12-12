Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorPawn.Notify_RaptorStep'
function Notify_RaptorStep()
{
	// End:0x5A
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_225__(Velocity), float(100)), Controller.__NFUN_281__('LegMotionToTarget')), __NFUN_129__(Controller.__NFUN_281__('PounceOnTarget'))))
	{
		__NFUN_264__(WalkSteps[__NFUN_167__(WalkSteps.Length)], 3,,,, GenPitch());
	}
	return;
}
