Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.CloseEnoughToLine'
function CloseEnoughToLine()
{
	local @NULL CheckMe;

	v1 = CheckMe.Location;
	v2 = ProjectPointOntoQLine(v1);
	disttoline = __NFUN_225__(__NFUN_216__(v1, v2));
	// End:0x54
	if(__NFUN_176__(disttoline, __NFUN_171__(2.0000000, CollisionRadius)))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
