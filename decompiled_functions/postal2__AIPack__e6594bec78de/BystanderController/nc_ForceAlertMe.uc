Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.nc_ForceAlertMe'
function nc_ForceAlertMe()
{
	local @NULL AlertPawn;

	// End:0x1A
	if(__NFUN_176__(Level.TimeSeconds, fForceAlertTime))
	{
		return;
	}
	fForceAlertTime = __NFUN_174__(Level.TimeSeconds, 0.1000000);
	// End:0x9A
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_114__(Attacker, AlertPawn), __NFUN_177__(__NFUN_225__(__NFUN_216__(AlertPawn.Location, MyPawn.Location)), __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location))))))
	{
		return;
	}
	MakeMoreAlert();
	SetToAttackPlayer(FPSPawn(AlertPawn));
	return;
}
