Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.ProcessServerTravel'
function ProcessServerTravel()
{
	local string URL;

	EndLogging("mapchange");
	__NFUN_231__(__NFUN_168__("ProcessServerTravel:", URL));
	// End:0xD6
	foreach __NFUN_313__(Class'Engine.PlayerController', P)
	{
		// End:0x78
		if(__NFUN_119__(NetConnection(P.Player), none))
		{
			P.ClientTravel(URL, 2, bItems);
			// End:0xD5
			continue;
		}
		LocalPlayer = P;
		P.PreClientTravel();
		// End:0xD5
		if(__NFUN_119__(P.Player, none))
		{
			P.Player.InteractionMaster.BaseMenu.SetLoadingTexture(URL);
		}		
	}	
	// End:0x17F
	if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_ListenServer)), __NFUN_119__(LocalPlayer, none)))
	{
		Level.NextURL = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(Level.NextURL, "?Team="), LocalPlayer.GetDefaultURL("Team")), "?Name="), LocalPlayer.GetDefaultURL("Name")), "?Class="), LocalPlayer.GetDefaultURL("Class"));
	}
	// End:0x1C7
	if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_155__(int(Level.NetMode), int(NM_ListenServer))))
	{
		Level.NextSwitchCountdown = 0.0000000;
	}
	return;
}
