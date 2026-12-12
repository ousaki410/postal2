Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.TerrainBuilder.Build'
event Build()
{
	local bool ReturnValue;

	// End:0x4C
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_178__(Height, float(0)), __NFUN_178__(width, float(0))), __NFUN_178__(Breadth, float(0))), __NFUN_152__(WidthSegments, 0)), __NFUN_152__(DepthSegments, 0)))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	BuildTerrain(1, Breadth, width, Height, WidthSegments, DepthSegments);
	return EndBrush();
	return;
}
