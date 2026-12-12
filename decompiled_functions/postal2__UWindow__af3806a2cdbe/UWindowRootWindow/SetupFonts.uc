Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.SetupFonts'
function SetupFonts()
{
	// End:0x1DA
	if(__NFUN_180__(GUIScale, float(2)))
	{
		Fonts[0] = Font(DynamicLoadObject("UWindowFonts.Tahoma20", Class'Engine.Font'));
		Fonts[1] = Font(DynamicLoadObject("UWindowFonts.TahomaB20", Class'Engine.Font'));
		Fonts[2] = Font(DynamicLoadObject("UWindowFonts.Tahoma30", Class'Engine.Font'));
		Fonts[3] = Font(DynamicLoadObject("UWindowFonts.TahomaB30", Class'Engine.Font'));
		Fonts[4] = Font(DynamicLoadObject("P2Fonts.Fancy24", Class'Engine.Font'));
		Fonts[5] = Font(DynamicLoadObject("P2Fonts.Fancy30", Class'Engine.Font'));
		Fonts[6] = Font(DynamicLoadObject("P2Fonts.Fancy38", Class'Engine.Font'));
		Fonts[7] = Font(DynamicLoadObject("P2Fonts.Fancy48", Class'Engine.Font'));
		Fonts[8] = Font(DynamicLoadObject("UWindowFonts.Tahoma20", Class'Engine.Font'));
		Fonts[9] = Font(DynamicLoadObject("UWindowFonts.TahomaB20", Class'Engine.Font'));		
	}
	else
	{
		Fonts[0] = Font(DynamicLoadObject("UWindowFonts.Tahoma10", Class'Engine.Font'));
		Fonts[1] = Font(DynamicLoadObject("UWindowFonts.TahomaB10", Class'Engine.Font'));
		Fonts[2] = Font(DynamicLoadObject("UWindowFonts.Tahoma20", Class'Engine.Font'));
		Fonts[3] = Font(DynamicLoadObject("UWindowFonts.TahomaB20", Class'Engine.Font'));
		Fonts[4] = Font(DynamicLoadObject("P2Fonts.Fancy15", Class'Engine.Font'));
		Fonts[5] = Font(DynamicLoadObject("P2Fonts.Fancy19", Class'Engine.Font'));
		Fonts[6] = Font(DynamicLoadObject("P2Fonts.Fancy24", Class'Engine.Font'));
		Fonts[7] = Font(DynamicLoadObject("P2Fonts.Fancy30", Class'Engine.Font'));
		Fonts[8] = Font(DynamicLoadObject("UWindowFonts.Tahoma10", Class'Engine.Font'));
		Fonts[9] = Font(DynamicLoadObject("UWindowFonts.TahomaB10", Class'Engine.Font'));
	}
	return;
}
