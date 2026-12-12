Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.PawnSeen'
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
