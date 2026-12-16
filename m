Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379815;
	b=QRD27uJn+lG384/S5lM6HWlzKXItowzZYE6kRw+gg39hfGZWnlObDpMO4kpKLuNaTqeG
	 wu9zEttEYpQn5hdPk6Ay1Y8MOXXzMXb+ApTtmBlGFPNEXR4Y3SegcOySPRsy2UeEjc+tG
	 AOF285D69/1DWi4SPLomlwAnfAwpaypfEmvuWoE9vt+U80+yp1uz3uQYLdzPi58PrBsQ5
	 ApFolSZQJlmMdyRpMbPVR/4+HYjTVvKdiWKPVib/0wL1M+ECvTm3Hjzriq76164kFcJJO
	 OBrAlEK9QADnTHe5xKPeehafO38SSyhowuKNHFIteAawyw6IroEza7yZA1ocAHWViVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379815;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EGxVPU57SpNccG7ba28Tk0EkxvWxCFN1q/CyZBBmzp8=;
	b=gEwrqxvFwOzsGpdrvq4Ng7brEfHCz9g0xdMc4IDQFfWW1vnCN3mvx7l4VtQyN02OfxMB
	 cTML1M6dexkA6m6U3Ro+XPcAEe8obxzHudYU54UxMXyhCRwW93cmiZN7uxNUdR73fBW5y
	 +lsaPhXT8zNN/ooTWv9EumBGBpf85rOL1f2pyZpU6pdFJ0jSX3vks1Jm1SNwMEuCINott
	 U2E4puhePu7ZRVfg1Tl+muoWXw6m4OfJFPzP2aCKerEeF43WTUXSQ7begDHAE0wsMB2+P
	 non4IJduNiyZ5YIYGvcNvA0/RTMs+ukqj7aP9xQ30dDau6Eyv4K4bV9jy9cRVqzMXHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IfIrv7Lu;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F42606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 00:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IfIrv7Lu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797379815; x=1828915815;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EGxVPU57SpNccG7ba28Tk0EkxvWxCFN1q/CyZBBmzp8=;
  b=IfIrv7LuNH87VI3ncVEaigH39Zz9ccVJUQll8aPO4cTAWo5F0phFdI+c
   hTJlMGwCb1/sgizo6GLO7s4D1kPLDFwT7v+0CUnsTbi0sbXvekeoXWgXP
   /2DlCwLKxQdSlNjt2dkBPQ0B81HbrngTQCkohdk1NI7m+uGvbBQ2/mLIy
   xDlbkyVwApeOazRw1KxbBAS19vSlW2H0J/rRZZVbOrCBiunUo5aQJE+AE
   QfSQ1P56dA6SUcIr2sPsSq2I+y57GS9wiT6eDv976B4Vh4lq3lT0CoxOY
   hsXD61EzQNiwyGbYAtU1GPBV7f6/M56ZMQB6twJyJcWIprSSZrVLkHcUx
   w==;
X-CSE-ConnectionGUID: C/ewwptfQbOc6I92zwmtYA==
X-CSE-MsgGUID: VC65LahPSNqe35t4MM1V3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6331270"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6331270"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:10:14 -0800
X-CSE-ConnectionGUID: Wc0kQH1AQn6cSi5A+mzrhQ==
X-CSE-MsgGUID: PXttZ2CWTMuZpsSDHq69vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17077498"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:10:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcaw-00000000K2h-2PRR;
	Wed, 16 Dec 2026 00:10:10 +0000
