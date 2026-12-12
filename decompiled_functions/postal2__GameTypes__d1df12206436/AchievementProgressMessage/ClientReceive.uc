Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AchievementProgressMessage.ClientReceive'
static simulated function ClientReceive()
{
	local @NULL P;

	super(LocalMessage).ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	// End:0x48
	if(__NFUN_119__(P2Player(P), none))
	{
		P2Player(P).CommentOnAchievement(Switch);
	}
	return;
}
