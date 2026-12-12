Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuBase.CreateMenuContents'
function CreateMenuContents()
{
	local string CountryCode;

	CountryCode = P2RootWindow(Root).GetCountryCode();
	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_122__(CountryCode, "RU"), __NFUN_122__(CountryCode, "ZH")), __NFUN_122__(CountryCode, "PL")))
	{
		HasLocalizedAudio = true;
	}
	// End:0x78
	if(__NFUN_130__(__NFUN_123__(CountryCode, "US"), __NFUN_123__(CountryCode, "None")))
	{
		IsLocalized = true;
	}
	bParadiseLost = ShellRootWindow(Root).IsParadiseLost();
	super(ShellMenuCW).CreateMenuContents();
	// End:0xC6
	if(__NFUN_114__(Class, Class'Shell.xPatchMenuBase'))
	{
		BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	}
	return;
}
