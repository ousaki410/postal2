Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.DeactivateAttack'
function DeactivateAttack()
{
	local int CollisionNum;

	// End:0x6B
	if(__NFUN_154__(CollisionNum, -1))
	{
		DamagedActors.Length = 0;
		i = 0;
		J0x1E:

		// End:0x68 [Loop If]
		if(__NFUN_150__(i, CollisionParts.Length))
		{
			// End:0x5E
			if(__NFUN_119__(CollisionParts[i].part, none))
			{
				CollisionParts[i].part.DeActivate();
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1E;
		}		
	}
	else
	{
		// End:0x9B
		if(__NFUN_119__(CollisionParts[CollisionNum].part, none))
		{
			CollisionParts[CollisionNum].part.DeActivate();
		}
	}
	return;
}
