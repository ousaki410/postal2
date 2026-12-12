Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLBossPawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x39
	if(__NFUN_132__(__NFUN_114__(Killer, none), __NFUN_114__(Killer, Controller)))
	{
		TriggerEvent(PeacefulTakedownEvent, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(ViolentTakedownEvent, self, none);
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}
