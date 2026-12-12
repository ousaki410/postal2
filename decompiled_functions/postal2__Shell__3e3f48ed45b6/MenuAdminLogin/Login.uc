Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminLogin.Login'
function Login()
{
	// End:0x71
	if(__NFUN_123__(PasswordControl.GetValue(), ""))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__("adminlogin", PasswordControl.GetValue()));
		Timer = __NFUN_174__(Root.GetLevel().TimeSeconds, 0.5000000);
		bWaiting = true;
	}
	return;
}
