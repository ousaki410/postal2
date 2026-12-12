Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.PickupSpawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	// End:0x30
	if(__NFUN_119__(MyStaticMesh, none))
	{
		Spawned.SetStaticMesh(MyStaticMesh);
		Spawned.SetDrawType(8);
	}
	// End:0xC7
	if(__NFUN_119__(P2PowerupPickup(Spawned), none))
	{
		powerpick = P2PowerupPickup(Spawned);
		powerpick.RespawnTime = 0.0000000;
		powerpick.bAllowMovement = bAllowMovement;
		powerpick.LifeSpan = DestroyTime;
		// End:0xA6
		if(bTainted)
		{
			powerpick.Taint();
		}
		// End:0xC7
		if(__NFUN_181__(AmountToAdd, float(0)))
		{
			powerpick.AmountToAdd = AmountToAdd;
		}
	}
	// End:0x15C
	if(__NFUN_119__(P2WeaponPickup(Spawned), none))
	{
		weaponpick = P2WeaponPickup(Spawned);
		weaponpick.RespawnTime = 0.0000000;
		weaponpick.bAllowMovement = bAllowMovement;
		weaponpick.LifeSpan = DestroyTime;
		// End:0x15C
		if(__NFUN_151__(Ammo, -1))
		{
			weaponpick.AmmoGiveCount = Ammo;
			weaponpick.MPAmmoGiveCount = Ammo;
		}
	}
	return;
}
