Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.TextureLoader.AddTexture'
function AddTexture()
{
	local @NULL AddMe;

	// End:0x6C
	if(__NFUN_155__(PreloadTexturesOnStartup, 0))
	{
		i = 0;
		J0x12:

		// End:0x43 [Loop If]
		if(__NFUN_150__(i, CheckTextures.Length))
		{
			// End:0x39
			if(__NFUN_114__(CheckTextures[i], AddMe))
			{
				return;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
		i = CheckTextures.Length;
		CheckTextures.Insert(i, 1);
		CheckTextures[i] = AddMe;
	}
	return;
}
