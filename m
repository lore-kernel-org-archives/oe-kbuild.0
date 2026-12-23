Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985760;
	b=dl98K7o5ZzWSM54dJ/FsAeIPEREXg/B94JIIi7Vha5YVYhQpgGqDA65p8lUWHuJsx4rE
	 Egm2Mq3Zj8X6eerKjmeiQno2Xw4Hptn1QKz5ukTZJgkFCsVtBmngEuTM91QJ9De4YcsFE
	 EMRnmyWOJ4dXlpZ55PnQnk/Sus1w+L/B3QkMagDfU+foPyw7y8BncA+7GYEOSyTYs9gqm
	 HICOq4xlYlwuJpki+ddGpML58TFnIN7NPSMTPIlZxK5HXqPNRM1xeKA/vzITZusZVyOuS
	 srxcZ+hXG+jMLSPqCoHNRJLwwmOX41/hHhY4WgyzfO2bDWVbC30S9jGcbSwbt1yn4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985760;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CVrw57SRWdkXFFFqLOi5KvBKLkcLkbccFQWQzUiq1Sw=;
	b=y+LUw1xj5cjGl+cg9GqO69RAp6IqYSgSqWqs/w4YeMCtVPKiP1UksUMDg16S28o7Kmzi
	 /IwQ2risH9yCqBmh5Mzu+ms7JPgZ7kAvPI2N9VEeW7ZcbhK4vCrNEmzY7Kk+0W5Hex3wE
	 5/tqRcPYOVyD0V1EHHMQYQY0FmSxJvYpCu9wvGSwoIGwxlW0AGlHn5z+4TTaL5qQpScJp
	 EBkR3/3HCKT9xO+f6WwbhWkqXJhMFb5VmktZGnme+T7FqoUPFu7tAwLEi4ohPsIVagLLr
	 gmQ4UuHNe/+tNWxUXe25OjecvkZDUXL7+vHAZje94rBaztEwCki4+3DkX5Uumt94cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d3NDYjzU;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C211D606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 00:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C211D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d3NDYjzU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797985759; x=1829521759;
  h=date:from:to:cc:subject:message-id;
  bh=CVrw57SRWdkXFFFqLOi5KvBKLkcLkbccFQWQzUiq1Sw=;
  b=d3NDYjzU0Wlln1X5Heylpz68edrc3bRuLAgZVOhTx40VfY5abdMV86bZ
   4VtihfdddqI46M16HWMP8+bZwjBfr2Mob/F3F5DL4NBcyMY6uf7kBJHBW
   /T7w/bucBEsPvAGDDNL0ZuRtDliDqDBZ7sXgMpMlHgXWCFY1cm+pxU3Yv
   s9OKHtUTHFtspBTlWeWdX+sGUVqISAxzxqUCFyitFMl+Pp7NFguMz1t8j
   O/aJStxqDp89V1FIXNn/ltMOIC7cYyfpSTnI0LSoElOqmvojbqCa8LYKj
   VMHSsThiBN5X/9vagfVK7Mb1BrzoN0c5db+jAEK0+h0dIKaa4GsjiidaR
   w==;
X-CSE-ConnectionGUID: deZj4CTwRfW5IE9aNnxeSw==
X-CSE-MsgGUID: jajAE3CFQg2dIZQ2uV1/Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6960459"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6960459"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:29:18 -0800
X-CSE-ConnectionGUID: x5VANL25QCSeq4sOEP+3aQ==
X-CSE-MsgGUID: 4jhF/w1JTWK2+2OH2VGBnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="20882397"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 16:29:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgAEF-0000000018M-1VQc;
	Wed, 23 Dec 2026 00:29:15 +0000
Date: Wed, 23 Dec 2026 01:28:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [linux-next:master 12621/23625]
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:369:40-42: WARNING opportunity for
 secs_to_jiffies()
Message-ID: <20261223010620.YwcJBbH9-lkp@intel.com>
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
TO: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: Arvind Yadav <arvind.yadav@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
commit: 13c06626da71b9c87587ca4af60aba9937832241 [12621/23625] drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
:::::: branch date: 31 hours ago
:::::: commit date: 3 weeks ago
config: riscv-randconfig-r2109-20261222 (https://download.01.org/0day-ci/archive/20261223/20261223010620.YwcJBbH9-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 13c06626da71 ("drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261223010620.YwcJBbH9-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:369:40-42: WARNING opportunity for secs_to_jiffies()

vim +369 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

dd08ebf6c3525a7 Matthew Brost  2023-03-30  364  
13c06626da71b9c Tejas Upadhyay 2026-12-02  365  static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
13c06626da71b9c Tejas Upadhyay 2026-12-02  366  {
13c06626da71b9c Tejas Upadhyay 2026-12-02  367  	unsigned long decay = mgr->decay_interval_jiffies;
13c06626da71b9c Tejas Upadhyay 2026-12-02  368  	unsigned long period = decay / 8;
13c06626da71b9c Tejas Upadhyay 2026-12-02 @369  	unsigned long floor = msecs_to_jiffies(60 * 1000);
13c06626da71b9c Tejas Upadhyay 2026-12-02  370  
13c06626da71b9c Tejas Upadhyay 2026-12-02  371  	/* Never poll less often than the configured decay itself. */
13c06626da71b9c Tejas Upadhyay 2026-12-02  372  	if (period < floor)
13c06626da71b9c Tejas Upadhyay 2026-12-02  373  		period = min(floor, decay);
13c06626da71b9c Tejas Upadhyay 2026-12-02  374  	return period;
13c06626da71b9c Tejas Upadhyay 2026-12-02  375  }
13c06626da71b9c Tejas Upadhyay 2026-12-02  376  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
