Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.MoveMouseTo'
function MoveMouseTo()
{
	local int MouseX;

	// End:0x69
	if(__NFUN_130__(__NFUN_119__(MenuUser.Controller, none), __NFUN_119__(PlayerController(MenuUser.Controller), none)))
	{
		PlayerController(MenuUser.Controller).ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(MouseX)), string(MouseY)));
	}
	UWindowRootWindow(Master.BaseMenu).MoveMouse(float(MouseX), float(MouseY));
	UWindowRootWindow(Master.BaseMenu).bUsingJoystick = true;
	return;
}
