Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.DynamicShadowInfo.SunControl'
function SunControl()
{
	local @NULL SunLine;

	// End:0x397
	if(__NFUN_130__(SUNActive, __NFUN_119__(Sun1, none)))
	{
		Sun1.__NFUN_267__(__NFUN_215__(PC.ViewTarget.Location, SunPos));
		Pl = __NFUN_277__(HitLoc, HitNorm, PC.ViewTarget.Location, __NFUN_215__(PC.ViewTarget.Location, __NFUN_212__(SunPos, float(10))), true);
		ViewMax = PC.GetViewRotation();
		StartP = __NFUN_215__(PC.ViewTarget.Location, __NFUN_276__(vect(100.0000000, 0.0000000, 0.0000000), ViewMax));
		Sun1.bCorona = true;
		SunLine = __NFUN_216__(Sun1.Location, StartP);
		// End:0x147
		if(__NFUN_119__(Sun2, none))
		{
			Sun2.__NFUN_267__(__NFUN_215__(StartP, __NFUN_214__(SunLine, float(18))));
			Sun2.__NFUN_298__(PC.ViewTarget);
		}
		// End:0x18A
		if(__NFUN_119__(Sun3, none))
		{
			Sun3.__NFUN_267__(__NFUN_215__(StartP, __NFUN_214__(SunLine, float(15))));
			Sun3.__NFUN_298__(PC.ViewTarget);
		}
		// End:0x1CD
		if(__NFUN_119__(Sun4, none))
		{
			Sun4.__NFUN_267__(__NFUN_215__(StartP, __NFUN_214__(SunLine, float(12))));
			Sun4.__NFUN_298__(PC.ViewTarget);
		}
		// End:0x210
		if(__NFUN_119__(Sun5, none))
		{
			Sun5.__NFUN_267__(__NFUN_215__(StartP, __NFUN_214__(SunLine, float(9))));
			Sun5.__NFUN_298__(PC.ViewTarget);
		}
		// End:0x253
		if(__NFUN_119__(Sun6, none))
		{
			Sun6.__NFUN_267__(__NFUN_215__(StartP, __NFUN_214__(SunLine, float(6))));
			Sun6.__NFUN_298__(PC.ViewTarget);
		}
		// End:0x2FA
		if(__NFUN_114__(Pl, PC.ViewTarget))
		{
			// End:0x287
			if(__NFUN_119__(Sun2, none))
			{
				Sun2.bCorona = true;
			}
			// End:0x2A3
			if(__NFUN_119__(Sun3, none))
			{
				Sun3.bCorona = true;
			}
			// End:0x2BF
			if(__NFUN_119__(Sun4, none))
			{
				Sun4.bCorona = true;
			}
			// End:0x2DB
			if(__NFUN_119__(Sun5, none))
			{
				Sun5.bCorona = true;
			}
			// End:0x2F7
			if(__NFUN_119__(Sun6, none))
			{
				Sun6.bCorona = true;
			}			
		}
		else
		{
			Sun1.bCorona = false;
			// End:0x327
			if(__NFUN_119__(Sun2, none))
			{
				Sun2.bCorona = false;
			}
			// End:0x343
			if(__NFUN_119__(Sun3, none))
			{
				Sun3.bCorona = false;
			}
			// End:0x35F
			if(__NFUN_119__(Sun4, none))
			{
				Sun4.bCorona = false;
			}
			// End:0x37B
			if(__NFUN_119__(Sun5, none))
			{
				Sun5.bCorona = false;
			}
			// End:0x397
			if(__NFUN_119__(Sun6, none))
			{
				Sun6.bCorona = false;
			}
		}
	}
	return;
}
