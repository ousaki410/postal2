Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.TetrahedronBuilder.BuildTetrahedron'
function BuildTetrahedron()
{
	local float R;

	Vertex3f(R, 0.0000000, 0.0000000);
	Vertex3f(__NFUN_169__(R), 0.0000000, 0.0000000);
	Vertex3f(0.0000000, R, 0.0000000);
	Vertex3f(0.0000000, __NFUN_169__(R), 0.0000000);
	Vertex3f(0.0000000, 0.0000000, R);
	Vertex3f(0.0000000, 0.0000000, __NFUN_169__(R));
	Extrapolate(2, 1, 4, SphereExtrapolation, Radius);
	Extrapolate(1, 3, 4, SphereExtrapolation, Radius);
	Extrapolate(3, 0, 4, SphereExtrapolation, Radius);
	Extrapolate(0, 2, 4, SphereExtrapolation, Radius);
	Extrapolate(1, 2, 5, SphereExtrapolation, Radius);
	Extrapolate(3, 1, 5, SphereExtrapolation, Radius);
	Extrapolate(0, 3, 5, SphereExtrapolation, Radius);
	Extrapolate(2, 0, 5, SphereExtrapolation, Radius);
	return;
}
