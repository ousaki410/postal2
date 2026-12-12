Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShyToSafeDistance.CalcRunDirection'
function CalcRunDirection()
{
	local @NULL Dir;

	usedist = CurrentDist;
	CurrentDist = __NFUN_172__(__NFUN_175__(UseSafeRangeMin, CurrentDist), float(2));
	// End:0x57
	if(__NFUN_119__(InterestPawn, none))
	{
		Dir = __NFUN_226__(__NFUN_216__(InterestPawn.Location, MyPawn.Location));		
	}
	else
	{
		Dir = __NFUN_226__(__NFUN_216__(DangerPos, MyPawn.Location));
	}
	otherdir = Vector(InterestPawn.Rotation);
	rundir = __NFUN_220__(Dir, otherdir);
	rundir.X = 0.0000000;
	rundir.Y = 0.0000000;
	// End:0xE1
	if(__NFUN_177__(rundir.Z, float(0)))
	{
		rundir.Z = 1.0000000;		
	}
	else
	{
		rundir.Z = -1.0000000;
	}
	InterestVect = __NFUN_220__(Dir, rundir);
	usedist = __NFUN_172__(usedist, UseSafeRangeMin);
	// End:0x14A
	if(__NFUN_176__(usedist, 1.0000000))
	{
		__NFUN_226__(__NFUN_216__(__NFUN_213__(__NFUN_175__(1.0000000, usedist), InterestVect), __NFUN_213__(usedist, otherdir)));		
	}
	else
	{
		InterestVect = __NFUN_226__(__NFUN_216__(InterestVect, otherdir));
	}
	return;
}
