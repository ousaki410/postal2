Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.Created'
function Created()
{
	local float MouseX;

	// End:0x1D
	if(__NFUN_129__(GetLevel().IsDemoBuild()))
	{
		OptionUnavailableInDemoHelpText = "";
	}
	super(UWindowWindow).Created();
	ItemMaxWidth = __NFUN_175__(__NFUN_175__(__NFUN_175__(GetMenuWidth(), BorderLeft), BorderRight), __NFUN_171__(ItemBorder, float(2)));
	TitleFont = 7;
	TitleAlign = 0;
	ItemFont = 6;
	ItemAlign = 0;
	CreateMenuContents();
	HintItem = AddHelpItem();
	// End:0x9C
	if(__NFUN_180__(MenuHeight, float(0)))
	{
		MenuHeight = __NFUN_174__(GetNextItemPosY(), BorderBottom);
	}
	// End:0xF9
	if(__NFUN_119__(HintItem, none))
	{
		HintExtra = __NFUN_175__(__NFUN_174__(HintItem.WinTop, HintItem.WinHeight), MenuHeight);
		// End:0xEE
		if(__NFUN_177__(HintExtra, float(0)))
		{
			__NFUN_184__(MenuHeight, HintExtra);			
		}
		else
		{
			HintExtra = 0.0000000;
		}
	}
	SetSize(GetMenuWidth(), GetMenuHeight());
	// End:0x15F
	if(Root.bUsingJoystick)
	{
		i = 0;
		J0x124:

		// End:0x149 [Loop If]
		if(__NFUN_119__(ShellWrappedTextControl(MenuItems[i].Window), none))
		{
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x124;
		}
		SnapCursorTo(MenuItems[i].Window);
	}
	return;
}
