Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388817;
	b=L4oiHUDqH2GlZoV78gZjFtH+CFCLVn8xAFnZsG3Ju0WTl5l0NlFrRlxyrhNVEmuNoJ/g
	 lu3uhEVQ3jBFD5mI/B4e5R6TEWfw9IoeFL8HMDe+Wzmbz/0Qv6U+fAZ8r5bSbVGucxJfz
	 EcYLV1UIYFhW0PDfwIXxIvnXkxvQJl4rPOYl0+xUX/Sat5tc0/J5pJNedB71XzCLVB9Us
	 y6mNpqy+lKTb1rGsKHoFifn2N7KS/ukXjsGmZMBiA8pZENhskDsBxz+p/vSWUnQ8oyWAR
	 2lCprWP5NGoIj48SS6f/EfSRDGc0szZgxrkxBjfdVuYNrC1EnCAuxElj3dXCi0mYaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388817;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=k9/ar/ii3AiIeIlq4CYJPl832xQCZHFAa8Aalz4ZXwI=;
	b=aJn42mmXywfovTvLCfyNOcRM9sxILV/yqAUm0zV5l3g+OvzZn1ya/jkBfNyFJuFgbB+n
	 QVlOOEgQ5zhV5TlEFkcwEwdkPlpZ8bPUu5yW0sAxTrXRn0nYC1qE+s30JH2O8EOTFqiBl
	 x+dy9pD5fK2L2+E68tjzHGcxQqnE2Iy8S3jj19W22UzBrk1No258BbwSNmF2vKIpWj5v2
	 uyxEgc1ZidttHuO/zDUD2hrW1o0MHJ8zayk+mObTZGD8uGCft5Z+DlT4PD2WQZ0VA6YUT
	 c+FzX+OjA/HzLWY8GYUZN9TbW7QLLP+0xI38f62nggc53eDklclr+S19hg4DibpmFeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSXdFDiV;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E0D606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 16:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSXdFDiV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798388817; x=1829924817;
  h=date:from:to:cc:subject:message-id;
  bh=k9/ar/ii3AiIeIlq4CYJPl832xQCZHFAa8Aalz4ZXwI=;
  b=aSXdFDiVrRd3R9ONXBBZzz2sFSN9JrPk9Dp8ddp3p4Ggknvt6mB7rFEw
   vqfVUI4s88cLJCBUpqrFOUlWYdbE4pmx1hZ9lC685o3uGK04yO1JJa4Pm
   kiUok+WDQo4LQvTitF+WMund4kOX9A+31fxdz6Z/2iN9dDvu8SMx77XEb
   dWQT9/F4Dc+dejoNf4c77mZmYFF5rGUy4uxjI5JBNw4Z6iicAmHO3pgc9
   XU5vU/wqiQn7TWkX1VSUVm75/9OSgYi3Jo3LYjqUBic/6j3Y6JOA7jmRX
   0gDcP7bp9xKwbVVoPZp3Me/kfvvb3CSHZF5Jrgd28olfDlYhAaZ1mZlsV
   Q==;
X-CSE-ConnectionGUID: VRxdxLcMRYOubYnd3lGVcw==
X-CSE-MsgGUID: U9KewXS2Sf6kRN4YQR1gkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7367804"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7367804"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 08:26:56 -0800
X-CSE-ConnectionGUID: SxNIi0n/S+OAe956crJqyQ==
X-CSE-MsgGUID: mIz11VW8QgmgEZG6yhntQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="17879006"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 27 Dec 2026 08:26:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhr5A-000000003Qd-0ngs;
	Sun, 27 Dec 2026 16:26:52 +0000
Date: Sun, 27 Dec 2026 17:26:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [net:main 91/117] drivers/ptp/ptp_chardev.c:27:1-20:
 ptp_extts_enable() asserts &ptp->pincfg_mux is held but lacks
 __must_hold(&ptp->pincfg_mux) or __must_hold_shared(&ptp->pincfg_mux); check
 prototype
Message-ID: <20261227172245.sc1M5gsN-lkp@intel.com>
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
CC: netdev@vger.kernel.org
TO: Ahmad Byagowi <ahmadexp@gmail.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: James Clark <jjc@jclark.com>
CC: Vadim Fedorenko <vadim.fedorenko@linux.dev>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/davem/net.git main
head:   38541e1876059ae879107224d2e9e86d11bb7504
commit: 23f8efe639dd6bcae3097b6c66dadb43d7ab58b8 [91/117] ptp: shut down enabled unassigned EXTTS channels on unregister
:::::: branch date: 16 hours ago
:::::: commit date: 18 hours ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227172245.sc1M5gsN-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227172245.sc1M5gsN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/ptp/ptp_chardev.c:27:1-20: ptp_extts_enable() asserts &ptp->pincfg_mux is held but lacks __must_hold(&ptp->pincfg_mux) or __must_hold_shared(&ptp->pincfg_mux); check prototype

vim +27 drivers/ptp/ptp_chardev.c

d94ba80ebbea17 Richard Cochran 2011-04-22  19  
23f8efe639dd6b Ahmad Byagowi   2026-12-19  20  int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
23f8efe639dd6b Ahmad Byagowi   2026-12-19  21  		     bool enable)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  22  {
23f8efe639dd6b Ahmad Byagowi   2026-12-19  23  	struct ptp_clock_info *info = ptp->info;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  24  	unsigned int chan = req->extts.index;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  25  	int err;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  26  
23f8efe639dd6b Ahmad Byagowi   2026-12-19 @27  	lockdep_assert_held(&ptp->pincfg_mux);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  28  	if (info->n_ext_ts <= 0 || chan >= info->n_ext_ts)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  29  		return -EINVAL;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  30  
23f8efe639dd6b Ahmad Byagowi   2026-12-19  31  	err = info->enable(info, req, enable);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  32  	if (!err)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  33  		__assign_bit(chan, ptp->extts_enabled, enable);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  34  
23f8efe639dd6b Ahmad Byagowi   2026-12-19  35  	return err;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  36  }
23f8efe639dd6b Ahmad Byagowi   2026-12-19  37  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
