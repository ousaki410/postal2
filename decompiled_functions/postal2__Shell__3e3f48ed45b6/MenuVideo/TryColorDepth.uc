Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.TryColorDepth'
function TryColorDepth()
{
	local string NewDepth;

	CurrentRes = ResCombo.GetValue();
	SafeRes = __NFUN_112__(__NFUN_112__(CurrentRes, "x"), SafeDepth);
	UpdateColorPath(NewDepth);
	GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_112__(__NFUN_168__("SetRes", CurrentRes), "x"), NewDepth));
	// End:0x116
	if(bAsk)
	{
		// End:0xBD
		if(__NFUN_122__(GetPlayerOwner().ConsoleCommand("GetCurrentColorDepth"), NewDepth))
		{
			ConfirmDepth = MessageBox(ConfirmDepthTitle, ConfirmDepthText, 0, 2, 1, 10);			
		}
		else
		{
			// End:0xFA
			if(bool(GetPlayerOwner().ConsoleCommand("GetFullScreen")))
			{
				MessageBox(BadDepthTitle, BadDepthText, 2, 3, 3);				
			}
			else
			{
				MessageBox(DesktopDepthTitle, DesktopDepthText, 2, 3, 3);
			}
			LoadValues();
		}
	}
	return;
}
