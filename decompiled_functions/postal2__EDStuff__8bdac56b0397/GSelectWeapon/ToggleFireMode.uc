Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GSelectWeapon.ToggleFireMode'
simulated function ToggleFireMode()
{
	local byte GlockMode;

	// End:0x50
	if(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none))
	{
		GlockMode = P2GameInfoSingle(Level.Game).xManager.iGlockMode;		
	}
	else
	{
		GlockMode = 2;
	}
	TurnOffHint();
	// End:0x9F
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		super.ToggleFireMode();		
	}
	else
	{
		switch(FireMode)
		{
			// End:0xCE
			case 0:
				// End:0xC3
				if(__NFUN_154__(int(GlockMode), 1))
				{
					FireMode = 2;					
				}
				else
				{
					FireMode = 1;
				}
				// End:0x109
				break;
			// End:0xF6
			case 1:
				// End:0xEB
				if(__NFUN_154__(int(GlockMode), 0))
				{
					FireMode = 0;					
				}
				else
				{
					FireMode = 2;
				}
				// End:0x109
				break;
			// End:0x106
			case 2:
				FireMode = 0;
				// End:0x109
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	return;
}
