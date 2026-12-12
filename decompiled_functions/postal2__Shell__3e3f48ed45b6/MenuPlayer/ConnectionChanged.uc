Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.ConnectionChanged'
function ConnectionChanged()
{
	local int newspeed;

	switch(ConnectionCombo.GetSelectedIndex())
	{
		// End:0x23
		case 0:
			newspeed = 2600;
			// End:0x5E
			break;
		// End:0x35
		case 1:
			newspeed = 5000;
			// End:0x5E
			break;
		// End:0x48
		case 2:
			newspeed = 10000;
			// End:0x5E
			break;
		// End:0x5B
		case 3:
			newspeed = 20000;
			// End:0x5E
			break;
		// End:0xFFFF
		default:
			break;
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__("NETSPEED", string(newspeed)));
	return;
}
