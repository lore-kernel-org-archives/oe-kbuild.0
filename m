Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316923;
	b=ek9HN/98I4GQZxRRRVc4aW7AOfLZMlkQLCbS5i4lhvekIWpyE5TMyoA2N6usN+8YHpYN
	 1Ap5A+aUOPmUA08RtBBwAz3bU/oDoR2Bfw9EadYnDuneYunUHnMlnkCnBS7A61KQNfYJi
	 mkLVjebMwbcoE0+A12vdcbOgFgOK2C1TpFgiuAOrgK5fOAIwrne56J8qjw1MkBYTa9bg6
	 haU+xj2HpORkeeTIXypECn57Wnky7jQyVnGyy14mm94XjRyEyBzrolYuWmwE8DGK6J9qz
	 yxQixbVvbeRZggtvM5LtmN0Re2pM1dZun1QXmfF7n7idxVYnjPP34Xpgzl13Gt/b5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316923;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OCXYkzcsqapbPA8X+fjJwGej0W+bvUj85n0YCpvEl4c=;
	b=3mJf2gOhNIcZYbgiPLfRfKUtHi1Za9dgr39kEX1ngpXLWJbiCFzcRPJ9I04JtdHSSyZo
	 I5C+aUARpfeiF+Rukg4BD+ozv9eScGnRPioEH1LLG/hyrlTX/sDJ4BNvHqk81aw0Ur5UZ
	 JRszQXGsGuBsUhU8zmzSPdIGRHG65vwlaUZMhHgNdWfcigl9db7NJ2/fJyx1nQOxsneQQ
	 949SWYoQQxtdsp1Q6Ffxy81cNP+12QlToaPLLd1ung9iaz+1S5dwOH89G0KWyocaM6ox4
	 28s1IL2LQiyrbE9H2pGAWZHRCiPq8l3ANgpGEmi3+Z3V2WTWerh4HcY0loD+/AKvpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv1mVRsH;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC09606A32C
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 06:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC09606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv1mVRsH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797316918; x=1828852918;
  h=date:from:to:cc:subject:message-id;
  bh=OCXYkzcsqapbPA8X+fjJwGej0W+bvUj85n0YCpvEl4c=;
  b=fv1mVRsHEN99cMNCQQ/N0DonS013YW+m5mQxoWSC+gkFgbJ85M6Rf3k5
   h6bc51WzQJl54m4PDKnZsjUtDsxyYTpxwFPY3chS8kDYE8FKcCCv+yQYa
   KFIcw0SM4q3L3r4hST50WRAmLX+oZt30YQwmkwBLx9aDMh5LCn14Td+Wd
   JXrUZMt3KyEyqbc7kfuAItiR/N0a9lAEtcv3NwJSqu54ZhYpUWt/AJW4g
   9QOJm8QkCw9+y31nKiMZAR4Q6YBZsshc8NOdV/CE2fMTlu1rzHL35nhcB
   Znrr1nlhLcGXohrNfcTA2yHK+vSrQNdnfR+MvCDwyh3kjAP/lQX77jyeM
   g==;
X-CSE-ConnectionGUID: 6d87fe1jRQyE75Oc3d1L0w==
X-CSE-MsgGUID: 9ISwdp6cRCaHOfwWGcR/ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6354225"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6354225"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:33:38 -0800
X-CSE-ConnectionGUID: F3MKBJDqT560Y3amS/jSBw==
X-CSE-MsgGUID: PX/sTOadSXuHNVST1aXtrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16977664"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 22:33:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdM6P-0000000039L-3Aw8;
	Tue, 15 Dec 2026 06:33:33 +0000
Date: Tue, 15 Dec 2026 07:32:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [ppwaskie-cxl:cxl-type2-hotplug 7/9]
 drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error: 'host'
 dereferencing possible ERR_PTR()
Message-ID: <20261215072853.MiOIOlL9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: PJ Waskiewicz <ppwaskie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ppwaskie/cxl.git cxl-type2-hotplug
head:   312757190ed3aaa3e75537311e06113da9deaa26
commit: ef5bb6f762bac8be183d8cc65e1f469d04db1da3 [7/9] cxl/region: Release provider mappings after decommit
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: arm64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215072853.MiOIOlL9-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215072853.MiOIOlL9-lkp@intel.com/

New smatch warnings:
drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error: 'host' dereferencing possible ERR_PTR()

Old smatch warnings:
include/linux/mutex.h:254 class_mutex_try_constructor() warn: passing zero to 'ERR_PTR'
include/linux/device.h:1129 class_device_try_constructor() warn: passing zero to 'ERR_PTR'

vim +/host +4594 drivers/cxl/core/region.c

ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4575  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4576  /* Caller pins both bindings and retains all resources until every ACK succeeds. */
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4577  static int cxl_provider_detach_region(struct cxl_region *cxlr,
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4578  				      struct cxl_endpoint_decoder *cxled)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4579  {
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4580  	struct cxl_decoder *host;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4581  	struct cxl_region *detach;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4582  	int rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4583  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4584  	lockdep_assert_held_write(&cxl_rwsem.region);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4585  	lockdep_assert_held_write(&cxl_rwsem.dpa);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4586  	rc = cxl_provider_validate_path(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4587  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4588  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4589  	set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4590  	rc = cxl_region_invalidate_memregion(cxlr);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4591  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4592  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4593  	host = cxl_provider_host_decoder(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07 @4594  	rc = host->reset_prepare(host);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4595  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4596  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4597  	rc = cxled->cxld.reset_prepare(&cxled->cxld);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4598  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4599  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4600  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4601  	clear_bit(CXL_REGION_F_AUTO, &cxlr->flags);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4602  	__cxl_region_decode_reset(cxlr, 1);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4603  	/* The last target detach drops the switch decoder's region reference. */
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4604  	cxl_region_teardown_targets(cxlr);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4605  	cxlr->params.state = CXL_CONFIG_ACTIVE;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4606  	detach = __cxl_decoder_detach(cxlr, cxled, 0, DETACH_ONLY);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4607  	if (!detach) {
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4608  		set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4609  		return -ENXIO;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4610  	}
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4611  	put_device(&detach->dev);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4612  	cxl_dpa_release_locked(cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4613  	return 0;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4614  }
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4615  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
