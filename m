Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515346;
	b=NJdJklKI07yC/1CCCfmowH36xNZxj8suzRJgs5H6lIs8+wZppZ2xLDz/UFWxy16S2S3l
	 ULO2wzxm28g3wpJxhNJVwMAQ5RZhT2dd8dX6VZwI9bz4J/2/EnN8EvTQFCFU9BTw4k4Eh
	 1QGFBqoDp2mJI9lJI67Lyhvc37y1y6qAxn7mGrd6ajy2926LC5S2zTVokALQ69Xq/IV5o
	 4akNiqhroKRyiNnwYHuCzSRZxmSseKWDoXmY7V88K0p1maRZYuIoiZT5s1fBoWc671ldP
	 FOAxMDjzj4HygWnWVknm2YX3tlk8GE4+NU6UQ8zRHFnSxM2rSt3iPgIdaBAPmMn2Izg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZgI5anSaEAXgVTxt44V+ylje87VG08kKU+iOEiaC1mQ=;
	b=xdxtpBeqV7nzHkEYGmaJaPeAq+CLbeM5krs1yObQwwBSgWfEE1o89O3f2Uo6m904ofoZ
	 iTNcPXUNoEXLWozBnjMOKcXFjbMN5gTSyJxO7wjrWolvDZsSakkBRA2qaNtBkzoRR1kyU
	 9JQnOUCOSu3HbKF6svjBGFUQ3k32FhE7dJzEOcU3BoNZQQPayehp9VElAVgJ7xcvKCqmI
	 E35ACE4h52tbyIWFv38xu5b9R3N1CtJj/WPZbkry/mYsdFfQT1bCMIVJkPPhBApoTSAXR
	 tNrt4hA/EVuLVlV6tBu/H/oIMqMQUqLLphgFYoRiwtBxWfc/ScSU+2lVTW4p9YvOpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MtRxmLzf;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4075606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 03:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4075606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MtRxmLzf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798515346; x=1830051346;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=3p/HQj5zPcmVsU/Mk5t+0wriXbuOgy039sM/J3gKRaE=;
  b=MtRxmLzffFv5R0n1jXQvz1o4rANDetKFw7juBPh3lTBLK7iUl/D6ZjID
   cj7rIFyLhvGX5FLMN0MFycQDvB7a+lzfdCENjsmpqbQ7nyvqhoP2sU+4M
   pj66WHdNKJn5DqLENcPL+xSC4zoM9z4fCK/sNF6gl6l0JTNss5m8n+6ND
   zXQTE3SA5Ask6/PBNZagVstmovA+7KGwMNcIHJfrHvXyIylCd4SahciSP
   SOYr7uzr+lwAI1qvdyUA85sr9FB/8zGaQDSrRQxaSGcOCeE9qd8+Q893V
   dtjup2y+HpBs3LeWM57wKa/yaAEP2KaC+f3EyT2prPAlzcLn8XU5fNL+c
   g==;
X-CSE-ConnectionGUID: RzxDWk/yTFioTaEQ1vlqNA==
X-CSE-MsgGUID: 8tY6WEFNQIKGcLDYo0b6Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="365542"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="365542"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:35:45 -0800
X-CSE-ConnectionGUID: Ivlbz3wMRAisoeFytoIPyg==
X-CSE-MsgGUID: hNnD6CscRbWM6hboHnFzKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22088349"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 28 Dec 2026 19:35:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiNzy-0000000042h-03Uj;
	Tue, 29 Dec 2026 03:35:42 +0000
Date: Tue, 29 Dec 2026 04:35:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
 xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mut...
Message-ID: <20261229042846.NdX0O0TB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Pi=C3=B3rkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 83c02a7f4eca41d577ee547bef4245c19a766f7a drm/xe/pf: Add _locked var=
iants of the VF PT config functions
date:   1 year, 2 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 1 year, 2 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229042846.NdX0O0TB-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 83c02a7f4eca ("drm/xe/pf: Add _locked variants of the VF PT config=
 functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229042846.NdX0O0TB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:236:1-20: pf_pick_vf_config()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:367:1-20: pf_push_vf_cfg() as=
serts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_s=
riov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex=
(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:402:1-20: pf_get_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:414:1-20: pf_set_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:741:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:752:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:784:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1043:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1054:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1085:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1297:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1308:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1442:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1789:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1891:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1985:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2070:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +1853 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1836 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1837  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1838   * xe_gt_sriov_pf_config=
_set_preempt_timeout_locked() - Configure PF/VF preemption timeout.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1839   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1840   * @vfid: the PF or VF i=
dentifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1841   * @preempt_timeout: req=
uested preemption timeout in microseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1842   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1843   * This function can onl=
y be called on PF with the master mutex hold.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1844   * It will log the provi=
sioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1845   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1846   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1847   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1848  int xe_gt_sriov_pf_confi=
g_set_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1849  						     u32 preempt_t=
imeout)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1850  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1851  	int err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1852 =20
83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1853  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1854 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1855  	err =3D pf_provision_pr=
eempt_timeout(gt, vfid, preempt_timeout);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1856 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1857  	return pf_config_set_u3=
2_done(gt, vfid, preempt_timeout,
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1858  				      pf_get_preempt=
_timeout(gt, vfid),
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1859  				      "preemption ti=
meout", preempt_timeout_unit, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1860  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1861 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1862  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1863   * xe_gt_sriov_pf_config=
_set_preempt_timeout() - Configure PF/VF preemption timeout.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1864   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1865   * @vfid: the PF or VF i=
dentifier
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1866   * @preempt_timeout: req=
uested preemption timeout in microseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1867   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1868   * This function can onl=
y be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1869   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1870   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1871   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1872  int xe_gt_sriov_pf_confi=
g_set_preempt_timeout(struct xe_gt *gt, unsigned int vfid,
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1873  					      u32 preempt_t=
imeout)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1874  {
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1875  	guard(mutex)(xe_gt_srio=
v_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1876 =20
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1877  	return xe_gt_sriov_pf_c=
onfig_set_preempt_timeout_locked(gt, vfid, preempt_timeout);
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1878  }
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1879 =20
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1880  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1881   * xe_gt_sriov_pf_config=
_get_preempt_timeout_locked() - Get PF/VF preemption timeout.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1882   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1883   * @vfid: the PF or VF i=
dentifier
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1884   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1885   * This function can onl=
y be called on PF with the master mutex hold.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1886   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1887   * Return: preemption ti=
meout in microseconds (or 0 if infinity).
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1888   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1889  u32 xe_gt_sriov_pf_confi=
g_get_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid)
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1890  {
83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1891  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1892 =20
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1893  	return pf_get_preempt_t=
imeout(gt, vfid);
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1894  }
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1895 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
