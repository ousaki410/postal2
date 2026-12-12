Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.CheckInDoors'
simulated function CheckInDoors()
{
	local @NULL AboveMe;

	// End:0x6D
	if(__NFUN_119__(P2Player(Controller), none))
	{
		AboveMe = Location;
		__NFUN_184__(AboveMe.Z, float(1024));
		// End:0x57
		if(__NFUN_548__(Location, AboveMe))
		{
			P2Player(Controller).RadarInDoors = 0;			
		}
		else
		{
			P2Player(Controller).RadarInDoors = 1;
		}
	}
	return;
}
