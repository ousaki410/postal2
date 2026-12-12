Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.ShowChildWindow'
final function ShowChildWindow()
{
	local @NULL Child;

	// End:0x1F
	if(__NFUN_129__(Child.bTransient))
	{
		ActiveWindow = Child;
	}
	// End:0x33
	if(Child.bWindowVisible)
	{
		return;
	}
	Child.bWindowVisible = true;
	// End:0x6A
	if(Child.bAcceptsHotKeys)
	{
		Root.AddHotkeyWindow(Child);
	}
	// End:0xFD
	if(bAtBack)
	{
		// End:0xB7
		if(__NFUN_114__(FirstChildWindow, none))
		{
			Child.NextSiblingWindow = none;
			Child.PrevSiblingWindow = none;
			LastChildWindow = Child;
			FirstChildWindow = Child;			
		}
		else
		{
			FirstChildWindow.PrevSiblingWindow = Child;
			Child.NextSiblingWindow = FirstChildWindow;
			Child.PrevSiblingWindow = none;
			FirstChildWindow = Child;
		}		
	}
	else
	{
		W = LastChildWindow;
		J0x108:

		// End:0x274 [Loop If]
		if(true)
		{
			// End:0x25D
			if(__NFUN_132__(__NFUN_132__(Child.bAlwaysOnTop, __NFUN_114__(W, none)), __NFUN_129__(W.bAlwaysOnTop)))
			{
				// End:0x1D6
				if(__NFUN_114__(W, none))
				{
					// End:0x190
					if(__NFUN_114__(LastChildWindow, none))
					{
						Child.NextSiblingWindow = none;
						Child.PrevSiblingWindow = none;
						LastChildWindow = Child;
						FirstChildWindow = Child;						
					}
					else
					{
						Child.NextSiblingWindow = FirstChildWindow;
						Child.PrevSiblingWindow = none;
						FirstChildWindow.PrevSiblingWindow = Child;
						FirstChildWindow = Child;
					}					
				}
				else
				{
					Child.NextSiblingWindow = W.NextSiblingWindow;
					Child.PrevSiblingWindow = W;
					// End:0x23B
					if(__NFUN_119__(W.NextSiblingWindow, none))
					{
						W.NextSiblingWindow.PrevSiblingWindow = Child;						
					}
					else
					{
						LastChildWindow = Child;
					}
					W.NextSiblingWindow = Child;
				}
				// [Explicit Break]
				goto J0x274;
			}
			W = W.PrevSiblingWindow;
			// [Loop Continue]
			goto J0x108;
		}
	}
	J0x274:

	return;
}
