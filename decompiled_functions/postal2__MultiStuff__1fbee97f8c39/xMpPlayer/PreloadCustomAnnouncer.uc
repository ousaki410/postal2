Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPlayer.PreloadCustomAnnouncer'
function PreloadCustomAnnouncer()
{
	// End:0x0E
	if(__NFUN_122__(CustomizedAnnouncerPack, ""))
	{
		return;
	}
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer1"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer10"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer1min"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer2"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer3"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer30sec"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer3min"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer4"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer5"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer5min"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer6"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer7"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer8"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".Announcer9"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerGrudgeMatch"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamBandScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamBandWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamButchersScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamButchersWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamCopsScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamCopsWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamDudeScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamDudeWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamFanaticsScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamFanaticsWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamGaryScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamGaryWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamGimpScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamGimpWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamHoodScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamHoodWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamMilitaryScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamMilitaryWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamParcelworkersScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamParcelworkersWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamPostalScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamPostalWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamPriestsScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamPriestsWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRednecksScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRednecksWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRobbersScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRobbersWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRWSScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamRWSWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamSWATScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamSWATWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamTheManScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamTheManWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamZealotsScore"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTeamZealotsWin"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTheirFlagDropped"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTheirFlagReturned"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerTheirFlagTaken"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerYouLost"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerYourFlagDropped"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerYourFlagReturned"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerYourFlagTaken"), Class'Engine.Sound');
	DynamicLoadObject(__NFUN_112__(CustomizedAnnouncerPack, ".AnnouncerYouWon"), Class'Engine.Sound');
	return;
}
