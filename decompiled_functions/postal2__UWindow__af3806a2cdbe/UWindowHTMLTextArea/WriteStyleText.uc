Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.WriteStyleText'
function WriteStyleText()
{
	local @NULL CurrentStyle;

	Pad = "0000";
	temp = string(CharCount);
	Output = __NFUN_112__(__NFUN_128__(Pad, __NFUN_147__(4, __NFUN_125__(temp))), temp);
	temp = string(__NFUN_125__(CurrentStyle.LinkDestination));
	Output = __NFUN_112__(__NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(4, __NFUN_125__(temp)))), temp), CurrentStyle.LinkDestination);
	temp = string(CurrentStyle.TextColor.R);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	temp = string(CurrentStyle.TextColor.G);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	temp = string(CurrentStyle.TextColor.B);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	temp = string(CurrentStyle.BGColor.R);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	temp = string(CurrentStyle.BGColor.G);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	temp = string(CurrentStyle.BGColor.B);
	Output = __NFUN_112__(__NFUN_112__(Output, __NFUN_128__(Pad, __NFUN_147__(3, __NFUN_125__(temp)))), temp);
	// End:0x20D
	if(CurrentStyle.bCenter)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x23E
	if(CurrentStyle.bLink)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x26F
	if(CurrentStyle.bUnderline)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x2A0
	if(CurrentStyle.bNoBR)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x2D1
	if(CurrentStyle.bHeading)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x302
	if(CurrentStyle.bBold)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	// End:0x333
	if(CurrentStyle.bBlink)
	{
		Output = __NFUN_112__(Output, "T");		
	}
	else
	{
		Output = __NFUN_112__(Output, "F");
	}
	return Output;
	return;
}
