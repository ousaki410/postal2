Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.TransferStump'
function TransferStump()
{
	local int cutindex;

	// End:0x1CB
	if(__NFUN_154__(int(BoneArr[cutindex]), 0))
	{
		// End:0x9D
		if(__NFUN_119__(usepawn, none))
		{
			usepawn.SetBoneScale(__NFUN_146__(cutindex, 1), 0.0000000, SeverBone[__NFUN_146__(cutindex, 1)]);
			usepawn.SetBoneScale(cutindex, 0.2000000, SeverBone[cutindex]);
			usepawn.BoneArr[__NFUN_146__(cutindex, 1)] = 0;
			usepawn.BoneArr[cutindex] = 0;
		}
		i = 0;
		J0xA4:

		// End:0x111 [Loop If]
		if(__NFUN_150__(i, Stumps.Length))
		{
			// End:0x107
			if(__NFUN_130__(__NFUN_119__(Stumps[i], none), __NFUN_154__(int(Stumps[i].stumpindex), stumpindex)))
			{
				usestump = Stumps[i];
				Stumps.Remove(i, 1);
				// [Explicit Break]
				goto J0x111;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xA4;
		}
		J0x111:

		// End:0x1CB
		if(__NFUN_119__(usestump, none))
		{
			DetachFromBone(usestump);
			// End:0x1BF
			if(__NFUN_119__(usepawn, none))
			{
				usestump.__NFUN_272__(usepawn);
				usestump.Instigator = usepawn;
				usepawn.Stumps.Insert(usepawn.Stumps.Length, 1);
				usepawn.Stumps[__NFUN_147__(usepawn.Stumps.Length, 1)] = usestump;
				usepawn.AttachToBone(usestump, SeverBone[cutindex]);				
			}
			else
			{
				usestump.__NFUN_279__();
			}
		}
	}
	return;
}
