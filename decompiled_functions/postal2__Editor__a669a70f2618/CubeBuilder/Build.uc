Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CubeBuilder.Build'
event Build()
{
	local bool ReturnValue;

	// End:0x32
	if(__NFUN_132__(__NFUN_132__(__NFUN_178__(Height, float(0)), __NFUN_178__(width, float(0))), __NFUN_178__(Breadth, float(0))))
	{
		return BadParameters();
	}
	// End:0x75
	if(__NFUN_130__(Hollow, __NFUN_132__(__NFUN_132__(__NFUN_178__(Height, WallThickness), __NFUN_178__(width, WallThickness)), __NFUN_178__(Breadth, WallThickness))))
	{
		return BadParameters();
	}
	// End:0xD7
	if(__NFUN_130__(Hollow, Tessellated))
	{
		return BadParameters("The 'Tessellated' option can't be specified with the 'Hollow' option.");
	}
	BeginBrush(false, GroupName);
	BuildCube(1, Breadth, width, Height, Tessellated);
	// End:0x13D
	if(Hollow)
	{
		BuildCube(-1, __NFUN_175__(Breadth, WallThickness), __NFUN_175__(width, WallThickness), __NFUN_175__(Height, WallThickness), Tessellated);
	}
	return EndBrush();
	return;
}
