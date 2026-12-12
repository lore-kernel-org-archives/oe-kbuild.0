Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101169;
	b=l0GxbzdoXwiRiR0kUuF+HRCW+Hsf89uwmxW/HcAyom7wpGPrWksvKE3VupSKj3D8fLj+
	 hAIE4O8OFBUDqWvkU5w2aaSP81qrLIbo8TnrFmJX9/41dzk+zkjOUwukcmMr/6hxwkPRU
	 imW03vASgX+LV9skFVLC75JLT5OTLZfI+e8QusnFv8BagUzECbIq1tMTjobQwsemUT/mS
	 dWMtEgcO55p8jJcFRIpqDgj//Ln3TjCiNXK6mEyB+9vNXsRckMyPAWgd9+PRGN5XD3zzS
	 II7KQ4GGPuQh6e1G617G0eBCr7j1Xl8HIdA3H3YqbEeTrEbXcLvTab6J4hK+44RfA5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101169;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=N3nItKGiz9aprnJOXAQ6yKtvprEf02LSO19V/nPdQHI=;
	b=csK3pGzHKzUxR/TAF3mVLvNanmuJVg3TMOZQWcdoMZx4SYr23b06DsJk5YyRY64c/OAB
	 4m5IoyFHWzOVlbTsIp5pwKK7UTsx0Rok1ZeFbmNoscIcD0lR8vjGAVEYXsYdYVlcywgsa
	 hiAI8Ei4kFIh3QF0Elg+3mMzGDtwX2v/H+68StnjXogge7q7EC4HJHz+A+RvtXQppUBa6
	 7Z+S3uKEV27W7y/Rcao6hkl2Lxqb6GGvSp6CmCZAUIKZZ+Sflkip5p5+R1e5bDenachiQ
	 RTRKRyVRQKli4LurB5DU8Zx3jYe9m4G6crGjB+zlrB1m7wH+IXcQK5VJaA1u8t3Cbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlLNgCkz;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99C3606A31D
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 18:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlLNgCkz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101168; x=1828637168;
  h=date:from:to:cc:subject:message-id;
  bh=N3nItKGiz9aprnJOXAQ6yKtvprEf02LSO19V/nPdQHI=;
  b=mlLNgCkzFuQx19jm6kugvX48T/KN7/qpv8v50iJDHQ2BFHZutzO4Dzk1
   9JdiZxAZLSb6nGm8gaBxcL4yF3S+JaSxyy/O8XaiRUNxvEsb7BJO/E3n/
   Tpomor2/j6EimcaHUO0ajFpwS1DNUiBOVx4dnVIM9x8m4R7c8Ncxa3YVq
   Wl+jKsMKSmBaaIaT8RGZzVmMp2FYwUsCXa+UswNOKI/FoXn5Eon6yR/9h
   bKNJcjxEOygE0auQUAy/lGciI/+sut1DEcso2yOG9DnktSLhZWFXVTwfv
   f29K+YUU2fbKpEMK1PVmn58hD167ReWBPCrcVFua0224kNGJpAVUuwmZt
   g==;
X-CSE-ConnectionGUID: VbRIIGkkTD6/6tDSxDMXZw==
X-CSE-MsgGUID: i7PfX+yES86nJEsky21xWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="5985633"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5985633"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:46:07 -0800
X-CSE-ConnectionGUID: j2kkP2MPR2yH4At9qDfCQg==
X-CSE-MsgGUID: KITHH1V2RqSJ3cOEJJHmbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15967199"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 10:45:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcS6R-000000002DN-3Hve;
	Sat, 12 Dec 2026 18:45:51 +0000
Date: Sat, 12 Dec 2026 19:45:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [rcu:dev 54/66] kernel/rcu/rcutorture.c:4683:24-27: ERROR:
 reference preceded by free on line 4681
Message-ID: <20261212194402.KC1ELNic-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kunwu Chan <kunwu.chan@gmail.com>
CC: Joel Fernandes <jfern@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git dev
head:   b26c5a67f0fb212162fe1d7052301f2a64832b90
commit: 5604fd390a120aa682aedf2c7e8bddec0951d8d5 [54/66] rcutorture: Add KASAN aux-stack self-test
:::::: branch date: 3 hours ago
:::::: commit date: 3 hours ago
config: nios2-randconfig-r2100-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212194402.KC1ELNic-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261212194402.KC1ELNic-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/rcu/rcutorture.c:4683:24-27: ERROR: reference preceded by free on line 4681

vim +4683 kernel/rcu/rcutorture.c

d2818df168b2c80 kernel/rcutorture.c     Paul E. McKenney 2013-04-23  4647  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4648  /*
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4649   * Trigger a KASAN use-after-free report after draining a callback. Check
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4650   * "Last potentially related work creation" for the callback enqueue stack.
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4651   */
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4652  static noinline void rcu_test_kasan(void)
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4653  {
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4654  	struct rcu_head *rhp;
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4655  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4656  	if (!IS_ENABLED(CONFIG_KASAN_GENERIC)) {
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4657  		pr_alert("%s: !CONFIG_KASAN_GENERIC, not testing KASAN aux stack call_%s()\n",
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4658  			 KBUILD_MODNAME, cur_ops->name);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4659  		return;
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4660  	}
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4661  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4662  	if (!cur_ops->call || !cur_ops->cb_barrier) {
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4663  		pr_alert("%s: %s has no callback/barrier ops, skipping KASAN test\n",
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4664  			 KBUILD_MODNAME, cur_ops->name);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4665  		return;
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4666  	}
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4667  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4668  	rhp = kmalloc_obj(*rhp);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4669  	if (!rhp) {
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4670  		pr_alert("%s: KASAN aux-stack test skipped: allocation failed\n", KBUILD_MODNAME);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4671  		return;
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4672  	}
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4673  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4674  	pr_alert("%s: WARN: KASAN aux-stack call_%s() test starting.\n",
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4675  		 KBUILD_MODNAME, cur_ops->name);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4676  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4677  	/* Keep the rcu_head allocated until all callbacks have completed. */
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4678  	cur_ops->call(rhp, rcu_torture_leak_cb);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4679  	cur_ops->cb_barrier();
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4680  
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28 @4681  	kfree(rhp);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4682  	/* Intentional use-after-free to display the recorded enqueue stack. */
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28 @4683  	(void)READ_ONCE(*(u8 *)rhp);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4684  	pr_alert("%s: WARN: KASAN aux-stack call_%s() test complete.\n",
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4685  		 KBUILD_MODNAME, cur_ops->name);
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4686  }
5604fd390a120aa kernel/rcu/rcutorture.c Kunwu Chan       2026-11-28  4687  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
