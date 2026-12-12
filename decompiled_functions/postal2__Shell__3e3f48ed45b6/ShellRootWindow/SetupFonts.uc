Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.SetupFonts'
function SetupFonts()
{
	// End:0x1B3
	if(__NFUN_180__(GUIScale, float(2)))
	{
		Fonts[8] = Font(DynamicLoadObject("P2Fonts.Plain19", Class'Engine.Font'));
		Fonts[9] = Font(DynamicLoadObject("P2Fonts.Plain20", Class'Engine.Font'));
		Fonts[0] = Font(DynamicLoadObject("P2Fonts.Plain24", Class'Engine.Font'));
		Fonts[1] = Font(DynamicLoadObject("P2Fonts.Plain30", Class'Engine.Font'));
		Fonts[2] = Font(DynamicLoadObject("P2Fonts.Plain38", Class'Engine.Font'));
		Fonts[3] = Font(DynamicLoadObject("P2Fonts.Plain48", Class'Engine.Font'));
		Fonts[4] = Font(DynamicLoadObject("P2Fonts.Fancy24", Class'Engine.Font'));
		Fonts[5] = Font(DynamicLoadObject("P2Fonts.Fancy30", Class'Engine.Font'));
		Fonts[6] = Font(DynamicLoadObject("P2Fonts.Fancy38", Class'Engine.Font'));
		Fonts[7] = Font(DynamicLoadObject("P2Fonts.Fancy48", Class'Engine.Font'));		
	}
	else
	{
		Fonts[8] = Font(DynamicLoadObject("P2SmallFonts.Plain10", Class'Engine.Font'));
		Fonts[9] = Font(DynamicLoadObject("P2SmallFonts.Bold12", Class'Engine.Font'));
		Fonts[0] = Font(DynamicLoadObject("P2Fonts.Plain15", Class'Engine.Font'));
		Fonts[1] = Font(DynamicLoadObject("P2Fonts.Plain19", Class'Engine.Font'));
		Fonts[2] = Font(DynamicLoadObject("P2Fonts.Plain24", Class'Engine.Font'));
		Fonts[3] = Font(DynamicLoadObject("P2Fonts.Plain30", Class'Engine.Font'));
		Fonts[4] = Font(DynamicLoadObject("P2Fonts.Fancy15", Class'Engine.Font'));
		Fonts[5] = Font(DynamicLoadObject("P2Fonts.Fancy19", Class'Engine.Font'));
		Fonts[6] = Font(DynamicLoadObject("P2Fonts.Fancy24", Class'Engine.Font'));
		Fonts[7] = Font(DynamicLoadObject("P2Fonts.Fancy30", Class'Engine.Font'));
	}
	return;
}
