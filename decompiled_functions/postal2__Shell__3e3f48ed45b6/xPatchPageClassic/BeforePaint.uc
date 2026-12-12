Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	ClassicGameRadio.SetSize(RadioWidth, RadioHeight);
	ClassicGameRadio.WinLeft = RadioLeft;
	RegularGameRadio.SetSize(RadioWidth, RadioHeight);
	RegularGameRadio.WinLeft = RadioLeft;
	ClassicModeCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicModeCheckbox.WinLeft = ControlLeft;
	ClassicLoadCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicLoadCheckbox.WinLeft = ControlLeft;
	ClassicAnimsCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicAnimsCheckbox.WinLeft = ControlLeft;
	ClassicIconsCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicIconsCheckbox.WinLeft = ControlLeft;
	ClassicZombiesCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicZombiesCheckbox.WinLeft = ControlLeft;
	ClassicCarsCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicCarsCheckbox.WinLeft = ControlLeft;
	ClassicDudeCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicDudeCheckbox.WinLeft = ControlLeft;
	MeleeBloodCheckbox.SetSize(CheckWidth, ControlHeight);
	MeleeBloodCheckbox.WinLeft = ControlLeft;
	// End:0x233
	if(__NFUN_119__(NoAWWeaponsCheckbox, none))
	{
		NoAWWeaponsCheckbox.SetSize(CheckWidth, ControlHeight);
		NoAWWeaponsCheckbox.WinLeft = ControlLeft;
	}
	// End:0x26B
	if(__NFUN_119__(AllowExceptionsCheckbox, none))
	{
		AllowExceptionsCheckbox.SetSize(CheckWidth, ControlHeight);
		AllowExceptionsCheckbox.WinLeft = ControlLeft;
	}
	// End:0x2A3
	if(__NFUN_119__(ClassicHandsCheckbox, none))
	{
		ClassicHandsCheckbox.SetSize(CheckWidth, ControlHeight);
		ClassicHandsCheckbox.WinLeft = ControlLeft;
	}
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(ControlWidth, float(2))), float(2));
	UpdateSizes();
	return;
}
