Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLShellMapListCW.LoadButtonClicked'
function LoadButtonClicked()
{
	local string MapName;

	// End:0x9D
	if(__NFUN_119__(MapListBox.SelectedItem, none))
	{
		URL = __NFUN_112__("", ShellMapListItem(MapListBox.SelectedItem).MapName);
		__NFUN_231__(__NFUN_168__("Goto", URL));
		ShellRootWindow(Root).GoBack();
		ShellRootWindow(Root).HideMenu();
		P2GameInfoSingle(Root.GetLevel().Game).Goto(URL);
	}
	return;
}
