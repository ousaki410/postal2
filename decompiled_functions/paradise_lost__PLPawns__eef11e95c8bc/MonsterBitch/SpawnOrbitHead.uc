Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.SpawnOrbitHead'
function SpawnOrbitHead()
{
	local @NULL usecoords;

	// End:0xA6
	if(__NFUN_119__(orbitheadclass, none))
	{
		usecoords = GetBoneCoords('mouf');
		userot = GetBoneRotation('mouf', 1);
		UseLoc = __NFUN_215__(usecoords.Origin, __NFUN_213__(float(300), Vector(userot)));
		ghead = __NFUN_278__(orbitheadclass, self,, UseLoc);
		ghead.PrepVelocity(__NFUN_213__(float(500), Vector(userot)));
		orbitheads.Insert(orbitheads.Length, 1);
		orbitheads[__NFUN_147__(orbitheads.Length, 1)] = ghead;
	}
	return;
}
