Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PreloadSpawnerAssets'
function PreloadSpawnerAssets()
{
	local @NULL CheckS;

	// End:0xA1
	if(__NFUN_119__(PawnSpawner(CheckS), none))
	{
		// End:0xA1
		if(__NFUN_258__(CheckS.SpawnClass, Class'Postal2Game.P2MoCapPawn'))
		{
			p2m = P2MoCapPawn(__NFUN_278__(CheckS.SpawnClass,,, CheckS.Location,, CheckS.SpawnSkin));
			// End:0xA1
			if(__NFUN_119__(p2m, none))
			{
				PreloadSpawnerSkinAndMesh(p2m);
				PreloadSpawnerSkinAndMesh(p2m.myHead);
				p2m.__NFUN_279__();
				p2m = none;
			}
		}
	}
	return;
}
