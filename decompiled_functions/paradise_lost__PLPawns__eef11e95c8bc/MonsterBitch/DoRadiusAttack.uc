Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.DoRadiusAttack'
function DoRadiusAttack()
{
	local float UseRadius;

	i = 0;
	J0x07:

	// End:0x5C [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		// End:0x52
		if(__NFUN_119__(CollisionParts[i].part, none))
		{
			CollisionParts[i].part.DoRadiusAttack(UseRadius, bScale);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
