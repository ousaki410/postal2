Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuTeamsCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	RadioWidth = __NFUN_171__(WinWidth, 0.8000000);
	RadioLeft = __NFUN_171__(WinWidth, 0.1000000);
	RandomTeamsRadio.SetSize(RadioWidth, RadioHeight);
	RandomTeamsRadio.WinLeft = RadioLeft;
	MapTeamsRadio.SetSize(RadioWidth, RadioHeight);
	MapTeamsRadio.WinLeft = RadioLeft;
	PickTeamsRadio.SetSize(RadioWidth, RadioHeight);
	PickTeamsRadio.WinLeft = RadioLeft;
	C.Font = Root.Fonts[T1Label.Font];
	C.__NFUN_464__(T1Text, W, H);
	T1Label.SetSize(W, LabelHeight);
	T1Label.WinLeft = __NFUN_172__(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), W), float(2));
	C.__NFUN_464__(T2Text, W, H);
	T2Label.SetSize(W, LabelHeight);
	T2Label.WinLeft = __NFUN_172__(__NFUN_175__(__NFUN_174__(WinWidth, __NFUN_172__(WinWidth, float(2))), W), float(2));
	T1Combo.SetSize(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(20)), ComboHeight);
	T1Combo.WinLeft = 10.0000000;
	T1Combo.EditBoxWidth = T1Combo.WinWidth;
	T2Combo.SetSize(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(20)), ComboHeight);
	T2Combo.WinLeft = __NFUN_174__(__NFUN_172__(WinWidth, float(2)), float(10));
	T2Combo.EditBoxWidth = T2Combo.WinWidth;
	W2 = __NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(20));
	T1Banner.SetSize(W2, __NFUN_172__(W2, float(2)));
	T1Banner.WinLeft = 10.0000000;
	T2Banner.SetSize(W2, __NFUN_172__(W2, float(2)));
	T2Banner.WinLeft = __NFUN_174__(__NFUN_172__(WinWidth, float(2)), float(10));
	C.Font = Root.Fonts[T1Description.Font];
	C.__NFUN_464__("TEST", W, H);
	// End:0x36E
	if(__NFUN_176__(Root.WinHeight, float(599)))
	{
		T1Description.SetSize(W2, __NFUN_171__(H, float(4)));		
	}
	else
	{
		T1Description.SetSize(W2, __NFUN_171__(H, float(8)));
	}
	T1Description.WinLeft = 10.0000000;
	T1Description.WinTop = __NFUN_174__(__NFUN_174__(T1Banner.WinTop, T1Banner.WinHeight), float(10));
	C.Font = Root.Fonts[T2Description.Font];
	C.__NFUN_464__("TEST", W, H);
	// End:0x458
	if(__NFUN_176__(Root.WinHeight, float(599)))
	{
		T2Description.SetSize(W2, __NFUN_171__(H, float(4)));		
	}
	else
	{
		T2Description.SetSize(W2, __NFUN_171__(H, float(8)));
	}
	T2Description.WinLeft = __NFUN_174__(__NFUN_172__(WinWidth, float(2)), float(10));
	T2Description.WinTop = __NFUN_174__(__NFUN_174__(T2Banner.WinTop, T2Banner.WinHeight), float(10));
	return;
}
