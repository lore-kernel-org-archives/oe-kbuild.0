Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463005;
	b=AmHqLs9zWZWS99uSS4kJOKAQrreuvhJDSQl4dvZ6bXMrau54iZP0xdeN7T/5dguU7UG4
	 mW5pfct2/4WKbO8YosPHusCnRVIu1gSDkZgnpO6rgjsaMSeEh9e6KypOTTYrQWWXDGtt7
	 BPzflbyG+pO4nMC7RoenwI7VI8rWs3rquTWWR+uxfzUym5Yp7Pl3bsHwnyBXM7V8H98Cl
	 kwUVzWH9LedQVVG+VuI4ZajoYENHLKQ0PikjoLreiN8IZoqMX6p7c56gA3BXeyRr9vv9P
	 N8m/WGwWNVWjJBwk+SOG31qb5kZCCFxFrg4QskoofmPYI9AzL3R3mqe8jXa9ioYIgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463005;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=RdW8fZK1un5e0hRrw98mZD1NhhYMRbqLY9C/ca3TIkg=;
	b=hiyJ763xqLCtlJVIAJrzGLTpX6NV90Y2cTezBCEaspnc0gmYses6j7TRHva61o6jwwQ/
	 Szkr2oMK+BFXtYBkIVLeuIE4FF4sswNeCd+K3RaIL/r0QVnI1z8LEMI7BEIfNDTLW6FYG
	 aGLcvEbQ/i1rQQntPa8jXKjPU0XP1qXIKdewLbs3ykU16XEPMrkgb0Xh+0c8JlIbcKWQo
	 VCHUuQMRuJHwB0pREWS8kT1m2irqZKQpRI5UrboAvJSzHOPv2eKjQ7Q0UytZhZCYJsYkP
	 wUGnqROXl1S0v5EPyLM2Uq+h+BPvOz56rgSawzZMUXBgTcURPe2PBKrTvdreYxLWj6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AtJLACW/";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA37606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 13:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AtJLACW/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798463005; x=1829999005;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RdW8fZK1un5e0hRrw98mZD1NhhYMRbqLY9C/ca3TIkg=;
  b=AtJLACW/1jX9I2fEYkDxYo8u/eoVZnSnokbk/6GhMCKQLBbVDE71aOHC
   1E57GYoVpstqlqOjISUFtCvjnqqhVxqIt0aM2TurRlEgkArB7Qh8eg0XY
   GK3baC+dN+KYerrc1ACvYCUTEQQ1OGblEDvJzyPprOkBUDbZFHPGSyd1V
   K0ZwzeditpkBpL0ACQLIqjDxVW2QRLQpQvgd9BbMtVL1Rz8/rhLq4EIr1
   wq/s52VoKF/I+76tl4lNTGcgWzUcs9FbwNbvxhPY1c2uaGrELZc1Qhlt5
   NLiZ/fv6np6cI6JAwTMd+Xh/FCZNdVF9n5eodyVij/EebdF88VJ/KLSPO
   A==;
X-CSE-ConnectionGUID: rGn5oTSMTueoEAf94orFoQ==
X-CSE-MsgGUID: Ix7pUZieSqSE42MzLJqcEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7284195"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7284195"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 05:03:24 -0800
X-CSE-ConnectionGUID: ZFsepNBZRAqgxuNt0R7TzA==
X-CSE-MsgGUID: ZL4UsPDcT4ScaeV45ME1Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20106568"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 28 Dec 2026 05:03:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiANl-000000003jT-0jb6;
	Mon, 28 Dec 2026 13:03:21 +0000
Date: Mon, 28 Dec 2026 14:02:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in
 fits_capacity()
Message-ID: <20261228135727.JMv5ZSUg-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261227232720.37002-5-qyousef@layalina.io>
References: <20261227232720.37002-5-qyousef@layalina.io>
TO: Qais Yousef <qyousef@layalina.io>
TO: Ingo Molnar <mingo@kernel.org>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Vincent Guittot <vincent.guittot@linaro.org>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Viresh Kumar <viresh.kumar@linaro.org>
CC: Juri Lelli <juri.lelli@redhat.com>
CC: Steven Rostedt <rostedt@goodmis.org>
CC: John Stultz <jstultz@google.com>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>
CC: Tim Chen <tim.c.chen@linux.intel.com>
CC: "Chen, Yu C" <yu.c.chen@intel.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: Qais Yousef <qyousef@layalina.io>

Hi Qais,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Qais-Yousef/sched-cpufreq-Rename-map_util_perf-to-sugov_apply_dvfs_headroom/20261228-022710
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261227232720.37002-5-qyousef%40layalina.io
patch subject: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in fits_capacity()
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261228/20261228135727.JMv5ZSUg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228135727.JMv5ZSUg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261228135727.JMv5ZSUg-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/sched/fair.c:118:58: error: call to undeclared function 'get_actual_cpu_capacity'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                                                                 ^
   kernel/sched/fair.c:118:58: note: did you mean 'em_adjust_cpu_capacity'?
   include/linux/energy_model.h:189:6: note: 'em_adjust_cpu_capacity' declared here
     189 | void em_adjust_cpu_capacity(unsigned int cpu);
         |      ^
>> kernel/sched/fair.c:6244:29: error: static declaration of 'get_actual_cpu_capacity' follows non-static declaration
    6244 | static inline unsigned long get_actual_cpu_capacity(int cpu)
         |                             ^
   kernel/sched/fair.c:118:58: note: previous implicit declaration is here
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                                                                 ^
   2 errors generated.


vim +/get_actual_cpu_capacity +118 kernel/sched/fair.c

4819cc3c808448 Qais Yousef    2026-12-28  106  
6d101ba6be2a26 Olof Johansson 2018-11-25  107  /*
4819cc3c808448 Qais Yousef    2026-12-28  108   * fits_capacity() must ensure that a task will not be 'stuck' on a CPU with
4819cc3c808448 Qais Yousef    2026-12-28  109   * lower capacity for too long. This threshold is the util value at which if
4819cc3c808448 Qais Yousef    2026-12-28  110   * a task becomes always busy it could miss misfit migration load balance
4819cc3c808448 Qais Yousef    2026-12-28  111   * event. So we consider a task is misfit before it reaches this point.
6d101ba6be2a26 Olof Johansson 2018-11-25  112   *
4819cc3c808448 Qais Yousef    2026-12-28  113   * If there's a pressure on this cpu as returned by get_actual_cpu_capacity(),
4819cc3c808448 Qais Yousef    2026-12-28  114   * then use it as-is without threshold as this is a moving target.
6d101ba6be2a26 Olof Johansson 2018-11-25  115   */
4819cc3c808448 Qais Yousef    2026-12-28  116  static inline bool fits_capacity(unsigned long util, int cpu)
4819cc3c808448 Qais Yousef    2026-12-28  117  {
4819cc3c808448 Qais Yousef    2026-12-28 @118  	return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
4819cc3c808448 Qais Yousef    2026-12-28  119  }
60e17f5cef838e Viresh Kumar   2019-06-04  120  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
