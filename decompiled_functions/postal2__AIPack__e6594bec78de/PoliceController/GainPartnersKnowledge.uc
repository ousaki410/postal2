Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.GainPartnersKnowledge'
function GainPartnersKnowledge()
{
	local @NULL NewPartner;

	// End:0xBB
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
	{
		// End:0xBB
		if(__NFUN_119__(NewPartner, none))
		{
			// End:0x4E
			if(DudeDressedAsCop(NewPartner.Attacker))
			{
				AttackingDudeCop = 1;				
			}
			else
			{
				Focus = NewPartner.Focus;
				InterestPawn = NewPartner.InterestPawn;
				InterestPawn2 = NewPartner.MyPawn;
				SetAttacker(NewPartner.Attacker, true);
				LastAttackerPos = NewPartner.LastAttackerPos;
				Worked = 1;
			}
		}
	}
	return;
}
