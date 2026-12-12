Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.TweenDown'
simulated function TweenDown()
{
	local name Anim;

	// End:0x44
	if(__NFUN_130__(__NFUN_282__(), AnimIsInGroup(0, 'Select')))
	{
		GetAnimParams(0, Anim, frame, Rate);
		__NFUN_294__(Anim, __NFUN_171__(frame, 0.4000000));		
	}
	else
	{
		PlayDownAnim();
	}
	return;
}
