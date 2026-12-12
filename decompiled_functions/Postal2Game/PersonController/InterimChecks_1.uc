Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToTarget.InterimChecks'
function InterimChecks()
{
	local float randcheck;

	super.InterimChecks();
	randcheck = __NFUN_195__();
	// End:0x23
	if(__NFUN_178__(randcheck, 0.2000000))
	{
		ReportViolentWeaponNoStasis();
	}
	// End:0x60
	if(__NFUN_155__(int(MyPawn.mood), int(2)))
	{
		LookAroundWithHead(randcheck, 0.1000000, 0.2000000, 0.4000000, 0.0420000, 1.0000000);
	}
	return;
}
