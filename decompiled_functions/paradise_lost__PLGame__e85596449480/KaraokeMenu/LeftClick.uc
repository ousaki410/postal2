Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.KaraokeMenu.LeftClick'
function LeftClick()
{
	// End:0x55
	if(__NFUN_130__(__NFUN_150__(HighlightedButton, SongInfos.Length), SongInfos[HighlightedButton].SongDisabled))
	{
		PlayerOwner.ClientPlaySound(Sound(DynamicLoadObject(DisabledSound[__NFUN_167__(DisabledSound.Length)], Class'Engine.Sound')));
		return;
	}
	// End:0xA0
	if(__NFUN_150__(HighlightedButton, SongInfos.Length))
	{
		PlayerOwner.TriggerEvent(SongInfos[HighlightedButton].EventName, PlayerOwner.Pawn, PlayerOwner.Pawn);
	}
	// End:0xD0
	if(__NFUN_132__(__NFUN_155__(HighlightedButton, -1), __NFUN_154__(HighlightedButton, __NFUN_147__(Buttons.Length, 1))))
	{
		ResumeGame();
		CloseMenu();
	}
	return;
}
