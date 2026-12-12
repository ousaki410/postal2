Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ACTION_IfShellMenu.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	shell = ShellRootWindow(GetPlayer(C).Player.InteractionMaster.BaseMenu);
	// End:0x6F
	if(__NFUN_119__(shell, none))
	{
		switch(test)
		{
			// End:0x69
			case 0:
				bResult = __NFUN_242__(shell.IsVirgin(), Is);
				// End:0x6F
				break;
			// End:0xFFFF
			default:
				// End:0x6F
				break;
				break;
		}
	}
	__NFUN_161__(C.ActionNum, 1);
	// End:0x96
	if(__NFUN_129__(bResult))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
