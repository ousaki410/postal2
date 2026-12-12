Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.NoticedDisease'
function NoticedDisease()
{
	// End:0x96
	if(__NFUN_129__(bMentionedPee))
	{
		bMentionedPee = true;
		// End:0x96
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			P2GameInfoSingle(Level.Game).ActivateErrand("VisitClinic");
			// End:0x96
			if(__NFUN_119__(P2Player(P2Pawn(Instigator).Controller), none))
			{
				P2Player(P2Pawn(Instigator).Controller).DisplayMapErrands();
			}
		}
	}
	return;
}
