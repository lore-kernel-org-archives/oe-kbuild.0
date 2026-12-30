Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616873;
	b=B7L4uLneJobSaAkvsqbj+L+hTmw8U95D929ftF1t3kLiJZdK7lCZAolf4ldCdH3YqFfD
	 00Ocu9xtv4Tct9+yNhf7B7pmoS96/Cp9MjkJcwwXasWVlolQViadN5FruBmCYateZFui/
	 HB1Uovf2V4w1O4Tya7QG+rFp3UuARfN7SwHsOfQ17lvTJVe1MrSPWU2gUgStf/IGTg6rl
	 ingff1yk2UuIa1BWlWt4U+wcc8lKQxX4LwvYs9Kwt0itMkqJg+6sYLTkqh+P20DPBzxjc
	 9e4SBD1bqchfj1tYU0fp0lVd86ghIPwQJOgWVSeedWQ3lnzL+1zc/U/IS6aHE2eHYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616873;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6O6Oh/m4RWYCh5zhoZATc/LRsGDc/JdFa4JIKgUzBxA=;
	b=gOnqR/CFilqn48iphWSOJWER+GInnRbV1hKh+v8+pymH4wOnl3TPxUPLfVGS32s8r54H
	 fm47OFfRm8YK1F61EcbM19L+qhY2uTzXLcuh2/HHNnuZY2TG4MbwbUCkAAuTX7AP+iKxF
	 6yFT/v0UP+wX/YmKb/TmsEk7LntyMUfJDGs418sXae6D/e9XSFthnShJAH1QojolCWgFK
	 DyYc4BbJJgLBJP+xDrgqY0orzlqR3+SCNI7yfPsn+TBzjA3rBBjKJ5ujmKWDodn7B+8Df
	 eRS6JShCoCs/4Dtl6xS5982aoYHQ/TuDUvtkenfL1RX5FHDT4qTagEaAD+jy22pJyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="h1J5hYM/";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B62D606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 07:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B62D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h1J5hYM/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798616871; x=1830152871;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=6O6Oh/m4RWYCh5zhoZATc/LRsGDc/JdFa4JIKgUzBxA=;
  b=h1J5hYM/BIuHNzDO7VI7NIDObX2pN6WJfg09tSh7E95Yt0OXCVUKk5A5
   J06TvUzRwpvtRbWVlBK/IFC+RaO96H9wa52GmCecGzAyfpV8AHLg1TpHO
   SLFwKcFC8LnDUI5bwvLuUxDJAY5+1tOm05SwSX27Re7hNs8M9TaZccW8n
   qukVZcnSDCPKvFxFsSFSVaLu2T72w3+QqxmhgVArglZ/NKCKIjfZ9N46w
   k1VUI3eIV4oqr52cZbAaMoDQRvKOfuhoTUCi2Zo9qq9VC1AiwA+xH2P3y
   HAriQ8r/lZLK+3PqxMtJDPjD+Zfq54fTn37Vf2vGRI5eCNcJgaHADavkL
   Q==;
X-CSE-ConnectionGUID: u0ouVsDhQOeRQTX8VArIHQ==
X-CSE-MsgGUID: vnvMKOgoSliAG9FtO1DAqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7554274"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7554274"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 23:47:50 -0800
X-CSE-ConnectionGUID: 9+sKWQikQZeRfKWg+H+cyw==
X-CSE-MsgGUID: 1mEgMMYjRLS8BR/5wY0rKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="21150811"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 23:47:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xioPT-000000004YH-0qZQ;
	Wed, 30 Dec 2026 07:47:47 +0000
Date: Wed, 30 Dec 2026 08:46:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20:
 xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(...
Message-ID: <20261230084146.9VLLSrWm-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 5186df42bd5c483f4762d3be22c85759e9ba4836 drm/xe/pf: Add _locked var=
iants of the VF EQ config functions
date:   1 year, 2 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 1 year, 2 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261230/20261230084146.9VLLSrWm-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 5186df42bd5c ("drm/xe/pf: Add _locked variants of the VF EQ config=
 functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230084146.9VLLSrWm-lkp@intel.com/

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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1789:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1954:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2039:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +1750 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1733 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1734  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1735   * xe_gt_sriov_pf_config=
_set_exec_quantum_locked() - Configure PF/VF execution quantum.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1736   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1737   * @vfid: the PF or VF i=
dentifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1738   * @exec_quantum: reques=
ted execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1739   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1740   * This function can onl=
y be called on PF with the master mutex hold.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1741   * It will log the provi=
sioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1742   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1743   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1744   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1745  int xe_gt_sriov_pf_confi=
g_set_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1746  						  u32 exec_quantum)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1747  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1748  	int err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1749 =20
5186df42bd5c483 Michal Wajdeczko 2025-10-30 @1750  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1751 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1752  	err =3D pf_provision_ex=
ec_quantum(gt, vfid, exec_quantum);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1753 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1754  	return pf_config_set_u3=
2_done(gt, vfid, exec_quantum,
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1755  				      pf_get_exec_qu=
antum(gt, vfid),
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1756  				      "execution qua=
ntum", exec_quantum_unit, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1757  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1758 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1759  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1760   * xe_gt_sriov_pf_config=
_set_exec_quantum() - Configure PF/VF execution quantum.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1761   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1762   * @vfid: the PF or VF i=
dentifier
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1763   * @exec_quantum: reques=
ted execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1764   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1765   * This function can onl=
y be called on PF.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1766   * It will log the provi=
sioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1767   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1768   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1769   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1770  int xe_gt_sriov_pf_confi=
g_set_exec_quantum(struct xe_gt *gt, unsigned int vfid,
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1771  					   u32 exec_quantum)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1772  {
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1773  	guard(mutex)(xe_gt_srio=
v_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1774 =20
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1775  	return xe_gt_sriov_pf_c=
onfig_set_exec_quantum_locked(gt, vfid, exec_quantum);
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1776  }
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1777 =20
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1778  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1779   * xe_gt_sriov_pf_config=
_get_exec_quantum_locked() - Get PF/VF execution quantum.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1780   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1781   * @vfid: the PF or VF i=
dentifier
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1782   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1783   * This function can onl=
y be called on PF with the master mutex hold.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1784   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1785   * Return: execution qua=
ntum in milliseconds (or 0 if infinity).
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1786   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1787  u32 xe_gt_sriov_pf_confi=
g_get_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid)
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1788  {
5186df42bd5c483 Michal Wajdeczko 2025-10-30 @1789  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1790 =20
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1791  	return pf_get_exec_quan=
tum(gt, vfid);
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1792  }
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1793 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
