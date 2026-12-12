Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.SetToTurret'
function SetToTurret()
{
	local @NULL keepp;

	SwitchToBestWeapon();
	MyPawn.SetMood(2, 1.0000000);
	MyPawn.WillUseCover = 0.0000000;
	Inv = MyPawn.Inventory;
	J0x44:

	// End:0xAA [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x93
		if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_129__(P2Weapon(Inv).bMeleeWeapon)))
		{
			P2Weapon(Inv).TraceDist = 20000.0000000;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x44;
	}
	// End:0x117
	if(MyPawn.bPlayerIsEnemy)
	{
		keepp = GetRandomPlayer().MyPawn;
		// End:0x109
		if(__NFUN_119__(keepp, none))
		{
			SetAttacker(keepp);
			MyPawn.DropBoltons(Velocity);
			SetNextState('ShootAtAttacker');			
		}
		else
		{
			SetNextState('ActAsTurret');
		}		
	}
	else
	{
		SetNextState('ActAsTurret');
	}
	return;
}
