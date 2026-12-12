Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerInput.SmoothMouse'
function SmoothMouse()
{
	local float aMouse;

	return aMouse;
	// End:0x19
	if(__NFUN_154__(int(MouseDampingMode), 0))
	{
		return aMouse;
	}
	// End:0x121
	if(__NFUN_180__(aMouse, float(0)))
	{
		__NFUN_184__(ZeroTime[Index], DeltaTime);
		// End:0x85
		if(__NFUN_176__(ZeroTime[Index], MouseSamplingTime))
		{
			__NFUN_184__(SamplingTime[Index], DeltaTime);
			__NFUN_184__(MaybeTime[Index], DeltaTime);
			aMouse = SmoothedMouse[Index];			
		}
		else
		{
			// End:0xEF
			if(__NFUN_130__(bAdjustSampling, __NFUN_151__(MouseSamples[Index], 9)))
			{
				__NFUN_185__(SamplingTime[Index], MaybeTime[Index]);
				MouseSamplingTime = __NFUN_174__(__NFUN_171__(0.9000000, MouseSamplingTime), __NFUN_172__(__NFUN_171__(0.1000000, SamplingTime[Index]), float(MouseSamples[Index])));
			}
			SamplingTime[Index] = 0.0000000;
			SmoothedMouse[Index] = 0.0000000;
			MouseSamples[Index] = 0;
		}		
	}
	else
	{
		MaybeTime[Index] = 0.0000000;
		// End:0x1CB
		if(__NFUN_181__(SmoothedMouse[Index], float(0)))
		{
			__NFUN_161__(MouseSamples[Index], int(SampleCount));
			// End:0x194
			if(__NFUN_177__(DeltaTime, __NFUN_171__(MouseSamplingTime, float(__NFUN_146__(int(SampleCount), 1)))))
			{
				__NFUN_184__(SamplingTime[Index], __NFUN_171__(MouseSamplingTime, float(SampleCount)));				
			}
			else
			{
				__NFUN_184__(SamplingTime[Index], DeltaTime);
				aMouse = __NFUN_172__(__NFUN_171__(aMouse, DeltaTime), __NFUN_171__(MouseSamplingTime, float(SampleCount)));
			}			
		}
		else
		{
			SamplingTime[Index] = __NFUN_171__(0.5000000, MouseSamplingTime);
		}
		SmoothedMouse[Index] = __NFUN_172__(aMouse, float(SampleCount));
		ZeroTime[Index] = 0.0000000;
	}
	SampleCount = 0;
	// End:0x320
	if(__NFUN_151__(int(MouseDampingMode), 1))
	{
		// End:0x2A4
		if(__NFUN_180__(aMouse, float(0)))
		{
			i = 0;
			J0x237:

			// End:0x293 [Loop If]
			if(__NFUN_150__(i, 3))
			{
				__NFUN_161__(sum, int(__NFUN_171__(float(__NFUN_146__(i, 1)), 0.1000000)));
				__NFUN_184__(aMouse, __NFUN_171__(float(sum), OldSamples[i]));
				OldSamples[i] = 0.0000000;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x237;
			}
			OldSamples[3] = 0.0000000;			
		}
		else
		{
			aMouse = __NFUN_171__(0.4000000, aMouse);
			OldSamples[3] = aMouse;
			i = 0;
			J0x2CB:

			// End:0x320 [Loop If]
			if(__NFUN_150__(i, 3))
			{
				__NFUN_184__(aMouse, __NFUN_171__(__NFUN_171__(float(__NFUN_146__(i, 1)), 0.1000000), OldSamples[i]));
				OldSamples[i] = OldSamples[__NFUN_146__(i, 1)];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x2CB;
			}
		}
	}
	return aMouse;
	return;
}
