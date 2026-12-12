Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.GainPartnersKnowledge'
function GainPartnersKnowledge()
{
	local @NULL NewPartner;

	// End:0x70
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
	{
		// End:0x70
		if(__NFUN_119__(NewPartner, none))
		{
			Focus = NewPartner.Focus;
			InterestPawn = NewPartner.InterestPawn;
			SetAttacker(NewPartner.Attacker);
			Worked = 1;
		}
	}
	return;
}
