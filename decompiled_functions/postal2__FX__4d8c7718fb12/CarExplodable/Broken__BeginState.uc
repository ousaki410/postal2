Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.CarExplodable.Broken.BeginState'
function BeginState()
{
	local @NULL tfe;

	// End:0x74
	if(__NFUN_119__(BrokenStaticMesh, none))
	{
		SetDrawType(8);
		SetStaticMesh(BrokenStaticMesh);
		// End:0x4F
		if(__NFUN_119__(DamageSkin, none))
		{
			// End:0x42
			if(__NFUN_150__(Skins.Length, 1))
			{
				Skins.Insert(Skins.Length, 1);
			}
			Skins[0] = DamageSkin;
		}
		tfe = __NFUN_278__(Class'FX.TrailingFireEmitter',,, Location);
		tfe.__NFUN_298__(self);		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
