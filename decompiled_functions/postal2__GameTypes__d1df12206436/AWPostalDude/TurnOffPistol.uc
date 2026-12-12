Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.TurnOffPistol'
function TurnOffPistol()
{
	local @NULL GunbeltPistol;

	GunbeltPistol = Boltons[GUNBELT_INDEX].part;
	// End:0x8D
	if(__NFUN_119__(GunbeltPistol, none))
	{
		// End:0x56
		if(__NFUN_132__(__NFUN_119__(GunbeltPistol.StaticMesh, ExpectedGunbeltMesh), __NFUN_129__(P2Player(Controller).DudeIsCop())))
		{
			return;
		}
		// End:0x77
		if(__NFUN_114__(VisiblePistolTex, none))
		{
			VisiblePistolTex = GunbeltPistol.Skins[1];
		}
		GunbeltPistol.Skins[1] = InvisiblePistolTex;
	}
	return;
}
