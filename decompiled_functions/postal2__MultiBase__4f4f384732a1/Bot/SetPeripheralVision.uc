Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetPeripheralVision'
function SetPeripheralVision()
{
	// End:0x25
	if(__NFUN_176__(Skill, float(4)))
	{
		Pawn.PeripheralVision = 0.7000000;		
	}
	else
	{
		// End:0x4A
		if(__NFUN_180__(Skill, float(7)))
		{
			Pawn.PeripheralVision = -0.2000000;			
		}
		else
		{
			Pawn.PeripheralVision = __NFUN_175__(2.0000000, __NFUN_171__(0.3300000, Skill));
		}
	}
	Pawn.PeripheralVision = __NFUN_244__(__NFUN_175__(Pawn.PeripheralVision, BaseAlertness), 0.9000000);
	Pawn.SightRadius = Pawn.default.SightRadius;
	return;
}
