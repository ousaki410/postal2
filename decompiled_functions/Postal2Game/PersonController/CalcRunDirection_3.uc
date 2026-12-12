Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.FleeFromAttacker.CalcRunDirection'
function CalcRunDirection()
{
	local @NULL otherdir;

	EndGoal = none;
	InterestVect = __NFUN_216__(MyPawn.Location, Attacker.Location);
	// End:0x66
	if(__NFUN_176__(MyPawn.Location.Z, Attacker.Location.Z))
	{
		InterestVect.Z = 0.0000000;
	}
	InterestVect = __NFUN_226__(InterestVect);
	return;
}
