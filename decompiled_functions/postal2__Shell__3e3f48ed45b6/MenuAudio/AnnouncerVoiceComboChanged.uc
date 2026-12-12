Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.AnnouncerVoiceComboChanged'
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
