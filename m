Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649759;
	b=bAVxioFf2XcIpZrTz+2U5AQuL2b6YW7LKNg6kDrtRclOYSbRyN0BMagTYP55vj2XvydE
	 L7GW8UN7HOI6B4IE+vZfCPsLH2T80pmQ7z+KliQO7KoHUb8KZ2RU2XE+lWYPvvMF331m9
	 xEahxllGZKtmgpLS2kjLadpL+AxwD7xnNtghokVYPzBwTKxe7JVGmGCxUwgEkoL66l7tL
	 c0VJcO6mUPqb2PEu3VW8ZelD+CPjt4WUCuz7ymjmb9IFDA0ICLAKeGsIau9yKXcKrW4+j
	 rpHCy0uuAlVCKbBr7xA0qTh4zoZM2wHuqRImA2GFseJd8+I0+13eJ7oaykA4KRNBDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=h26WcYi0oGtBj9Nv8rk2z/MIFO1zevOwbmp9jpZrljQ=;
	b=qEHtMBlnt4DxPJh7LRXafanENWFJ/rWkSpo09FmX/SkkalrKR4c212aAgWkhBsCwMnCZ
	 rNn0HW4cygfNmZ1Bgz0ZhE+EVXnfZKLVCfqo2iZ7irQP4PL4RHIPMSKrFepg3fq57t5lL
	 tBw7o6ztC4WE4VHV3tTNNSvaBPvAqQZ2XoYtGU0wGT5d9A7Y95VUkDXGEWr5RnZbQZJCW
	 Yi8RrWAmnlJEZY4M2BCrOhAqjOGb3XCfQ5hP56PuwDtbgFv1VAC58zT0jevSU5Fc2sqK6
	 +Qp7O10VAL6EoXY2m/mVFxdZPW5IN0reR2yLy7ayM2wYlUqfmdgBTbVJiO7FXJkHp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ckz72ayz;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B81606A32D
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 03:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ckz72ayz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797649757; x=1829185757;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=h26WcYi0oGtBj9Nv8rk2z/MIFO1zevOwbmp9jpZrljQ=;
  b=Ckz72ayzw+RyrAtnsWQFIYD5UO58cqVazUfgZp2RuC0VrC8nWSaPTEe9
   nHvbRBJCZH3cxxlpVuND18BbbyMP3HcfSSi1Jq27auP5gVNSQs/cLZ829
   no1dv+JMG2xWQF7EuWaPQl76gIMQnvxdLcQyCRTmxS6ZYWN6gjjZR1n/s
   sOlsFowbKPVYoxRFa4BYuK5tkQ341X1SEE7/Ilsyvb1WgzF8/R+to6kUS
   l+Tv4VqvnVH2lSitQKY0QUyR8Q6nnF9dAkJ2zRnN39Sc32Ne0+Axkoo68
   lv6jcRAcr0cco5lvOghpHgx4wfqcmqvdZTzctVXmW2nWSouS4CfLfxF8z
   Q==;
X-CSE-ConnectionGUID: Zy1iMiAOQ8GepjYjC3KZhw==
X-CSE-MsgGUID: otnZ9ZWWTQCfqqTfDLDy1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6824647"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6824647"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:09:16 -0800
X-CSE-ConnectionGUID: eA1s9kFGRlqttVW5+K+0iA==
X-CSE-MsgGUID: 9bQeT8zLTCCjJuO5/4LxRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18229635"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 18 Dec 2026 19:09:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xekor-000000004pN-00RT;
	Sat, 19 Dec 2026 03:09:13 +0000
Date: Sat, 19 Dec 2026 04:09:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <20261219040234.XemFsRFp-lkp@intel.com>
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
In-Reply-To: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
References: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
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

[auto build test ERROR on 225ee624ae3a8f070d51f99429a895faa3de765c]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261218-191312
base:   225ee624ae3a8f070d51f99429a895faa3de765c
patch link:    https://lore.kernel.org/r/20261218-sched_dl-v9-2-df55d88fc581%40linutronix.de
patch subject: [PATCH v9 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: arc-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219040234.XemFsRFp-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219040234.XemFsRFp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219040234.XemFsRFp-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/asm-generic/bug.h:31,
                    from arch/arc/include/asm/bug.h:30,
                    from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/linux/cpumask.h:10,
                    from include/linux/smp.h:13,
                    from include/linux/sched/clock.h:5,
                    from kernel/sched/build_policy.c:16:
   kernel/sched/rt.c: In function 'sched_rt_proc_warning':
>> include/linux/printk.h:132:2: error: expected expression before '{' token
     132 | ({                                                      \
         |  ^
   include/linux/printk.h:655:9: note: in expansion of macro 'no_printk'
     655 |         no_printk(fmt, ##__VA_ARGS__)
         |         ^~~~~~~~~
   include/linux/printk.h:669:9: note: in expansion of macro 'printk_once'
     669 |         printk_once(KERN_WARNING pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~
   kernel/sched/rt.c:2864:9: note: in expansion of macro 'pr_warn_once'
    2864 |         pr_warn_once("%s", msg);
         |         ^~~~~~~~~~~~
   In file included from kernel/sched/build_policy.c:52:
   kernel/sched/rt.c:2861:17: error: called object is not a function or function pointer
    2861 |                 "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   kernel/sched/rt.c:2860:21: warning: unused variable 'msg' [-Wunused-variable]
    2860 |         const char *msg =
         |                     ^~~


vim +132 include/linux/printk.h

0a9a8bfd29aa5b Neil Horman        2013-12-23  126  
5264f2f75d8678 Joe Perches        2011-01-12  127  /*
5264f2f75d8678 Joe Perches        2011-01-12  128   * Dummy printk for disabled debugging statements to use whilst maintaining
fe22cd9b7c980b Aaron Conole       2016-01-15  129   * gcc's format checking.
5264f2f75d8678 Joe Perches        2011-01-12  130   */
fe22cd9b7c980b Aaron Conole       2016-01-15  131  #define no_printk(fmt, ...)				\
069f0cd00df0ab Borislav Petkov    2016-07-05 @132  ({							\
fe22cd9b7c980b Aaron Conole       2016-01-15  133  	if (0)						\
8522f6b760ca58 Geert Uytterhoeven 2024-02-28  134  		_printk(fmt, ##__VA_ARGS__);		\
069f0cd00df0ab Borislav Petkov    2016-07-05  135  	0;						\
069f0cd00df0ab Borislav Petkov    2016-07-05  136  })
5264f2f75d8678 Joe Perches        2011-01-12  137  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
