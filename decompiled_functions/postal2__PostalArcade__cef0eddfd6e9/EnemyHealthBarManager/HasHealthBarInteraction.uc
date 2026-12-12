Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.EnemyHealthBarManager.HasHealthBarInteraction'
simulated function HasHealthBarInteraction()
{
	local bool ReturnValue;

	// End:0x7A
	if(__NFUN_119__(Player, none))
	{
		i = 0;
		J0x12:

		// End:0x7A [Loop If]
		if(__NFUN_150__(i, Player.Player.InteractionMaster.GlobalInteractions.Length))
		{
			// End:0x70
			if(__NFUN_119__(EnemyHealthBarInteraction(Player.Player.InteractionMaster.GlobalInteractions[i]), none))
			{
				return true;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
	}
	return false;
	return;
}
