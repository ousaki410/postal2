Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxCW.SetupMessageBoxClient'
function SetupMessageBoxClient()
{
	local string InMessage;

	P = UWindowMessageBox(ParentWindow);
	MessageArea.Message = InMessage;
	Buttons = InButtons;
	EnterResult = InEnterResult;
	switch(Buttons)
	{
		// End:0x2F8
		case 3:
			CancelButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW)), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			CancelButton.SetText(CancelText);
			CancelButton.WinHeight = MB_ButtonHeight;
			CancelButton.SetFont(0);
			// End:0xF3
			if(__NFUN_154__(int(EnterResult), int(4)))
			{
				DefaultButton = CancelButton;
				CancelButton.SetText(__NFUN_168__(CancelText, DefaultKeyText));
			}
			// End:0x127
			if(__NFUN_154__(int(P.Result), int(4)))
			{
				CancelButton.SetText(__NFUN_168__(CancelText, CancelKeyText));
			}
			NoButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2))), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			NoButton.SetText(NoText);
			NoButton.WinHeight = MB_ButtonHeight;
			// End:0x1CA
			if(__NFUN_154__(int(EnterResult), int(2)))
			{
				DefaultButton = NoButton;
				NoButton.SetText(__NFUN_168__(NoText, DefaultKeyText));
			}
			NoButton.SetFont(0);
			// End:0x20E
			if(__NFUN_154__(int(P.Result), int(2)))
			{
				NoButton.SetText(__NFUN_168__(NoText, CancelKeyText));
			}
			YesButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(3))), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			YesButton.SetText(YesText);
			YesButton.WinHeight = MB_ButtonHeight;
			// End:0x2B1
			if(__NFUN_154__(int(EnterResult), int(1)))
			{
				DefaultButton = YesButton;
				YesButton.SetText(__NFUN_168__(YesText, DefaultKeyText));
			}
			// End:0x2E5
			if(__NFUN_154__(int(P.Result), int(1)))
			{
				YesButton.SetText(__NFUN_168__(YesText, CancelKeyText));
			}
			YesButton.SetFont(0);
			// End:0x784
			break;
		// End:0x4C8
		case 0:
			NoButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW)), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			NoButton.SetText(NoText);
			NoButton.WinHeight = MB_ButtonHeight;
			// End:0x39A
			if(__NFUN_154__(int(EnterResult), int(2)))
			{
				DefaultButton = NoButton;
				NoButton.SetText(__NFUN_168__(NoText, DefaultKeyText));
			}
			// End:0x3CE
			if(__NFUN_154__(int(P.Result), int(2)))
			{
				NoButton.SetText(__NFUN_168__(NoText, CancelKeyText));
			}
			NoButton.SetFont(0);
			YesButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2))), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			YesButton.SetText(YesText);
			YesButton.WinHeight = MB_ButtonHeight;
			// End:0x481
			if(__NFUN_154__(int(EnterResult), int(1)))
			{
				DefaultButton = YesButton;
				YesButton.SetText(__NFUN_168__(YesText, DefaultKeyText));
			}
			// End:0x4B5
			if(__NFUN_154__(int(P.Result), int(1)))
			{
				YesButton.SetText(__NFUN_168__(YesText, CancelKeyText));
			}
			YesButton.SetFont(0);
			// End:0x784
			break;
		// End:0x698
		case 1:
			CancelButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW)), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			CancelButton.SetText(CancelText);
			CancelButton.WinHeight = MB_ButtonHeight;
			// End:0x56A
			if(__NFUN_154__(int(EnterResult), int(4)))
			{
				DefaultButton = CancelButton;
				CancelButton.SetText(__NFUN_168__(CancelText, DefaultKeyText));
			}
			// End:0x59E
			if(__NFUN_154__(int(P.Result), int(4)))
			{
				CancelButton.SetText(__NFUN_168__(CancelText, CancelKeyText));
			}
			CancelButton.SetFont(0);
			OKButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2))), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			OKButton.SetText(OKText);
			OKButton.WinHeight = MB_ButtonHeight;
			// End:0x651
			if(__NFUN_154__(int(EnterResult), int(3)))
			{
				DefaultButton = OKButton;
				OKButton.SetText(__NFUN_168__(OKText, DefaultKeyText));
			}
			// End:0x685
			if(__NFUN_154__(int(P.Result), int(3)))
			{
				OKButton.SetText(__NFUN_168__(OKText, CancelKeyText));
			}
			OKButton.SetFont(0);
			// End:0x784
			break;
		// End:0x781
		case 2:
			OKButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW)), __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom), MB_ButtonWidth, MB_ButtonHeight));
			OKButton.SetText(OKText);
			OKButton.WinHeight = MB_ButtonHeight;
			// End:0x73A
			if(__NFUN_154__(int(EnterResult), int(3)))
			{
				DefaultButton = OKButton;
				OKButton.SetText(__NFUN_168__(OKText, DefaultKeyText));
			}
			// End:0x76E
			if(__NFUN_154__(int(P.Result), int(3)))
			{
				OKButton.SetText(__NFUN_168__(OKText, CancelKeyText));
			}
			OKButton.SetFont(0);
			// End:0x784
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x79F
	if(__NFUN_119__(DefaultButton, none))
	{
		DefaultButton.SetFont(1);
	}
	// End:0x903
	if(Root.bUsingJoystick)
	{
		// End:0x7CA
		if(__NFUN_119__(DefaultButton, none))
		{
			UseButton = DefaultButton;			
		}
		else
		{
			// End:0x7E3
			if(__NFUN_119__(OKButton, none))
			{
				UseButton = OKButton;				
			}
			else
			{
				// End:0x7FC
				if(__NFUN_119__(YesButton, none))
				{
					UseButton = YesButton;					
				}
				else
				{
					// End:0x815
					if(__NFUN_119__(CancelButton, none))
					{
						UseButton = CancelButton;						
					}
					else
					{
						// End:0x82E
						if(__NFUN_119__(NoButton, none))
						{
							UseButton = NoButton;							
						}
						else
						{
							__NFUN_232__("NO BUTTON FOUND TO PUT MOUSE CURSOR ON!!!");
						}
					}
				}
			}
		}
		// End:0x903
		if(__NFUN_119__(UseButton, none))
		{
			MouseX = __NFUN_172__(Root.RealWidth, float(2));
			MouseY = __NFUN_172__(Root.RealHeight, float(2));
			IntMouseX = int(MouseX);
			IntMouseY = int(MouseY);
			Root.MoveMouse(MouseX, MouseY);
			// End:0x903
			if(PlatformIsWindows())
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
			}
		}
	}
	return;
}
