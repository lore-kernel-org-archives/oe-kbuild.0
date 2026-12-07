Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607513;
	b=Yt6Kg5O+ssZAkAF83W3xslohtYhd9elHcqmBCp1s3QHsscQIzF8YRMWZBaow2PHFzspZ
	 1V8XXjUOmZrWm6SmcdAQ5mSbgAuzv6p9XDNhYMm66b7uXnv/UDuf+WPnmKheh3vZyAmPC
	 IAy6FfEKH1wGSYmSYJO83kFgwKZDUdpOxYCact2BjYsuM4RPOjw5WnPA9hxwaJ6aVLfuD
	 0ILfpPAohHgS/8DmapygL8wPlc/15MnXlJiw9jUQYwlI12i7ebRgD+A+Ry/yYpuxIWdL/
	 7XguREeKuwm4sWvboe1WF4VosYaBcWivS2x72lDYC54vV4nSR8Vypbx1rR5SQ8WzaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dvehNV3Bj5oQihtmGMOcBfMZCS3nOiBF5FpT3dFCMz4=;
	b=vDQypRnbgmyx9fD0IQ192SfiVLqH2AyRbPMIIfYM4l3KAURgAHVOQv3XfptsEDdwT7PC
	 ESpQx7rlgmQyFW+Y93kbiRWOqyRvCEjWojdobdO3wvpyCz+nInNiu0KuUl+RN3/Prn7+e
	 NoCVzKvOWQ6UoalSzryRqpfT5DOGOKP1p4TO7QcQ/DB7JABQ0Bd+sdsJKgPKqv/CsaZS8
	 uF++m2L55VxMZwGwtcmYeqzg14DQ8mdEu28iCS8PzhnYQQYOhDolZJj1YpHJMaqtsvCHR
	 C97w5+FO9phPV60XTeCeH/1qxcQ66MVtGlWCK0jgFY2LroS81TEMkz697H6FumMvoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRaqulVL;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C50606A31F
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 01:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRaqulVL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796607512; x=1828143512;
  h=date:from:to:cc:subject:message-id;
  bh=dvehNV3Bj5oQihtmGMOcBfMZCS3nOiBF5FpT3dFCMz4=;
  b=FRaqulVLkuzDQ/24S4rOA2yIxLFIXeduEN422Bole64clT3HMj28y8V6
   uzOCQd+wUjt45swmQlm1VeTrYmFJ7Q3OKed1j3ge9fTQgf0ACRtaFYU5r
   3BN4cZgpE7BOGiKug+d6NEk+uTz177aiEZOdIsHsTPuRkf8KCrmdCMRFb
   858jGehXXlR+Adc7x4bezCI0a0yQHNayMsRxcJzMbxgmxwNlKIb8fKw2a
   zg5A4GwGL/pChY3CC7ZReEwL5LacBomrLc+WTNVHcqg6NAoohmylgxS0F
   Z2zHRbpOyJcbaKmXF2929bJhmW/toIHvy51sUvIzPtOMWEpebfikQ81XS
   A==;
X-CSE-ConnectionGUID: M3HAkftJT62LuQOe1MuIAQ==
X-CSE-MsgGUID: tqUOlFKZTXG5V2+/slh+3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5433221"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5433221"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:38:32 -0800
X-CSE-ConnectionGUID: psGxCK78R2uyFUbASiwdUA==
X-CSE-MsgGUID: jwI9KMcpSW++Mu3/t1tKzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14902845"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 17:38:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNgS-000000005ME-3vOP;
	Mon, 07 Dec 2026 01:38:28 +0000
