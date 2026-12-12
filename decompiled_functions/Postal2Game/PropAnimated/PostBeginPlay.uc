Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PropAnimated.PostBeginPlay'
simulated event PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	i = 0;
	J0x0D:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, ExtraAnims.Length))
	{
		LinkSkelAnim(ExtraAnims[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
