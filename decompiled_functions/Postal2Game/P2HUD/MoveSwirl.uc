Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.MoveSwirl'
function MoveSwirl()
{
	local array<@NULL> curswirl;

	IsActive = 0;
	i = 0;
	J0x0F:

	// End:0x2C2 [Loop If]
	if(__NFUN_150__(i, curswirl.Length))
	{
		// End:0x2B8
		if(__NFUN_129__(curswirl[i].bInActive))
		{
			// End:0x13D
			if(__NFUN_181__(curswirl[i].MoveSpeed, 0.0000000))
			{
				__NFUN_184__(curswirl[i].MoveTime, __NFUN_171__(curswirl[i].MoveTimeDilation, DeltaTime));
				// End:0xAF
				if(__NFUN_177__(curswirl[i].MoveTime, 3.1415927))
				{
					__NFUN_185__(curswirl[i].MoveTime, __NFUN_171__(float(2), 3.1415927));
				}
				curswirl[i].X = __NFUN_174__(curswirl[i].xoff, __NFUN_171__(curswirl[i].MoveSpeed, __NFUN_188__(curswirl[i].MoveTime)));
				curswirl[i].Y = __NFUN_174__(curswirl[i].yoff, __NFUN_171__(curswirl[i].MoveSpeed, __NFUN_187__(curswirl[i].MoveTime)));
			}
			CycleSwirlColor(curswirl[i].Red, curswirl[i].redchange, curswirl[i].redmax, curswirl[i].redmin, DeltaTime);
			CycleSwirlColor(curswirl[i].Green, curswirl[i].greenchange, curswirl[i].greenmax, curswirl[i].greenmin, DeltaTime);
			CycleSwirlColor(curswirl[i].Blue, curswirl[i].bluechange, curswirl[i].bluemax, curswirl[i].bluemin, DeltaTime);
			hitmin = 0;
			CycleSwirlColor(curswirl[i].Alpha, curswirl[i].alphachange, curswirl[i].AlphaMax, curswirl[i].alphamin, DeltaTime,, hitmin);
			// End:0x2B0
			if(__NFUN_130__(__NFUN_154__(int(hitmin), 1), curswirl[i].bHitMinAlpha))
			{
				curswirl[i].bInActive = true;
				// [Explicit Continue]
				goto J0x2B8;
			}
			IsActive = 1;
		}
		J0x2B8:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
