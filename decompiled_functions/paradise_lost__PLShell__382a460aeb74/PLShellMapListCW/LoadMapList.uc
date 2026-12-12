Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLShellMapListCW.LoadMapList'
function LoadMapList()
{
	local string FirstMap;

	FirstMap = GetPlayerOwner().__NFUN_539__("", "", 0);
	NextMap = FirstMap;
	J0x23:

	// End:0xE5 [Loop If]
	if(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)))
	{
		item = ShellMapListItem(MapListBox.Items.Append(Class'shell.ShellMapListItem'));
		item.MapName = NextMap;
		// End:0xA8
		if(__NFUN_124__(__NFUN_234__(NextMap, 4), ".fuk"))
		{
			item.DisplayName = __NFUN_128__(NextMap, __NFUN_147__(__NFUN_125__(NextMap), 4));			
		}
		else
		{
			item.DisplayName = NextMap;
		}
		NextMap = GetPlayerOwner().__NFUN_539__("", NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x23;
	}
	MapListBox.Sort();
	return;
}
