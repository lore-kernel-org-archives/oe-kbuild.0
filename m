Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398539;
	b=yXobWsqfYisS+yYLOAfu780OtjXHVYP848+uIYAgr2Gl26SH4OUoMKtomkU4VBIiPlQR
	 uiVZ6Dyk8h6RuVMCTYXQmnwVNl6ZndB5wJ20cyRcPn8BXvuANz0qQPyptSYQQ4SmJ+Lf1
	 JIMG++t8rccGQhv7gLu5wnjDrCfF9UQFQzzeg05M7Q+dPprArb1ibvJTr9l2xaFk+z1rA
	 i60i5nKsZKWoWTMTy+VIEd9PGKUFmbuLEmyLdn9f3fEMFfw1d9wkKz1slJdZ26fO3+R2A
	 Vc9GR7wHwyUwyvf15YpBsHxxozexckdqQ+yhhGWo13kBFtM+aUIEdQZVQeFU5fB4E1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BS1caD5D/Qssry4wKK7izZ89mg8KjnbPNotNuP+jCeA=;
	b=QclDSFCXx/lMHyYV1kdyJH8HVtdrIqGZbarYvL+/5/3dg+IuwAA50dj16d8Y4yWcGOFP
	 OfT30JFB6bW14SJ6tM/BLug0sD8PiMAEUXUmZyq12/F7TILvswp5q55afpgzPQzbaC2cr
	 F1sbca6iL4xea1kT07bVo2c3GqmkNa8KRkSMEXt67MdHQCaTLHjWeQPvk8vAnFZKzIXdh
	 JDzhj+WOjtxGUhdCaE38ZnxUU7tvJStKsfS/Fo+8tOSNGJQQc9XEGsKJ3M4U0G6PpwnMA
	 NZMBvRgPkbaOutgKebAJG+04BXAsJXbyKMI50FYKc7o0qtCHBuBx5ngOB61wnBSDHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgbJmK5N;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC53606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 19:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgbJmK5N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798398538; x=1829934538;
  h=date:from:to:cc:subject:message-id;
  bh=BS1caD5D/Qssry4wKK7izZ89mg8KjnbPNotNuP+jCeA=;
  b=UgbJmK5NONAVJOQ60LWlD+78WGCbLesxMGdd+r8d+XdydifZ8aebgVqv
   sShiQNlgOTsVip/ss4183RDhCc+ktsK93acuktB8v8YPVwXMn2jnXnolo
   TdS9v9JKAa+SgNhyiGwB3GOMTKoZDAmFhrvVDV22I/41x7f8LMD1dhUG1
   4TlEzwnyIP/II5Exhx3lHus3dZpYQtp5ebF9I3FrMdroy9zYH//lJamHF
   cUalN+wS2YXu0WsPON55iXY2XXkq2DKvxs39j+M/mhXUf+g+4sBqzEHqr
   f3PkXiFRBFO/N3TyI/9VDRpuRNvrY0dNfStjen8cTZWuYhuNuVv4fiuOU
   g==;
X-CSE-ConnectionGUID: JpRLqaU0Q2G4zOSy6V2dRA==
X-CSE-MsgGUID: E6SYddg2QQ2Gj/NsoX1sIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="6958949"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="6958949"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 11:08:58 -0800
X-CSE-ConnectionGUID: EC1rkuvGQTeFiL/zo0V4pg==
X-CSE-MsgGUID: fUOXf/9GRuSqcIwfxONITQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20784782"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 27 Dec 2026 11:08:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhtby-000000003Sx-1tA4;
	Sun, 27 Dec 2026 19:08:54 +0000
Date: Sun, 27 Dec 2026 20:08:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/media/dvb-core/dvb_frontend.c:2853:1-20:
 wait_dvb_frontend() asserts &adapter->mfe_lock is held but lacks
 __must_hold(&adapter->mfe_lock) or __must_hold_shared(&adapter->mfe_lock)
Message-ID: <20261227200109.m3scG8ZC-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Ricardo Ribalda <ribalda@chromium.org>
CC: Hans Verkuil <hverkuil@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 245019a0836cb5f24efae05cb7b3b0d9c10519d9 media: drivers/media/dvb-core: Refactor dvb_frontend_open locking
date:   6 months ago
:::::: branch date: 3 days ago
:::::: commit date: 6 months ago
config: arm-randconfig-r2108-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227200109.m3scG8ZC-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 245019a0836c ("media: drivers/media/dvb-core: Refactor dvb_frontend_open locking")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227200109.m3scG8ZC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/dvb-core/dvb_frontend.c:2853:1-20: wait_dvb_frontend() asserts &adapter->mfe_lock is held but lacks __must_hold(&adapter->mfe_lock) or __must_hold_shared(&adapter->mfe_lock)

vim +2853 drivers/media/dvb-core/dvb_frontend.c

e8123c85a6fd15 Ricardo Ribalda 2026-06-29  2844  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2845  static int wait_dvb_frontend(struct dvb_adapter *adapter,
245019a0836cb5 Ricardo Ribalda 2026-06-29  2846  			     struct dvb_device *mfedev)
245019a0836cb5 Ricardo Ribalda 2026-06-29  2847  {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2848  	struct dvb_frontend *mfe = mfedev->priv;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2849  	struct dvb_frontend_private *mfepriv = mfe->frontend_priv;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2850  	int mferetry = (dvb_mfe_wait_time << 1);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2851  	int ret = 0;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2852  
245019a0836cb5 Ricardo Ribalda 2026-06-29 @2853  	lockdep_assert_held(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2854  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2855  	if (mfedev->users == -1 && !mfepriv->thread)
245019a0836cb5 Ricardo Ribalda 2026-06-29  2856  		return 0;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2857  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2858  	mutex_unlock(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2859  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2860  	while (mferetry-- && (mfedev->users != -1 || mfepriv->thread)) {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2861  		if (msleep_interruptible(500))
245019a0836cb5 Ricardo Ribalda 2026-06-29  2862  			if (signal_pending(current)) {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2863  				ret = -EINTR;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2864  				break;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2865  			}
245019a0836cb5 Ricardo Ribalda 2026-06-29  2866  	}
245019a0836cb5 Ricardo Ribalda 2026-06-29  2867  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2868  	mutex_lock(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2869  
245019a0836cb5 Ricardo Ribalda 2026-06-29  2870  	return ret;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2871  }
245019a0836cb5 Ricardo Ribalda 2026-06-29  2872  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
