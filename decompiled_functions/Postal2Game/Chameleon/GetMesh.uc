Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.GetMesh'
static function GetMesh()
{
	local @NULL P;

	meshpkg = 0;
	J0x07:

	// End:0x71 [Loop If]
	if(__NFUN_150__(meshpkg, P.ChameleonMeshPkgs.Length))
	{
		NewMesh = Mesh(DynamicLoadObject(__NFUN_112__(__NFUN_112__(string(P.ChameleonMeshPkgs[meshpkg]), "."), MeshName), Class'Engine.Mesh', true));
		// End:0x67
		if(__NFUN_119__(NewMesh, none))
		{
			// [Explicit Break]
			goto J0x71;
		}
		__NFUN_165__(meshpkg);
		// [Loop Continue]
		goto J0x07;
	}
	J0x71:

	// End:0xC7
	if(__NFUN_114__(NewMesh, none))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't find mesh '", MeshName), "' in any ChameleonMeshPkgs for "), string(P)));
	}
	return NewMesh;
	return;
}
