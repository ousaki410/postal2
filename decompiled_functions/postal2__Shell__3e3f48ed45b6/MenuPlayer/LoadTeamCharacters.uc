Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.LoadTeamCharacters'
function LoadTeamCharacters()
{
	local @NULL DefaultTeam;

	InitialClass = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Shell.MenuMulti MultiPlayerClass"));
	CharacterCombo.Clear();
	myTeamInfo = MpTeamInfo(DefaultTeam);
	PawnClass = myTeamInfo.AllowedTeamMembers[Num];
	J0x78:

	// End:0xFC [Loop If]
	if(__NFUN_130__(__NFUN_119__(PawnClass, none), __NFUN_150__(i, 200)))
	{
		CharacterCombo.AddItem(PawnClass.default.MenuName, string(PawnClass));
		// End:0xD1
		if(__NFUN_124__(string(PawnClass), DefaultClassName))
		{
			CharacterIndex = Num;
		}
		__NFUN_165__(Num);
		PawnClass = myTeamInfo.AllowedTeamMembers[Num];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x78;
	}
	CharacterCombo.SetSelectedIndex(CharacterIndex);
	// End:0x12F
	if(__NFUN_123__(InitialClass, CharacterCombo.GetValue2()))
	{
		CharacterChanged();
	}
	return;
}
