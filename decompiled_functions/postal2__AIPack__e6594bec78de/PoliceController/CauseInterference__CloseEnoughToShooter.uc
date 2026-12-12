Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CauseInterference.CloseEnoughToShooter'
function CloseEnoughToShooter()
{
	local bool ReturnValue;

	// End:0x37
	if(__NFUN_176__(__NFUN_225__(__NFUN_216__(InterestVect, MyPawn.Location)), CurrentDist))
	{
		// End:0x32
		if(__NFUN_176__(__NFUN_195__(), 0.1000000))
		{
			return false;			
		}
		else
		{
			return true;
		}		
	}
	else
	{
		return false;
	}
	return;
}
