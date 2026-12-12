Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x1F
	if(__NFUN_132__(bDeleteMe, Level.bLevelChange))
	{
		return;
	}
	// End:0x5A
	if(Level.Game.PreventDeath(self, Killer, DamageType, HitLocation))
	{
		Health = __NFUN_250__(Health, 1);
		return;
	}
	Health = __NFUN_249__(0, Health);
	// End:0x9B
	if(__NFUN_119__(Weapon, none))
	{
		// End:0x9B
		if(__NFUN_119__(Controller, none))
		{
			Controller.LastPawnWeapon = Weapon.Class;
		}
	}
	Level.Game.Killed(Killer, Controller, self, DamageType);
	// End:0xEB
	if(__NFUN_119__(Killer, none))
	{
		TriggerEvent(Event, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(Event, self, none);
	}
	__NFUN_182__(Velocity.Z, 1.3000000);
	// End:0x126
	if(IsHumanControlled())
	{
		PlayerController(Controller).ForceDeathUpdate();
	}
	// End:0x15F
	if(__NFUN_130__(__NFUN_119__(DamageType, none), __NFUN_179__(DamageType.default.GibModifier, float(100))))
	{
		ChunkUp(__NFUN_144__(-1, Health));		
	}
	else
	{
		PlayDying(DamageType, HitLocation);
		// End:0x18C
		if(Level.Game.bGameEnded)
		{
			return;
		}
		// End:0x1B4
		if(__NFUN_130__(__NFUN_129__(bPhysicsAnimUpdate), __NFUN_129__(IsLocallyControlled())))
		{
			ClientDying(DamageType, HitLocation);
		}
	}
	return;
}
