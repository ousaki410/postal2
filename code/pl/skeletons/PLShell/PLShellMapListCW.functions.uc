// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLShellMapListCW.LoadButtonClicked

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

// obj decompile PLShell.PLShellMapListCW.LoadMapList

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
