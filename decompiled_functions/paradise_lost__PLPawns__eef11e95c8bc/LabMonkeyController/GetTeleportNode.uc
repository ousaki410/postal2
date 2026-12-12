Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.GetTeleportNode'
function GetTeleportNode()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(PostalDude, none))
	{
		return none;
	}
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	// End:0xA3
	foreach __NFUN_304__(Class'Engine.PathNode', TempNode)
	{
		Distance = __NFUN_225__(__NFUN_216__(TempNode.Location, PostalDude.Location));
		// End:0x72
		if(__NFUN_132__(__NFUN_177__(Distance, ShortestDist), __NFUN_176__(Distance, TeleportMinRadiusFromDude)))
		{
			continue;			
		}
		// End:0xA2
		if(__NFUN_129__(IsPawnFacingActor(PostalDude, TempNode, OutOfSightAngle)))
		{
			ShortestDist = Distance;
			TeleportNode = TempNode;
		}		
	}	
	return TeleportNode;
	return;
}
