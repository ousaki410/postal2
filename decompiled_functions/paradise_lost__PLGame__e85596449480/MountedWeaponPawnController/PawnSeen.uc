Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.PawnSeen'
function PawnSeen()
{
	local @NULL Other;

	// End:0x2A
	if(__NFUN_132__(__NFUN_132__(bTargetPlayerImmediately, __NFUN_119__(Enemy, none)), __NFUN_114__(FPSPawn(Other), none)))
	{
		return;
	}
	// End:0x72
	if(__NFUN_130__(IsValidTarget(FPSPawn(Other)), __NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_130__(__NFUN_119__(Enemy, none), IsCloserThanEnemy(Other)))))
	{
		Enemy = Other;
	}
	return;
}
