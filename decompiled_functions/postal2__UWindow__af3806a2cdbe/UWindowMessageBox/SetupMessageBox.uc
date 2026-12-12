Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBox.SetupMessageBox'
function SetupMessageBox()
{
	local string Title;

	WindowTitle = Title;
	Result = InESCResult;
	UWindowMessageBoxCW(ClientArea).SetupMessageBoxClient(Message, Buttons, InEnterResult);
	// End:0x104
	if(__NFUN_151__(InTimeOut, 0))
	{
		switch(InESCResult)
		{
			// End:0x53
			case 0:
				// End:0xDA
				break;
			// End:0x74
			case 1:
				TimerButton = UWindowMessageBoxCW(ClientArea).YesButton;
				// End:0xDA
				break;
			// End:0x95
			case 2:
				TimerButton = UWindowMessageBoxCW(ClientArea).NoButton;
				// End:0xDA
				break;
			// End:0xB6
			case 3:
				TimerButton = UWindowMessageBoxCW(ClientArea).OKButton;
				// End:0xDA
				break;
			// End:0xD7
			case 4:
				TimerButton = UWindowMessageBoxCW(ClientArea).CancelButton;
				// End:0xDA
				break;
			// End:0xFFFF
			default:
				break;
		}
		// End:0x104
		if(__NFUN_119__(TimerButton, none))
		{
			TimerButtonOrigText = TimerButton.Text;
			SetTimerButtonText(InTimeOut);
		}
	}
	TimeOutTime = 0.0000000;
	TimeOut = InTimeOut;
	FrameCount = 0;
	return;
}
