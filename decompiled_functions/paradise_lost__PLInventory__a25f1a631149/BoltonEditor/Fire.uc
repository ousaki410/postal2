Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BoltonEditor.Fire'
simulated function Fire()
{
	local float f;

	// End:0x45
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Bolton, none), __NFUN_151__(Bolton.Skins.Length, 0)), __NFUN_119__(DefaultTexture, none)))
	{
		Bolton.Skins[0] = DefaultTexture;
	}
	StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
	EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, Vector(Instigator.GetViewRotation())));
	Bolton = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0xF2
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Bolton, none), __NFUN_151__(Bolton.Skins.Length, 0)), __NFUN_119__(SelectedTexture, none)))
	{
		Bolton.Skins[0] = SelectedTexture;
	}
	return;
}
