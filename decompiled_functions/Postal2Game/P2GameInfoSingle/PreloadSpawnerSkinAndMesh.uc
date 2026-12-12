Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PreloadSpawnerSkinAndMesh'
function PreloadSpawnerSkinAndMesh()
{
	local @NULL CheckA;

	// End:0xB2
	if(__NFUN_119__(CheckA, none))
	{
		// End:0x6C
		if(__NFUN_130__(__NFUN_151__(CheckA.Skins.Length, 0), __NFUN_119__(CheckA.Skins[0], none)))
		{
			i = SpawnerMaterials.Length;
			SpawnerMaterials.Insert(i, 1);
			SpawnerMaterials[i] = CheckA.Skins[0];
		}
		// End:0xB2
		if(__NFUN_119__(CheckA.Mesh, none))
		{
			i = SpawnerMeshes.Length;
			SpawnerMeshes.Insert(i, 1);
			SpawnerMeshes[i] = CheckA.Mesh;
		}
	}
	return;
}
