Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.Died'
function Died()
{
	local @NULL Killer;

	// End:0x0B
	if(bDeleteMe)
	{
		return;
	}
	CheckForErrandCompleteOnDeath(Killer);
	// End:0x51
	if(Level.Game.PreventDeath(self, Killer, DamageType, HitLocation))
	{
		Health = __NFUN_250__(Health, 1);
		return;
	}
	Health = __NFUN_249__(0, Health);
	Level.Game.Killed(Killer, Controller, self, DamageType);
	// End:0xAF
	if(__NFUN_119__(Killer, none))
	{
		TriggerEvent(Event, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(Event, self, none);
	}
	__NFUN_182__(Velocity.Z, 1.3000000);
	// End:0xEA
	if(IsHumanControlled())
	{
		PlayerController(Controller).ForceDeathUpdate();
	}
	PlayDying(DamageType, HitLocation);
	// End:0x117
	if(Level.Game.bGameEnded)
	{
		return;
	}
	// End:0x13F
	if(__NFUN_130__(__NFUN_129__(bPhysicsAnimUpdate), __NFUN_129__(IsLocallyControlled())))
	{
		ClientDying(DamageType, HitLocation);
	}
	return;
}