Date: Wed, 16 Dec 2026 08:09:15 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261216075108.phJ09Nxh-lkp@intel.com>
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
In-Reply-To: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
References: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: linux-kernel@vger.kernel.org
TO: cgroups@vger.kernel.org
TO: rcu@vger.kernel.org
TO: linux-doc@vger.kernel.org
CC: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>
CC: Randy Dunlap <rdunlap@infradead.org>
CC: Ingo Molnar <mingo@redhat.com>
CC: Peter Zijlstra <peterz@infradead.org>
CC: Juri Lelli <juri.lelli@redhat.com>
CC: Vincent Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>
CC: Steven Rostedt <rostedt@goodmis.org>
CC: Ben Segall <bsegall@google.com>
CC: Mel Gorman <mgorman@suse.de>
CC: Valentin Schneider <vschneid@redhat.com>
CC: K Prateek Nayak <kprateek.nayak@amd.com>
CC: luca abeni <luca.abeni@santannapisa.it>
CC: Yuri Andriaccio <yurand2000@gmail.com>
CC: "Paul E. McKenney" <paulmck@kernel.org>
CC: Frederic Weisbecker <frederic@kernel.org>
CC: Neeraj Upadhyay <neeraj.upadhyay@kernel.org>
CC: Joel Fernandes <joelagnelf@nvidia.com>
CC: Josh Triplett <josh@joshtriplett.org>
CC: Boqun Feng <boqun@kernel.org>
CC: Uladzislau Rezki <urezki@gmail.com>
CC: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
CC: Lai Jiangshan <jiangshanlai@gmail.com>
CC: Zqiang <qiang.zhang@linux.dev>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261214-172915
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261214-sched_dl-v7-2-7f8335bb9521%40linutronix.de
patch subject: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
:::::: branch date: 31 hours ago
:::::: commit date: 31 hours ago
config: xtensa-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216075108.phJ09Nxh-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216075108.phJ09Nxh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216075108.phJ09Nxh-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:58:
   kernel/sched/deadline.c: In function 'sched_dl_try_boundary':
>> kernel/sched/deadline.c:4303:15: error: implicit declaration of function 'sched_rt_global_validate'; did you mean 'sched_dl_global_validate'? [-Wimplicit-function-declaration]
    4303 |         ret = sched_rt_global_validate(period_ns, runtime_ns);
         |               ^~~~~~~~~~~~~~~~~~~~~~~~
         |               sched_dl_global_validate


vim +4303 kernel/sched/deadline.c

da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4270  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4271  #define SCHED_ATTR(_name)					\
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4272  	static struct kobj_attribute sched_attr_## _name =	\
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4273  	__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4274  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4275  DEFINE_MUTEX(sched_dl_update_lock);
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4276  int sched_dl_try_boundary(int *period, int *runtime)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4277  {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4278  	u64 period_ns, runtime_ns;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4279  	int ret;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4280  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4281  	lockdep_assert_held(&sched_dl_update_lock);
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4282  	if (runtime) {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4283  		if (*runtime < 0)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4284  			runtime_ns = RUNTIME_INF;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4285  		else
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4286  			runtime_ns = (u64)*runtime * NSEC_PER_USEC;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4287  	} else {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4288  		runtime_ns = global_dl_runtime();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4289  	}
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4290  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4291  	if (period)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4292  		period_ns = (u64)*period * NSEC_PER_USEC;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4293  	else
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4294  		period_ns = global_dl_period();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4295  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4296  	if (runtime_ns != RUNTIME_INF) {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4297  		if (runtime_ns > period_ns || runtime_ns > MAX_BW)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4298  			return -EINVAL;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4299  	}
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4300  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4301  	sched_domains_mutex_lock();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4302  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14 @4303  	ret = sched_rt_global_validate(period_ns, runtime_ns);
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4304  	if (ret) {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4305  		sched_domains_mutex_unlock();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4306  		return ret;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4307  	}
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4308  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4309  	ret = sched_dl_global_validate(period_ns, runtime_ns);
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4310  	if (ret) {
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4311  		sched_domains_mutex_unlock();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4312  		return ret;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4313  	}
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4314  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4315  	if (period)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4316  		sysfs_dl_period = *period;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4317  	if (runtime)
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4318  		sysfs_dl_runtime = *runtime;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4319  
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4320  	sched_dl_do_global();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4321  	sched_domains_mutex_unlock();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4322  	/*
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4323  	 * After changing maximum available bandwidth for DEADLINE, we need to
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4324  	 * recompute per root domain and per cpus variables accordingly.
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4325  	 */
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4326  	rebuild_sched_domains();
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4327  	return 0;
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4328  }
da8cde88ab2bd01 Sebastian Andrzej Siewior 2026-12-14  4329  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