Date: Mon, 07 Dec 2026 02:37:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [tip:timers/core 34/53]
 kernel/time/timekeeping.c:2642:undefined reference to `__udivdi3'
Message-ID: <20261207023727.09trtBo2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: x86@kernel.org
TO: David Woodhouse <dwmw@amazon.co.uk>
CC: Thomas Gleixner <tglx@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   180049f0866c8ccafbbfef17176c955bb2de7142
commit: 740289e8596538a6b24ffca848bc4c997fa8bb71 [34/53] timekeeping: Reinstate proportional correction of ntp_error
:::::: branch date: 2 hours ago
:::::: commit date: 15 hours ago
config: i386-randconfig-2101-20261206 (https://download.01.org/0day-ci/archive/20261207/20261207023727.09trtBo2-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207023727.09trtBo2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207023727.09trtBo2-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: kernel/time/timekeeping.o: in function `accumulate_nsecs_to_secs':
>> kernel/time/timekeeping.c:2642:(.text+0x220a): undefined reference to `__udivdi3'


vim +2642 kernel/time/timekeeping.c

8524070b7982d7 John Stultz      2007-05-08  2580  
199d280c884de4 Alex Shi         2020-11-13  2581  /*
1f4f948706bcec John Stultz      2012-07-13  2582   * accumulate_nsecs_to_secs - Accumulates nsecs into secs
1f4f948706bcec John Stultz      2012-07-13  2583   *
571af55a31d365 Zhen Lei         2015-08-25  2584   * Helper function that accumulates the nsecs greater than a second
1f4f948706bcec John Stultz      2012-07-13  2585   * from the xtime_nsec field to the xtime_secs field.
1f4f948706bcec John Stultz      2012-07-13  2586   * It also calls into the NTP code to handle leapsecond processing.
1f4f948706bcec John Stultz      2012-07-13  2587   */
780427f0e113b4 David Vrabel     2013-06-27  2588  static inline unsigned int accumulate_nsecs_to_secs(struct timekeeper *tk)
1f4f948706bcec John Stultz      2012-07-13  2589  {
876e78818def29 Peter Zijlstra   2015-03-19  2590  	u64 nsecps = (u64)NSEC_PER_SEC << tk->tkr_mono.shift;
5258d3f25c76f6 John Stultz      2013-12-11  2591  	unsigned int clock_set = 0;
740289e8596538 David Woodhouse  2026-11-05  2592  	bool crossed = false;
1f4f948706bcec John Stultz      2012-07-13  2593  
876e78818def29 Peter Zijlstra   2015-03-19  2594  	while (tk->tkr_mono.xtime_nsec >= nsecps) {
1f4f948706bcec John Stultz      2012-07-13  2595  		int leap;
1f4f948706bcec John Stultz      2012-07-13  2596  
876e78818def29 Peter Zijlstra   2015-03-19  2597  		tk->tkr_mono.xtime_nsec -= nsecps;
1f4f948706bcec John Stultz      2012-07-13  2598  		tk->xtime_sec++;
1f4f948706bcec John Stultz      2012-07-13  2599  
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2600  		/*
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2601  		 * Skip NTP update if this second was accumulated before,
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2602  		 * i.e. xtime_nsec underflowed in timekeeping_adjust()
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2603  		 */
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2604  		if (unlikely(tk->skip_second_overflow)) {
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2605  			tk->skip_second_overflow = 0;
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2606  			continue;
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2607  		}
78b98e3c5a66d5 Miroslav Lichvar 2018-03-09  2608  
1f4f948706bcec John Stultz      2012-07-13  2609  		/* Figure out if its a leap sec and apply if needed */
5ffa25f573cf52 Thomas Gleixner  2025-05-19  2610  		leap = second_overflow(tk->id, tk->xtime_sec);
6d0ef903e2bda7 John Stultz      2012-07-27  2611  		if (unlikely(leap)) {
7d489d15ce4be5 John Stultz      2014-07-16  2612  			struct timespec64 ts;
6d0ef903e2bda7 John Stultz      2012-07-27  2613  
1f4f948706bcec John Stultz      2012-07-13  2614  			tk->xtime_sec += leap;
1f4f948706bcec John Stultz      2012-07-13  2615  
6d0ef903e2bda7 John Stultz      2012-07-27  2616  			ts.tv_sec = leap;
6d0ef903e2bda7 John Stultz      2012-07-27  2617  			ts.tv_nsec = 0;
6d0ef903e2bda7 John Stultz      2012-07-27  2618  			tk_set_wall_to_mono(tk,
7d489d15ce4be5 John Stultz      2014-07-16  2619  				timespec64_sub(tk->wall_to_monotonic, ts));
6d0ef903e2bda7 John Stultz      2012-07-27  2620  
cc244ddae6d4c6 John Stultz      2012-05-03  2621  			__timekeeping_set_tai_offset(tk, tk->tai_offset - leap);
cc244ddae6d4c6 John Stultz      2012-05-03  2622  
5258d3f25c76f6 John Stultz      2013-12-11  2623  			clock_set = TK_CLOCK_WAS_SET;
6d0ef903e2bda7 John Stultz      2012-07-27  2624  		}
740289e8596538 David Woodhouse  2026-11-05  2625  
740289e8596538 David Woodhouse  2026-11-05  2626  		crossed = true;
740289e8596538 David Woodhouse  2026-11-05  2627  	}
740289e8596538 David Woodhouse  2026-11-05  2628  
740289e8596538 David Woodhouse  2026-11-05  2629  	/*
740289e8596538 David Woodhouse  2026-11-05  2630  	 * Core timekeeper only; aux timekeepers are not covered by the
740289e8596538 David Woodhouse  2026-11-05  2631  	 * timekeeping_max_deferment() wakeup which re-sizes the drain
740289e8596538 David Woodhouse  2026-11-05  2632  	 * each second before it can overshoot.
740289e8596538 David Woodhouse  2026-11-05  2633  	 */
740289e8596538 David Woodhouse  2026-11-05  2634  	if (crossed && tk->id == TIMEKEEPER_CORE) {
740289e8596538 David Woodhouse  2026-11-05  2635  		/* Re-size the proportional ntp_error drain for this second */
740289e8596538 David Woodhouse  2026-11-05  2636  		s64 lsb_sec = ((s64)tk->cycle_interval <<
740289e8596538 David Woodhouse  2026-11-05  2637  			       tk->ntp_error_shift) * NTP_INTERVAL_FREQ;
740289e8596538 David Woodhouse  2026-11-05  2638  
740289e8596538 David Woodhouse  2026-11-05  2639  		tk->err_drain = 0;
740289e8596538 David Woodhouse  2026-11-05  2640  		if (abs(tk->ntp_error) > lsb_sec * TK_NTP_ERR_THRESH) {
740289e8596538 David Woodhouse  2026-11-05  2641  			s32 max_drain = (u64)tk->tkr_mono.clock->mult *
740289e8596538 David Woodhouse  2026-11-05 @2642  					TK_NTP_ERR_MAX_PPM / 1000000;
740289e8596538 David Woodhouse  2026-11-05  2643  
740289e8596538 David Woodhouse  2026-11-05  2644  			tk->err_drain = clamp_t(s64,
740289e8596538 David Woodhouse  2026-11-05  2645  						div64_s64(tk->ntp_error,
740289e8596538 David Woodhouse  2026-11-05  2646  							  lsb_sec * TK_NTP_ERR_HORIZON),
740289e8596538 David Woodhouse  2026-11-05  2647  						-max_drain, max_drain);
740289e8596538 David Woodhouse  2026-11-05  2648  
740289e8596538 David Woodhouse  2026-11-05  2649  			/*
740289e8596538 David Woodhouse  2026-11-05  2650  			 * This accumulation may be running from an idle
740289e8596538 David Woodhouse  2026-11-05  2651  			 * CPU's interrupt (jiffies catch-up). Make sure
740289e8596538 David Woodhouse  2026-11-05  2652  			 * some CPU will honour the per-second deferment
740289e8596538 David Woodhouse  2026-11-05  2653  			 * bound while the drain is active.
740289e8596538 David Woodhouse  2026-11-05  2654  			 */
740289e8596538 David Woodhouse  2026-11-05  2655  			if (tk->err_drain)
740289e8596538 David Woodhouse  2026-11-05  2656  				tick_nohz_claim_do_timer();
740289e8596538 David Woodhouse  2026-11-05  2657  		}
1f4f948706bcec John Stultz      2012-07-13  2658  	}
5258d3f25c76f6 John Stultz      2013-12-11  2659  	return clock_set;
1f4f948706bcec John Stultz      2012-07-13  2660  }
1f4f948706bcec John Stultz      2012-07-13  2661  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
