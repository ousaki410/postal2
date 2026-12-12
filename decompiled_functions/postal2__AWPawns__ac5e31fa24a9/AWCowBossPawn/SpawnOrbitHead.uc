Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.SpawnOrbitHead'
function SpawnOrbitHead()
{
	local @NULL usecoords;

	// End:0xA5
	if(__NFUN_119__(orbitheadclass, none))
	{
		usecoords = GetBoneCoords('Bip01 Head');
		UseLoc = __NFUN_215__(usecoords.Origin, __NFUN_213__(float(60), Vector(Rotation)));
		ghead = __NFUN_278__(orbitheadclass, self,, UseLoc);
		ghead.PrepVelocity(__NFUN_213__(float(300), Vector(Rotation)));
		orbitheads.Insert(orbitheads.Length, 1);
		orbitheads[__NFUN_147__(orbitheads.Length, 1)] = ghead;
		AWCowBossController(Controller).MadeHead();
	}
	return;
}
