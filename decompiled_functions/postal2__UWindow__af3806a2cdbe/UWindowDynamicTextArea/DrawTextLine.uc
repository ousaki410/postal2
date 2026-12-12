Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.DrawTextLine'
function DrawTextLine()
{
	local @NULL C;

	// End:0x8C
	if(bHCenter)
	{
		TextAreaTextSize(C, L.Text, W, H);
		// End:0x6D
		if(VertSB.bWindowVisible)
		{
			X = float(int(__NFUN_172__(__NFUN_175__(__NFUN_175__(WinWidth, VertSB.WinWidth), W), float(2))));			
		}
		else
		{
			X = float(int(__NFUN_172__(__NFUN_175__(WinWidth, W), float(2))));
		}		
	}
	else
	{
		X = 2.0000000;
	}
	TextAreaClipText(C, X, Y, L.Text);
	return DefaultTextHeight;
	return;
}
