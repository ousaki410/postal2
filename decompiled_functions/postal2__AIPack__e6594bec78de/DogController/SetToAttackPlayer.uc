Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.SetToAttackPlayer'
function SetToAttackPlayer()
{
	local @NULL PlayerP;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(MyPawn), " SetToAttackPlayer "), string(PlayerP)));
	// End:0x4C
	if(__NFUN_114__(PlayerP, none))
	{
		keepp = GetRandomPlayer().MyPawn;		
	}
	else
	{
		keepp = PlayerP;
	}
	// End:0x8D
	if(__NFUN_119__(keepp, none))
	{
		// End:0x77
		if(__NFUN_114__(Hero, keepp))
		{
			UnhookHero();
		}
		SetAttacker(keepp);
		SetNextState('AttackTarget');
	}
	return;
}
