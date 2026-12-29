Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551728;
	b=UcZ0X9unWmmkOVtu/ZifCjA7raf1cuv0y5OxkpoqjBPIU2a88Kq3FzoVycWnPAQ5enej
	 lJn530DMYNLAsBPOGjm2/usA/nh1qzyXKTZ749wuO4QlJJvtt1VWk1z89iYQ/JP56LeYt
	 1t3liBqhvoO5tKE9eHXHofYAvdTg3Nkpoz5SCBm8e0GSrbTr+yyTs018Y2bdR40ulJGqd
	 2T/gy9yF1PyoDNg8JYv0TnkC4/JnJvsQHGO+1K8Q0ojCXIkhqL4CWiDJPy+EFY4A/N3mx
	 c8WJqm9o/vi/OvsJz0sFAWvoV7uCYpJO7uhwijrJiE/wUnfS56ybEv0zyJ/w3t8Xk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rdH1FicnTDiZGb5aZKU2E0V4iG5T68qWKVCJN8knjp0=;
	b=p/TXf8LJKbOvdUTLwADhU1s8jYZVv+/C7BpHMWd5RVKGD6qw9ik63091D2WW5mZFzk+j
	 nfX250GLxr9fycvEtq+oqDLcgCVWYMaQ1wMizJjztpozi1vpIUtJOBADXiYEMlzyneUET
	 /2NFAkwFnKKURAW1z+Yt1UeQZXeir1vVfuv/s5OGdl1h2eEOMs0xnSeSYgtUbBBVxAWbH
	 LzUGyg2+OCmodDbOp98p83GLuLmpDVfQ2jaL3h5l4Wp/Q/ER2pNPi5OjOn/+yVKAODbxq
	 /JbGmgIVlRxljBomQdCRQHtfwATg8Q1MQ1Joh1am7l3nbhGThcWhAgF2I/gVMwiYKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nd+tElSU;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675EF606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 13:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nd+tElSU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798551728; x=1830087728;
  h=date:from:to:cc:subject:message-id;
  bh=rdH1FicnTDiZGb5aZKU2E0V4iG5T68qWKVCJN8knjp0=;
  b=nd+tElSUjz0gpwN5Mu470PlyzfRNp+vmVaWfIXsaTXdTgobC1b3sySZv
   FENCX/TlKEws0j1PCUeIyY2bjmSYrpdIePPEHy4JTyv/cC3yglVM3k2QN
   2mQJgB8XwN49KapIroFGraQJHXqzry5xvmONjqrakjes4zHtYzlWjIZNo
   kFhfFATTSmdOIkcdPorNP5rTlcQzQwO6u5NiaQJIi0GJpqqgGlkF6BuiP
   sgF35WC62Z2jB8roTastk0qHYeHNZ3RQ5LH5+zQWReJlgeQjSC0W5LANk
   fNUsXWYNLxpVwpK5ijFCSFkX47vJrBofu+xsZqHa3R2xD983GTnvKymhm
   w==;
X-CSE-ConnectionGUID: +4reWmSEScq3qT10IKatQw==
X-CSE-MsgGUID: E7Oah46BQ9yDg3rKW69q0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7497659"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7497659"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:42:02 -0800
X-CSE-ConnectionGUID: eL+5/ilWR3igCZ1Vyj8XLA==
X-CSE-MsgGUID: FEJkFPCSQ2qzexUtOqW1ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20383715"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 29 Dec 2026 05:42:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiXSf-000000004Dv-34E3;
	Tue, 29 Dec 2026 13:41:57 +0000
Date: Tue, 29 Dec 2026 14:41:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20:
 xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...
Message-ID: <20261229143352.0YOzUJOy-lkp@intel.com>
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
CC: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 267deefc46c0fdd7f1931012e2c325955be3eb97 drm/xe/pf: Add _locked variant of the doorbells bulk config function
date:   5 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229143352.0YOzUJOy-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 267deefc46c0 ("drm/xe/pf: Add _locked variant of the doorbells bulk config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229143352.0YOzUJOy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:879:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:890:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:922:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1244:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1255:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1286:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20: xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1532:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1543:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1674:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1817:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1867:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1886:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2187:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2226:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2253:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2420:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2458:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2485:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2685:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2701:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2886:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1417 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1398  
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1399  /**
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1400   * xe_gt_sriov_pf_config_bulk_set_dbs_locked() - Provision many VFs with GuC doorbells.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1401   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1402   * @vfid: starting VF identifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1403   * @num_vfs: number of VFs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1404   * @num_dbs: requested number of GuC doorbell IDs (0 to release)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1405   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1406   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1407   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1408   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1409   */
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1410  int xe_gt_sriov_pf_config_bulk_set_dbs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1411  					      unsigned int num_vfs, u32 num_dbs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1412  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1413  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1414  	int err = 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1415  
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1416  	xe_gt_assert(gt, vfid);
267deefc46c0fdd Michal Wajdeczko 2026-08-07 @1417  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1418  
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1419  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1420  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1421  
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1422  	for (n = vfid; n < vfid + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1423  		err = pf_provision_vf_dbs(gt, n, num_dbs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1424  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1425  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1426  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1427  
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1428  	return pf_config_bulk_set_u32_done(gt, vfid, num_vfs, num_dbs,
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1429  					   pf_get_vf_config_dbs,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1430  					   "GuC doorbell IDs", no_unit, n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1431  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1432  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
