Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.FindLastInLine'
function FindLastInLine()
{
	local @NULL Other;

	// End:0x54
	foreach __NFUN_309__(Class'Postal2Game.P2Pawn', HitActor, HitLocation, HitNormal, StartLoc, EndLoc, UseExtent)
	{
		// End:0x53
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, Other)))
		{
			CheckA = HitActor;
			// End:0x54
			break;
		}		
	}	
	return CheckA;
	return;
}
