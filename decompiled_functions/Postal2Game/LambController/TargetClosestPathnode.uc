Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.TargetClosestPathnode'
function TargetClosestPathnode()
{
	local @NULL DestPoint;

	closest = 512.0000000;
	// End:0x68
	foreach __NFUN_310__(Class'Engine.PathNode', pn, 512.0000000, DestPoint)
	{
		Dist = __NFUN_225__(__NFUN_216__(pn.Location, DestPoint));
		// End:0x67
		if(__NFUN_176__(Dist, closest))
		{
			closest = Dist;
			closepn = pn;
		}		
	}	
	return closepn;
	return;
}
