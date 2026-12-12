Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.AnnouncerVoiceComboChanged'
function AnnouncerVoiceComboChanged()
{
	local @NULL TestSound;

	// End:0xCC
	if(bUpdate)
	{
		Class'MultiBase.MpPlayer'.default.CustomizedAnnouncerPack = AnnouncerVoiceCombo.GetValue2();
		Class'MultiBase.MpPlayer'.static.StaticSaveConfig();
		// End:0x6B
		if(__NFUN_119__(MpPlayer(GetPlayerOwner()), none))
		{
			MpPlayer(GetPlayerOwner()).CustomizedAnnouncerPack = AnnouncerVoiceCombo.GetValue2();
		}
		TestSound = Sound(DynamicLoadObject(__NFUN_112__(__NFUN_112__(AnnouncerVoiceCombo.GetValue2(), "."), "Announcer30sec"), Class'Engine.Sound'));
		// End:0xCC
		if(__NFUN_119__(TestSound, none))
		{
			LookAndFeel.PlayThisLocalSound(self, TestSound, 1.0000000);
		}
	}
	return;
}
