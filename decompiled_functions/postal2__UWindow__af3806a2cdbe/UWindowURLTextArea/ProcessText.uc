Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowURLTextArea.ProcessText'
function ProcessText()
{
	local @NULL C;

	i = __NFUN_126__(Text, "http://");
	j = __NFUN_126__(Text, "www.");
	// End:0x5E
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	j = __NFUN_126__(Text, "postal2://");
	// End:0xBE
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	j = __NFUN_126__(Text, "ftp://");
	// End:0x11A
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	j = __NFUN_126__(Text, "ftp.");
	// End:0x174
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	j = __NFUN_126__(Text, "telnet://");
	// End:0x1D3
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	j = __NFUN_126__(Text, "gopher://");
	// End:0x232
	if(__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1)))
	{
		i = __NFUN_250__(i, j);		
	}
	else
	{
		i = __NFUN_249__(i, j);
	}
	bLink = 0;
	// End:0x271
	if(__NFUN_154__(i, -1))
	{
		NextBlock = Text;
		Text = "";		
	}
	else
	{
		// End:0x2E0
		if(__NFUN_154__(i, 0))
		{
			bLink = 1;
			i = __NFUN_126__(Text, " ");
			// End:0x2B9
			if(__NFUN_154__(i, -1))
			{
				NextBlock = Text;
				Text = "";				
			}
			else
			{
				NextBlock = __NFUN_128__(Text, i);
				Text = __NFUN_127__(Text, i);
			}			
		}
		else
		{
			NextBlock = __NFUN_128__(Text, i);
			Text = __NFUN_127__(Text, i);
		}
	}
	TextAreaTextSize(C, NextBlock, W, H);
	return;
}
