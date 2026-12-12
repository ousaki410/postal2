Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.EnemyHealthBarManager.AddHealthBarInteraction'
simulated function AddHealthBarInteraction()
{
	local int i;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return;
	}
	Player.Player.InteractionMaster.AddInteraction("PostalArcade.EnemyHealthBarInteraction");
	i = 0;
	J0x5D:

	// End:0xF4 [Loop If]
	if(__NFUN_150__(i, Player.Player.InteractionMaster.GlobalInteractions.Length))
	{
		// End:0xEA
		if(__NFUN_119__(EnemyHealthBarInteraction(Player.Player.InteractionMaster.GlobalInteractions[i]), none))
		{
			PlayerInteraction = EnemyHealthBarInteraction(Player.Player.InteractionMaster.GlobalInteractions[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5D;
	}
	// End:0x2EC
	if(__NFUN_119__(PlayerInteraction, none))
	{
		PlayerInteraction.Enemy = Enemy;
		PlayerInteraction.Player = Player;
		PlayerInteraction.BackgroundSize = BackgroundSize;
		PlayerInteraction.BackgroundScale = BackgroundScale;
		PlayerInteraction.BackgroundPositionRatioX = BackgroundPositionRatioX;
		PlayerInteraction.BackgroundPositionRatioY = BackgroundPositionRatioY;
		PlayerInteraction.HeadSize = HeadSize;
		PlayerInteraction.HeadScale = HeadScale;
		PlayerInteraction.HeadPositionRatioX = HeadPositionRatioX;
		PlayerInteraction.HeadPositionRatioY = HeadPositionRatioY;
		PlayerInteraction.BarSize = BarSize;
		PlayerInteraction.BarScale = BarScale;
		PlayerInteraction.BarPositionRatioX = BarPositionRatioX;
		PlayerInteraction.BarPositionRatioY = BarPositionRatioY;
		PlayerInteraction.BarBackgroundPositionRatioX = BarBackgroundPositionRatioX;
		PlayerInteraction.BarBackgroundPositionRatioY = BarBackgroundPositionRatioY;
		PlayerInteraction.BarDrawLengthX = BarDrawLengthX;
		PlayerInteraction.BarDrawLengthY = BarDrawLengthY;
		PlayerInteraction.BarBackgroundDrawLengthX = BarBackgroundDrawLengthX;
		PlayerInteraction.BarBackgroundDrawLengthY = BarBackgroundDrawLengthY;
		// End:0x2AE
		if(__NFUN_119__(BackgroundTexture, none))
		{
			PlayerInteraction.BackgroundTexture = BackgroundTexture;
		}
		// End:0x2CD
		if(__NFUN_119__(HeadTexture, none))
		{
			PlayerInteraction.HeadTexture = HeadTexture;
		}
		// End:0x2EC
		if(__NFUN_119__(BarTexture, none))
		{
			PlayerInteraction.BarTexture = BarTexture;
		}
	}
	return;
}
