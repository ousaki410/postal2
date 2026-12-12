Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.GetDesiredDimensions'
function GetDesiredDimensions()
{
	local float W;

	MaxW = 0.0000000;
	MaxH = 0.0000000;
	Child = LastChildWindow;
	J0x21:

	// End:0x90 [Loop If]
	if(__NFUN_119__(Child, none))
	{
		Child.GetDesiredDimensions(tW, tH);
		// End:0x5F
		if(__NFUN_177__(tW, MaxW))
		{
			MaxW = tW;
		}
		// End:0x79
		if(__NFUN_177__(tH, MaxH))
		{
			MaxH = tH;
		}
		Child = Child.PrevSiblingWindow;
		// [Loop Continue]
		goto J0x21;
	}
	W = MaxW;
	H = MaxH;
	return;
}
