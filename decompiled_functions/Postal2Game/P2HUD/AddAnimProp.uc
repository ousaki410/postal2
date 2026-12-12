Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.AddAnimProp'
function AddAnimProp()
{
	local string PropTag;

	i = 0;
	J0x07:

	// End:0xB4 [Loop If]
	if(__NFUN_150__(i, AnimProps.Length))
	{
		// End:0xAA
		if(__NFUN_122__(AnimProps[i].Tag, PropTag))
		{
			AnimProps[i].Type = AnimType;
			AnimProps[i].Init = Init;
			AnimProps[i].End = End;
			AnimProps[i].Duration = Duration;
			AnimProps[i].InitTime = Level.TimeSecondsAlways;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	AnimProps.Insert(AnimProps.Length, 1);
	i = __NFUN_147__(AnimProps.Length, 1);
	AnimProps[i].Tag = PropTag;
	AnimProps[i].Type = AnimType;
	AnimProps[i].Init = Init;
	AnimProps[i].End = End;
	AnimProps[i].Duration = Duration;
	AnimProps[i].InitTime = Level.TimeSecondsAlways;
	return;
}
