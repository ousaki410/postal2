Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuRosterCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	RadioWidth = __NFUN_171__(WinWidth, 0.8000000);
	RadioLeft = __NFUN_171__(WinWidth, 0.1000000);
	MapRosterRadio.SetSize(RadioWidth, RadioHeight);
	MapRosterRadio.WinLeft = RadioLeft;
	PickRosterRadio.SetSize(RadioWidth, RadioHeight);
	PickRosterRadio.WinLeft = RadioLeft;
	C.__NFUN_464__(RosterText, W, H);
	RosterLabel.SetSize(W, LabelHeight);
	RosterLabel.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, RosterLabel.WinWidth), float(2));
	RosterCombo.SetSize(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(20)), ComboHeight);
	RosterCombo.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, RosterCombo.WinWidth), float(2));
	RosterCombo.EditBoxWidth = RosterCombo.WinWidth;
	W2 = RosterCombo.WinWidth;
	RosterBanner.SetSize(W2, __NFUN_172__(W2, float(2)));
	RosterBanner.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, RosterBanner.WinWidth), float(2));
	C.Font = Root.Fonts[RosterDescription.Font];
	C.__NFUN_464__("TEST", W, H);
	// End:0x23E
	if(__NFUN_176__(Root.WinHeight, float(599)))
	{
		RosterDescription.SetSize(W2, __NFUN_171__(H, float(6)));		
	}
	else
	{
		RosterDescription.SetSize(W2, __NFUN_171__(H, float(11)));
	}
	RosterDescription.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, RosterDescription.WinWidth), float(2));
	RosterDescription.WinTop = __NFUN_174__(__NFUN_174__(RosterBanner.WinTop, RosterBanner.WinHeight), float(10));
	return;
}
