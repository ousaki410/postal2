Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.GetAnimPropProgress'
function GetAnimPropProgress()
{
	local string PropTag;

	i = 0;
	J0x07:

	// End:0x210 [Loop If]
	if(__NFUN_150__(i, AnimProps.Length))
	{
		// End:0x206
		if(__NFUN_122__(AnimProps[i].Tag, PropTag))
		{
			Timeleft = __NFUN_175__(Level.TimeSecondsAlways, AnimProps[i].InitTime);
			// End:0x137
			if(__NFUN_254__(AnimProps[i].Type, 'Smooth in out'))
			{
				// End:0x112
				if(__NFUN_176__(Timeleft, AnimProps[i].Duration))
				{
					speed = __NFUN_172__(3.1415927, AnimProps[i].Duration);
					DTime = __NFUN_174__(3.1415927, __NFUN_171__(speed, Timeleft));
					Result = __NFUN_174__(AnimProps[i].Init, __NFUN_171__(__NFUN_175__(AnimProps[i].End, AnimProps[i].Init), __NFUN_172__(__NFUN_174__(__NFUN_188__(DTime), float(1)), float(2))));					
				}
				else
				{
					Result = AnimProps[i].End;
					AnimProps.Remove(i, 1);
				}				
			}
			else
			{
				// End:0x1F9
				if(__NFUN_254__(AnimProps[i].Type, 'linear'))
				{
					// End:0x1D7
					if(__NFUN_176__(Timeleft, AnimProps[i].Duration))
					{
						speed = __NFUN_172__(__NFUN_175__(AnimProps[i].End, AnimProps[i].Init), AnimProps[i].Duration);
						DTime = __NFUN_171__(speed, Timeleft);
						Result = __NFUN_174__(AnimProps[i].Init, DTime);						
					}
					else
					{
						Result = AnimProps[i].End;
						AnimProps.Remove(i, 1);
					}
				}
			}
			Progress = Result;
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
