Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.Notify_StepRight'
function Notify_StepRight()
{
	local @NULL usecoords;

	// End:0x90
	if(bFireFootsteps)
	{
		// End:0x90
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(firestepclass, none), __NFUN_119__(Controller, none)), __NFUN_129__(Controller.bDeleteMe)), Controller.__NFUN_281__('LegMotionToTarget')))
		{
			usecoords = GetBoneCoords('Bip01 R Toe0');
			UseLoc = usecoords.Origin;
			__NFUN_184__(UseLoc.Z, float(-25));
			__NFUN_278__(firestepclass, self,, UseLoc);
		}
	}
	return;
}
