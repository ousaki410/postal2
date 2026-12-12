Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_AddEnemyHealthBarInteraction.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x1D
	foreach C.__NFUN_304__(Class'Engine.PlayerController', Player)
	{
		// End:0x1D
		break;		
	}	
	// End:0x40
	foreach C.__NFUN_304__(Class'Postal2Game.P2Pawn', Enemy, EnemyTag)
	{
		// End:0x40
		break;		
	}	
	// End:0x5E
	foreach C.__NFUN_304__(Class'PostalArcade.EnemyHealthBarManager', HealthBarManager)
	{
		// End:0x5E
		break;		
	}	
	// End:0x6C
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	PlayerInteraction = EnemyHealthBarInteraction(Player.Player.InteractionMaster.AddInteraction("PostalArcade.EnemyHealthBarInteraction"));
	// End:0x2B8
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
		// End:0x27A
		if(__NFUN_119__(BackgroundTexture, none))
		{
			PlayerInteraction.BackgroundTexture = BackgroundTexture;
		}
		// End:0x299
		if(__NFUN_119__(HeadTexture, none))
		{
			PlayerInteraction.HeadTexture = HeadTexture;
		}
		// End:0x2B8
		if(__NFUN_119__(BarTexture, none))
		{
			PlayerInteraction.BarTexture = BarTexture;
		}
	}
	// End:0x4D6
	if(__NFUN_114__(HealthBarManager, none))
	{
		HealthBarManager = C.__NFUN_278__(Class'PostalArcade.EnemyHealthBarManager');
		// End:0x4D6
		if(__NFUN_119__(HealthBarManager, none))
		{
			HealthBarManager.bShowHealthBar = true;
			HealthBarManager.HeadTexture = HeadTexture;
			HealthBarManager.Enemy = Enemy;
			HealthBarManager.Player = Player;
			HealthBarManager.BackgroundSize = BackgroundSize;
			HealthBarManager.BackgroundScale = BackgroundScale;
			HealthBarManager.BackgroundPositionRatioX = BackgroundPositionRatioX;
			HealthBarManager.BackgroundPositionRatioY = BackgroundPositionRatioY;
			HealthBarManager.BackgroundTexture = BackgroundTexture;
			HealthBarManager.HeadSize = HeadSize;
			HealthBarManager.HeadScale = HeadScale;
			HealthBarManager.HeadPositionRatioX = HeadPositionRatioX;
			HealthBarManager.HeadPositionRatioY = HeadPositionRatioY;
			HealthBarManager.HeadTexture = HeadTexture;
			HealthBarManager.BarSize = BarSize;
			HealthBarManager.BarScale = BarScale;
			HealthBarManager.BarPositionRatioX = BarPositionRatioX;
			HealthBarManager.BarPositionRatioY = BarPositionRatioY;
			HealthBarManager.BarBackgroundPositionRatioX = BarBackgroundPositionRatioX;
			HealthBarManager.BarBackgroundPositionRatioY = BarBackgroundPositionRatioY;
			HealthBarManager.BarDrawLengthX = BarDrawLengthX;
			HealthBarManager.BarDrawLengthY = BarDrawLengthY;
			HealthBarManager.BarBackgroundDrawLengthX = BarBackgroundDrawLengthX;
			HealthBarManager.BarBackgroundDrawLengthY = BarBackgroundDrawLengthY;
			HealthBarManager.BarTexture = BarTexture;
		}
	}
	return false;
	return;
}
