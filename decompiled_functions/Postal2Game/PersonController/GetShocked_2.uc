Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.BeingShocked.GetShocked'
function GetShocked()
{
	local @NULL Doer;

	// End:0x30
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		MakeShockerSteam(HitLocation, 'MALE01 pelvis');
		StateCount = 1;
	}
	return;
}
