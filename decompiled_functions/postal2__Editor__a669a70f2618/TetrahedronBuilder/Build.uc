Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.TetrahedronBuilder.Build'
event Build()
{
	local bool ReturnValue;

	// End:0x21
	if(__NFUN_132__(__NFUN_178__(Radius, float(0)), __NFUN_152__(SphereExtrapolation, 0)))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	BuildTetrahedron(Radius, SphereExtrapolation);
	return EndBrush();
	return;
}
