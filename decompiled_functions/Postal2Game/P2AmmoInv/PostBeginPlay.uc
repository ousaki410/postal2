Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2AmmoInv.PostBeginPlay'
event PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	// End:0x4C
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		MaxAmmo = 9999;
	}
	// End:0x9D
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InVeteranMode()))
	{
		MaxAmmo = int(__NFUN_171__(float(default.MaxAmmo), 0.5000000));
	}
	// End:0x14E
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicIcons()), __NFUN_119__(Texture, none)))
	{
		i = 0;
		J0xEC:

		// End:0x14E [Loop If]
		if(__NFUN_150__(i, ClassicIcons.Length))
		{
			// End:0x144
			if(__NFUN_130__(__NFUN_114__(Texture, ClassicIcons[i].NewIcon), __NFUN_119__(ClassicIcons[i].OldIcon, none)))
			{
				Texture = ClassicIcons[i].OldIcon;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xEC;
		}
	}
	return;
}
