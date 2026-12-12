Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.IsEnemyInMeleeRange'
function IsEnemyInMeleeRange()
{
	local bool ReturnValue;

	// End:0x2C
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_150__(MeleeAttack, 0)), __NFUN_153__(MeleeAttack, MeleeAttacks.Length)))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), MeleeAttacks[MeleeAttack].Range);
	return;
}
