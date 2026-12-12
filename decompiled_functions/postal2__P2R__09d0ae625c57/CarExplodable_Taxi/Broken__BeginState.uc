Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.CarExplodable_Taxi.Broken.BeginState'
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
