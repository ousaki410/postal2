Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.FleeFromAttacker.CalcProblemDistance'
function CalcProblemDistance()
{
	local bool ReturnValue;

	Dir = __NFUN_216__(MyPawn.Location, DangerPos);
	Dir.Z = 0.0000000;
	CurrentDist = __NFUN_225__(Dir);
	// End:0x54
	if(__NFUN_176__(CurrentDist, float(70)))
	{
		CurrentDist = 70.0000000;		
	}
	else
	{
		CurrentDist = UseSafeRangeMin;
	}
	return true;
	return;
}
