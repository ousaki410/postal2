Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SunCorona.PostBeginPlay'
event PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	i = 0;
	J0x0D:

	// End:0x122 [Loop If]
	if(__NFUN_150__(i, Coronas.Length))
	{
		Coronas[i].Sun = __NFUN_278__(Class'FPSGame.RawActor');
		Coronas[i].Sun.bStasis = false;
		Coronas[i].Sun.Style = 0;
		Coronas[i].Sun.LightHue = 255;
		Coronas[i].Sun.LightSaturation = 255;
		Coronas[i].Sun.bCorona = true;
		Coronas[i].Sun.Skins[0] = Coronas[i].Texture;
		Coronas[i].Sun.SetDrawScale(Coronas[i].Size);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
