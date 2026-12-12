Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.PickMoverPathAndCheckLock'
function PickMoverPathAndCheckLock()
{
	local @NULL Other;

	arot = __NFUN_226__(UseRotation);
	myrot = __NFUN_226__(Vector(Rotation));
	diffvec = __NFUN_216__(Location, UseLocation);
	hingedot = __NFUN_219__(diffvec, myrot);
	doordot = __NFUN_219__(arot, myrot);
	WasOpened = OperateLock(hingedot, Other);
	// End:0x151
	if(__NFUN_242__(WasOpened, true))
	{
		// End:0xBC
		if(__NFUN_130__(bFaceToOpen, __NFUN_132__(__NFUN_130__(__NFUN_179__(doordot, float(0)), __NFUN_176__(hingedot, float(0))), __NFUN_130__(__NFUN_176__(doordot, float(0)), __NFUN_179__(hingedot, float(0))))))
		{
			return false;
		}
		// End:0x108
		if(UseFirstPath(hingedot))
		{
			// End:0x103
			if(__NFUN_129__(__NFUN_130__(bOpen, __NFUN_154__(int(KeyNum), __NFUN_147__(int(SecondPathKeyNum), 1)))))
			{
				KeyUseMin = 0;
				KeyUseMax = SecondPathKeyNum;				
			}
			else
			{
				return false;
			}			
		}
		else
		{
			// End:0x144
			if(__NFUN_129__(__NFUN_130__(bOpen, __NFUN_154__(int(KeyNum), __NFUN_147__(int(NumKeys), 1)))))
			{
				KeyUseMin = SecondPathKeyNum;
				KeyUseMax = NumKeys;				
			}
			else
			{
				return false;
			}
		}
		KeyNum = KeyUseMin;
	}
	return WasOpened;
	return;
}
