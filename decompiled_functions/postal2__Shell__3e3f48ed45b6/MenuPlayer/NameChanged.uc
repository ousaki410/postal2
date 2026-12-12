Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.NameChanged'
function NameChanged()
{
	local string N;

	bAllowChangedEvents = false;
	N = NameBox.GetValue();
	// End:0x3A
	if(__NFUN_151__(__NFUN_125__(N), 20))
	{
		N = __NFUN_128__(N, 20);
	}
	ReplaceText(N, " ", "_");
	NameBox.SetValue(N);
	bAllowChangedEvents = true;
	GetPlayerOwner().__NFUN_546__("Name", NameBox.GetValue(), true);
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.MenuMulti MultiPlayerName"), NameBox.GetValue()));
	return;
}
