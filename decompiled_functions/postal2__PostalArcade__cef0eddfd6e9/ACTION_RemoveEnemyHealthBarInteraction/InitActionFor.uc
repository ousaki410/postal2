Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_RemoveEnemyHealthBarInteraction.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x1D
	foreach C.__NFUN_304__(Class'Engine.PlayerController', Player)
	{
		// End:0x1D
		break;		
	}	
	// End:0x3B
	foreach C.__NFUN_304__(Class'PostalArcade.EnemyHealthBarManager', HealthBarManager)
	{
		// End:0x3B
		break;		
	}	
	i = 0;
	J0x43:

	// End:0x10B [Loop If]
	if(__NFUN_150__(i, Player.Player.InteractionMaster.GlobalInteractions.Length))
	{
		// End:0x101
		if(__NFUN_119__(EnemyHealthBarInteraction(Player.Player.InteractionMaster.GlobalInteractions[i]), none))
		{
			PlayerInteraction = EnemyHealthBarInteraction(Player.Player.InteractionMaster.GlobalInteractions[i]);
			// End:0x101
			if(__NFUN_119__(PlayerInteraction, none))
			{
				Player.Player.InteractionMaster.RemoveInteraction(PlayerInteraction);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x43;
	}
	// End:0x127
	if(__NFUN_119__(HealthBarManager, none))
	{
		HealthBarManager.bShowHealthBar = false;
	}
	return false;
	return;
}
