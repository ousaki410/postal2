Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.GameSinglePlayer.StoreChams'
function StoreChams()
{
	local @NULL Lev;

	Lev = GetPlayer().GetEntryLevel();
	// End:0x73
	foreach Lev.__NFUN_304__(Class'Engine.Actor', CheckMe)
	{
		// End:0x52
		if(__NFUN_119__(TextureLoader(CheckMe), none))
		{
			texl = TextureLoader(CheckMe);
			// End:0x72
			continue;
		}
		// End:0x72
		if(__NFUN_119__(MeshLoader(CheckMe), none))
		{
			mesher = MeshLoader(CheckMe);
		}		
	}	
	// End:0x15A
	if(__NFUN_130__(__NFUN_119__(texl, none), __NFUN_119__(mesher, none)))
	{
		texl.ClearArray();
		mesher.ClearArray();
		// End:0x159
		foreach __NFUN_313__(Class'BasePeople.PersonPawn', checkpawn)
		{
			texl.AddTexture(checkpawn.Skins[0]);
			mesher.AddMesh(checkpawn.Mesh);
			// End:0x158
			if(__NFUN_119__(checkpawn.myHead, none))
			{
				texl.AddTexture(checkpawn.myHead.Skins[0]);
				mesher.AddMesh(checkpawn.myHead.Mesh);
			}			
		}		
	}
	return;
}
