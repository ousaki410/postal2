Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	MyFont = FontInfo(__NFUN_278__(Class<Actor>(DynamicLoadObject(FontInfoClass, Class'Core.Class'))));
	MyButtons = FPSButtonInfo(__NFUN_278__(Class<Actor>(DynamicLoadObject(ButtonInfoClass, Class'Core.Class'))));
	// End:0x67
	if(__NFUN_119__(MyFont, none))
	{
		MyFont.myHUD = self;
	}
	// End:0x82
	if(__NFUN_119__(MyButtons, none))
	{
		MyButtons.myHUD = self;
	}
	// End:0xB4
	if(__NFUN_130__(__NFUN_129__(bSteamDeckInit), PlatformIsSteamDeck()))
	{
		MyButtons.SetJoystickType(6);
		bSteamDeckInit = true;
		__NFUN_536__();
	}
	return;
}
