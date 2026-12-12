Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLFormationManager.IsClearOfGeometry'
function IsClearOfGeometry()
{
	local @NULL Position;

	i = 0;
	J0x07:

	// End:0x73 [Loop If]
	if(__NFUN_150__(i, GeometryCheckTraces))
	{
		TraceRot.Yaw = int(__NFUN_171__(65536.0000000, __NFUN_172__(float(i), float(GeometryCheckTraces))));
		EndTrace = __NFUN_215__(Position, __NFUN_212__(Vector(TraceRot), FormationRadius));
		// End:0x69
		if(__NFUN_129__(__NFUN_548__(EndTrace, Position)))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return true;
	return;
}
