Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ConvertToRiotMode'
function ConvertToRiotMode()
{
	local int randpick;

	// End:0x135
	if(__NFUN_150__(__NFUN_167__(100), 15))
	{
		// End:0x38
		if(P2GameInfoSingle(Level.Game).InClassicMode())
		{
			randpick = __NFUN_167__(3);			
		}
		else
		{
			randpick = __NFUN_167__(6);
		}
		switch(randpick)
		{
			// End:0x64
			case 0:
				MyPawn.CreateInventoryByClass(Class'Inventory.GrenadeWeapon');
				// End:0x132
				break;
			// End:0x7F
			case 1:
				MyPawn.CreateInventoryByClass(Class'Inventory.MolotovWeapon');
				// End:0x132
				break;
			// End:0x9B
			case 2:
				MyPawn.CreateInventoryByClass(Class'Inventory.LauncherWeapon');
				// End:0x132
				break;
			// End:0xD1
			case 3:
				MyPawn.CreateInventory("EDStuff.GrenadeLauncherWeapon");
				// End:0x132
				break;
			// End:0x100
			case 4:
				MyPawn.CreateInventory("AWPStuff.SawnOffWeapon");
				// End:0x132
				break;
			// End:0x12F
			case 5:
				MyPawn.CreateInventory("EDStuff.DynamiteWeapon");
				// End:0x132
				break;
			// End:0xFFFF
			default:
				break;
		}		
	}
	else
	{
		// End:0x162
		if(P2GameInfoSingle(Level.Game).InClassicMode())
		{
			randpick = __NFUN_167__(3);			
		}
		else
		{
			randpick = __NFUN_167__(5);
		}
		switch(randpick)
		{
			// End:0x18E
			case 0:
				MyPawn.CreateInventoryByClass(Class'Inventory.PistolWeapon');
				// End:0x220
				break;
			// End:0x1A9
			case 1:
				MyPawn.CreateInventoryByClass(Class'Inventory.ShotGunWeapon');
				// End:0x220
				break;
			// End:0x1C5
			case 2:
				MyPawn.CreateInventoryByClass(Class'Inventory.MachineGunWeapon');
				// End:0x220
				break;
			// End:0x1F3
			case 3:
				MyPawn.CreateInventory("EDStuff.GSelectWeapon");
				// End:0x220
				break;
			// End:0x21D
			case 4:
				MyPawn.CreateInventory("EDStuff.MP5Weapon");
				// End:0x220
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	// End:0x24C
	if(__NFUN_176__(MyPawn.Cajones, 1.0000000))
	{
		MyPawn.Cajones = 1.0000000;
	}
	// End:0x278
	if(__NFUN_176__(MyPawn.PainThreshold, 1.0000000))
	{
		MyPawn.PainThreshold = 1.0000000;
	}
	MyPawn.Cowardice = __NFUN_175__(1.0000000, MyPawn.PainThreshold);
	// End:0x2C8
	if(__NFUN_176__(MyPawn.BlockMeleeFreq, 0.7500000))
	{
		MyPawn.BlockMeleeFreq = 0.7500000;
	}
	__NFUN_182__(MyPawn.HealthMax, 2.0000000);
	MyPawn.Health = int(MyPawn.HealthMax);
	__NFUN_182__(MyPawn.DamageMult, 2.0000000);
	// End:0x353
	if(__NFUN_129__(MyPawn.bPlayerIsFriend))
	{
		// End:0x342
		if(__NFUN_176__(__NFUN_195__(), 1.0000000))
		{
			MyPawn.bPlayerIsEnemy = true;
		}
		MyPawn.bGunCrazy = true;
	}
	return;
}
