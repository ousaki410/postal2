Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_Main.LaunchMapSelect'
function LaunchMapSelect()
{
	local string GameType;

	Root.ShowModal(Root.CreateWindow(Class'Shell.DebugShellMapListFrame_StartNew', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
	// End:0xA7
	if(__NFUN_119__(DebugShellMapListFrame_StartNew(Root.ModalWindow), none))
	{
		DebugShellMapListFrame_StartNew(Root.ModalWindow).SetGameType(GameType);
	}
	return;
}
