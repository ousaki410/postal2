Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.SwapIcons'
function SwapIcons()
{
	local int i;

	// End:0xB1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicIcons()), __NFUN_119__(Icon, none)))
	{
		i = 0;
		J0x4F:

		// End:0xB1 [Loop If]
		if(__NFUN_150__(i, ClassicIcons.Length))
		{
			// End:0xA7
			if(__NFUN_130__(__NFUN_114__(Icon, ClassicIcons[i].NewIcon), __NFUN_119__(ClassicIcons[i].OldIcon, none)))
			{
				Icon = ClassicIcons[i].OldIcon;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4F;
		}
	}
	return;
}
