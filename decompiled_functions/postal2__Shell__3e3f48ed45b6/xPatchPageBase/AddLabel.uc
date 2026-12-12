Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageBase.AddLabel'
function AddLabel()
{
	local string strText;

	// End:0x66
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_180__(nControlLeft, float(0)), __NFUN_180__(nControlOffset, float(0))), __NFUN_180__(nControlWidth, float(0))), __NFUN_180__(nControlHeight, float(0))))
	{
		nControlLeft = ControlLeft;
		nControlOffset = ControlOffset;
		nControlWidth = ControlWidth;
		nControlHeight = ControlHeight;
	}
	ctl = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', nControlLeft, nControlOffset, nControlWidth, nControlHeight));
	ctl.SetText(strText);
	ctl.SetFont(Font);
	ctl.bActive = false;
	__NFUN_184__(ControlOffset, ControlHeight);
	return ctl;
	return;
}
