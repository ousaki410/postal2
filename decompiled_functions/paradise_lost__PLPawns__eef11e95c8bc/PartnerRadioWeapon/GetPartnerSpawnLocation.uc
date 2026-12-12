Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.GetPartnerSpawnLocation'
function GetPartnerSpawnLocation()
{
	local @NULL ReturnValue;

	// End:0x3E
	foreach __NFUN_304__(Class'Engine.PathNode', SpawnNode)
	{
		// End:0x3D
		if(__NFUN_119__(SpawnNode, none))
		{
			SpawnNodeList.Insert(SpawnNodeList.Length, 1);
			SpawnNodeList[__NFUN_147__(SpawnNodeList.Length, 1)] = SpawnNode;
		}		
	}	
	// End:0x75
	if(__NFUN_154__(SpawnNodeList.Length, 0))
	{
		return __NFUN_215__(Owner.Location, GetOffset(Owner.Rotation, PartnerSpawnOffset));
	}
	ClosestIndex = 0;
	ClosestDistance = __NFUN_225__(__NFUN_216__(SpawnNodeList[0].Location, Owner.Location));
	i = 1;
	J0xAB:

	// End:0x15E [Loop If]
	if(__NFUN_150__(i, SpawnNodeList.Length))
	{
		// End:0x154
		if(__NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location)), ClosestDistance), __NFUN_177__(__NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location)), PartnerSpawnRadius)))
		{
			ClosestIndex = i;
			ClosestDistance = __NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAB;
	}
	StartTrace = SpawnNodeList[ClosestIndex].Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1024.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x1D5
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(HitLocation.Z, 72.0000000);
		return HitLocation;		
	}
	else
	{
		return StartTrace;
	}
	return;
}
