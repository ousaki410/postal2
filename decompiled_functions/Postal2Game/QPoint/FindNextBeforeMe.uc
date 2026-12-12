Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.FindNextBeforeMe'
function FindNextBeforeMe()
{
	local @NULL Other;

	useend = ProjectPointOntoQLine(Other.Location);
	// End:0x82
	foreach __NFUN_309__(Class'Postal2Game.P2Pawn', HitActor, HitLocation, HitNormal, StartLoc, useend, UseExtent)
	{
		// End:0x81
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, Other)))
		{
			CheckA = HitActor;
			lastpoint = CheckA.Location;
			// End:0x82
			break;
		}		
	}	
	return;
}
