Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuMain.Notify'
function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x100
		case 2:
			// End:0x100
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x60
					case NewChoice:
						SetSingleplayer();
						ShellRootWindow(Root).bVerifiedPicked = false;
						GoToMenu(Class'PLShell.PLMenuGameMode');
						bUseSuper = false;
						// End:0x100
						break;
					// End:0x7E
					case OptionsChoice:
						GoToMenu(Class'PLShell.PLMenuOptions');
						bUseSuper = false;
						// End:0x100
						break;
					// End:0xFD
					case DebugChoice:
						Root.ShowModal(Root.CreateWindow(Class'PLShell.PLShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						bUseSuper = false;
						// End:0x100
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
		// End:0xFFFF
		default:
			// End:0x11C
			if(bUseSuper)
			{
				super.Notify(C, E);
			}
			return;
			break;
	}
}
