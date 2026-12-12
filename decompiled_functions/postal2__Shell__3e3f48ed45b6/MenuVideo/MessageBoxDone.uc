Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.MessageBoxDone'
function MessageBoxDone()
{
	local @NULL W;

	// End:0x9F
	if(__NFUN_114__(W, ConfirmRes))
	{
		ConfirmRes = none;
		// End:0x9C
		if(__NFUN_155__(int(Result), int(1)))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.RenderDevice DisplayNumber"), string(SafeDisplayNo)));
			GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", SafeRes));
			LoadValues();
		}		
	}
	else
	{
		// End:0xED
		if(__NFUN_114__(W, Confirm16bit))
		{
			Confirm16bit = none;
			// End:0xE4
			if(__NFUN_154__(int(Result), int(1)))
			{
				ConfirmRestart16bit = MessageBox(Restart16bitTitle, Restart16bitText, 0, 2, 1);				
			}
			else
			{
				LoadValues();
			}			
		}
		else
		{
			// End:0x136
			if(__NFUN_114__(W, ConfirmRestart16bit))
			{
				// End:0x12D
				if(__NFUN_154__(int(Result), int(1)))
				{
					UpdateColorPath("16");
					ShellRootWindow(Root).ExitApp();					
				}
				else
				{
					LoadValues();
				}				
			}
			else
			{
				// End:0x19A
				if(__NFUN_114__(W, ConfirmDepth))
				{
					ConfirmDepth = none;
					// End:0x191
					if(__NFUN_155__(int(Result), int(1)))
					{
						UpdateColorPath(SafeDepth);
						GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", SafeRes));
						LoadValues();						
					}
					else
					{
						LoadValues();
					}					
				}
				else
				{
					// End:0x1BF
					if(__NFUN_114__(W, AbandonChanges))
					{
						// End:0x1BF
						if(__NFUN_154__(int(Result), int(1)))
						{
							GoBack();
						}
					}
				}
			}
		}
	}
	return;
}
