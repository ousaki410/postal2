Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.HideChildWindow'
final function HideChildWindow()
{
	local @NULL Child;

	// End:0x16
	if(__NFUN_129__(Child.bWindowVisible))
	{
		return;
	}
	Child.bWindowVisible = false;
	// End:0x4D
	if(Child.bAcceptsHotKeys)
	{
		Root.RemoveHotkeyWindow(Child);
	}
	// End:0x98
	if(__NFUN_114__(LastChildWindow, Child))
	{
		LastChildWindow = Child.PrevSiblingWindow;
		// End:0x8E
		if(__NFUN_119__(LastChildWindow, none))
		{
			LastChildWindow.NextSiblingWindow = none;			
		}
		else
		{
			FirstChildWindow = none;
		}		
	}
	else
	{
		// End:0xE3
		if(__NFUN_114__(FirstChildWindow, Child))
		{
			FirstChildWindow = Child.NextSiblingWindow;
			// End:0xD9
			if(__NFUN_119__(FirstChildWindow, none))
			{
				FirstChildWindow.PrevSiblingWindow = none;				
			}
			else
			{
				LastChildWindow = none;
			}			
		}
		else
		{
			Window = FirstChildWindow;
			J0xEE:

			// End:0x165 [Loop If]
			if(__NFUN_119__(Window, none))
			{
				// End:0x14E
				if(__NFUN_114__(Window.NextSiblingWindow, Child))
				{
					Window.NextSiblingWindow = Child.NextSiblingWindow;
					Window.NextSiblingWindow.PrevSiblingWindow = Window;
					// [Explicit Break]
					goto J0x165;
				}
				Window = Window.NextSiblingWindow;
				// [Loop Continue]
				goto J0xEE;
			}
		}
	}
	J0x165:

	ActiveWindow = none;
	Window = LastChildWindow;
	J0x177:

	// End:0x1BB [Loop If]
	if(__NFUN_119__(Window, none))
	{
		// End:0x1A4
		if(__NFUN_129__(Window.bAlwaysOnTop))
		{
			ActiveWindow = Window;
			// [Explicit Break]
			goto J0x1BB;
		}
		Window = Window.PrevSiblingWindow;
		// [Loop Continue]
		goto J0x177;
	}
	J0x1BB:

	// End:0x1D1
	if(__NFUN_114__(ActiveWindow, none))
	{
		ActiveWindow = LastChildWindow;
	}
	return;
}
