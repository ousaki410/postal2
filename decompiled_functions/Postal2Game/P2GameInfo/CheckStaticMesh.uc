Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.CheckStaticMesh'
function CheckStaticMesh()
{
	local @NULL stm;

	// End:0x87
	if(__NFUN_119__(stm, none))
	{
		// End:0x87
		if(__NFUN_151__(stm.Skins.Length, 0))
		{
			i = 0;
			J0x27:

			// End:0x87 [Loop If]
			if(__NFUN_150__(i, MatSwaps.Length))
			{
				// End:0x7D
				if(__NFUN_114__(stm.Skins[0], MatSwaps[i].OrigMat))
				{
					stm.Skins[0] = MatSwaps[i].NewMat;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x27;
			}
		}
	}
	return;
}
