Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPageControl.GetDesiredDimensions'
function GetDesiredDimensions()
{
	local float W;

	MaxW = 0.0000000;
	MaxH = 0.0000000;
	i = UWindowPageControlPage(Items.Next);
	J0x2F:

	// End:0xC0 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x70
		if(__NFUN_119__(i.Page, none))
		{
			i.Page.GetDesiredDimensions(tW, tH);
		}
		// End:0x8A
		if(__NFUN_177__(tW, MaxW))
		{
			MaxW = tW;
		}
		// End:0xA4
		if(__NFUN_177__(tH, MaxH))
		{
			MaxH = tH;
		}
		i = UWindowPageControlPage(i.Next);
		// [Loop Continue]
		goto J0x2F;
	}
	W = MaxW;
	H = __NFUN_174__(MaxH, TabArea.WinHeight);
	return;
}
