Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShyToSafeDistance.CalcProblemDistance'
function CalcProblemDistance()
{
	local bool ReturnValue;

	// End:0x32
	if(__NFUN_119__(InterestPawn, none))
	{
		Dir = __NFUN_216__(MyPawn.Location, InterestPawn.Location);		
	}
	else
	{
		Dir = __NFUN_216__(MyPawn.Location, DangerPos);
	}
	Dir.Z = 0.0000000;
	CurrentDist = __NFUN_225__(Dir);
	CurrentFloat = CurrentDist;
	// End:0xA0
	if(__NFUN_177__(CurrentDist, __NFUN_175__(UseSafeRangeMin, float(70))))
	{
		CurrentDist = 256.0000000;
		CurrentFloat = CurrentDist;
	}
	return true;
	return;
}
