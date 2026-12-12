Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellInputControl.NotifyInput'
function NotifyInput()
{
	local @NULL C;

	switch(E)
	{
		// End:0x0C
		case 6:
		// End:0x25
		case 2:
			iCurCtrl = GetControlIndex(C);
			// End:0x72
			break;
		// End:0x4A
		case 9:
			i = GetControlIndex(C);
			SetTargetStatus(i, false);
			// End:0x72
			break;
		// End:0x6F
		case 12:
			i = GetControlIndex(C);
			SetTargetStatus(i, true);
			// End:0x72
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
