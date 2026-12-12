Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.CountPeopleInLine'
function CountPeopleInLine()
{
	local @NULL CurrentGuy;

	// End:0x4D
	foreach __NFUN_309__(Class'Postal2Game.P2Pawn', HitActor, HitLocation, HitNormal, EndLoc, StartLoc, UseExtent)
	{
		// End:0x4C
		if(__NFUN_130__(__NFUN_119__(CurrentGuy, HitActor), __NFUN_119__(HitActor, none)))
		{
			__NFUN_165__(i);
		}		
	}	
	return i;
	return;
}
