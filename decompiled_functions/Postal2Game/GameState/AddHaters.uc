Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.AddHaters'
function AddHaters()
{
	local name HateClass;

	// End:0xD6
	if(__NFUN_130__(__NFUN_129__(bNiceDude), __NFUN_255__(HateClass, 'None')))
	{
		i = 0;
		J0x23:

		// End:0x5A [Loop If]
		if(__NFUN_150__(i, CurrentHaters.Length))
		{
			// End:0x50
			if(__NFUN_254__(CurrentHaters[i].ClassName, HateClass))
			{
				// [Explicit Break]
				goto J0x5A;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x23;
		}
		J0x5A:

		// End:0xD6
		if(__NFUN_154__(i, CurrentHaters.Length))
		{
			CurrentHaters.Insert(i, 1);
			CurrentHaters[i].ClassName = HateClass;
			CurrentHaters[i].DesTex = HateDesTex;
			CurrentHaters[i].PicTex = HatePicTex;
			CurrentHaters[i].Comment = HateComment;
			bAddedNewHaters = true;
		}
	}
	return;
}
