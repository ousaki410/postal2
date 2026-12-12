Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.NotifyMeleeAttack'
function NotifyMeleeAttack()
{
	// End:0x83
	if(IsEnemyInMeleeRange())
	{
		Enemy.TakeDamage(int(MeleeAttacks[MeleeAttack].Damage), Pawn, Enemy.Location, vect(0.0000000, 0.0000000, 0.0000000), MeleeAttacks[MeleeAttack].DamageType);
		// End:0x83
		if(__NFUN_119__(MeleeHitSound, none))
		{
			Enemy.__NFUN_264__(MeleeHitSound, 2, 1.0000000, false, 300.0000000);
		}
	}
	return;
}
