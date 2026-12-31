Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683408;
	b=21Wo68lv9+x+slljfBM9P7jAFux9RDNyiyJTNJ9nGkKCo4YKHQEUhAZ6mRHVBZei8e12
	 FSeFbJX6mI97f4L/A2zGq5G0j5fOFTOXmO8lcAjAmm9pPgLVkso9NqK4Oarqq8s3maGp7
	 8Ne1+VVyx1p9BnrYGojZRpL9BPGMERQ8M4yJdzrPm9YJWvIp4gnl4AhXyN8031FLmU7i/
	 up+JcikneBf6n+swG5vFcjulegfGrKU8jUi2gydnivkStnKJ3HUNiNfj7DcDJto6JR39U
	 e7b1lYpOvd7bLs2KhpsQjN1+WlSkwPsfkmCwv8TJUbeAG5YNlaJPF1aGsoResEBn1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NLj8mPXG6KkhVkAZODgOnrKgEqPEXm5+r9flCvMMCJU=;
	b=bAs+9b8pNR6ND+WwvgZ33gC7ybmGO8avhczClipRRPjggWSTEDSrPYdeFtIMvdr37CPG
	 y1wSdS9OFclI/DmQLQIj+g4R7mZcp0lbJGce3Udak0g5VXk3bZR0aHXVAnG/tiFe1/hnE
	 PtfVTLvbWZx3SPQSZlD2OjoMUw56NOLpmxe0ZBP/9iBxNnsjo7oql5+Gp1FPJvmbTmkPb
	 uJv+hm6eqcoyG6+ck5Phj8PeAOpnLv+8iWmIi6EakT5xUkSOwI3XBj7jEW9HSFlKwRkjl
	 l+6VQnIMJPIoo/IIuewzLXAPjNvfeLvDFM/XtU4Yk4JFMYpN4Ymy+mBuj36zEFPA/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5s0R1Mz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD214606A688
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD214606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5s0R1Mz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683408; x=1830219408;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=NLj8mPXG6KkhVkAZODgOnrKgEqPEXm5+r9flCvMMCJU=;
  b=S5s0R1Mzg0bzer6Ds54YwytwNulOO53rR+kuvja766H9+TkQ2JDzxInK
   4NHVm5OzD+AQPp4Q6VK1VcnT2nZYQ9Lc1dbyGBz43Arb8rCawmwexeSIR
   LFmqEAEUkzD8oixjqbfJ4zTc/bz0xnn3O4DgSuCQ0zYzq3/1uth/T2dMY
   P+Pat6C6J25L/idhjJjt4kYTg9PM/AQgpN7jT4VzkmYG1gwlI4ekGGfMf
   XVANL+/T02mwUlkXzZdM6YHAiXHdDPm2yf7eRHwrb8OGoQBBe9qaQBeo3
   yni+6Fc3PTkH0puzvtLXQm1XKspWJJTD5DBpWn5b8rPilSjLavSvBM2cB
   w==;
X-CSE-ConnectionGUID: EvHPfYwMRSuCMUhxJzIG6w==
X-CSE-MsgGUID: gEiUnMkpTdaYuIXRK/yDuw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7602494"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7602494"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:16:47 -0800
X-CSE-ConnectionGUID: t/XWtMg7Rr+xpwSfwPKojA==
X-CSE-MsgGUID: g6wjqlegQiOBK3pzZCkNVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17993782"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 18:16:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5id-000000000DQ-1nZf;
	Thu, 31 Dec 2026 02:16:43 +0000
Date: Thu, 31 Dec 2026 03:15:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20:
 xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...
Message-ID: <20261231030512.UmCmYAyY-lkp@intel.com>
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
commit: 146f25b40ce4b97b193ec19ae747629e44dfdce9 drm/xe/pf: Add locked vari=
ants of VRAM configuration functions
date:   10 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231030512.UmCmYAyY-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 146f25b40ce4 ("drm/xe/pf: Add locked variants of VRAM configuratio=
n functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231030512.UmCmYAyY-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:415:1-20: pf_push_vf_cfg() as=
serts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_s=
riov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex=
(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:450:1-20: pf_get_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_set_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:850:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:861:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:893:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1198:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1209:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1240:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1468:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1479:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1613:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1804:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1823:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2013:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2052:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2088:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) =
is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_ho=
ld_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2228:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2266:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2302:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(g=
t) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must=
_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2473:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2560:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +1754 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d Michal Wajdeczko 2024-04-15  1736 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1737  /**
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1738   * xe_gt_sriov_pf_config_=
bulk_set_lmem_locked() - Provision many VFs with LMEM.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1739   * @gt: the &xe_gt (can't=
 be media)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1740   * @vfid: starting VF ide=
ntifier (can't be 0)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1741   * @num_vfs: number of VF=
s to provision
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1742   * @size: requested LMEM =
size
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1743   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1744   * This function can only=
 be called on PF.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1745   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1746   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1747   */
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1748  int xe_gt_sriov_pf_config=
_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1749  					       unsigned int =
num_vfs, u64 size)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1750  {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1751  	unsigned int n;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1752  	int err =3D 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1753 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18 @1754  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1755  	xe_gt_assert(gt, xe_devi=
ce_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1756  	xe_gt_assert(gt, IS_SRIO=
V_PF(gt_to_xe(gt)));
ffab82b062a8e7 Michal Wajdeczko 2025-07-13  1757  	xe_gt_assert(gt, xe_gt_i=
s_main_type(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1758  	xe_gt_assert(gt, vfid);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1759 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1760  	if (!num_vfs)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1761  		return 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1762 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1763  	for (n =3D vfid; n < vfi=
d + num_vfs; n++) {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1764  		err =3D pf_provision_vf=
_lmem(gt, n, size);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1765  		if (err)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1766  			break;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1767  	}
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1768 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1769  	return pf_config_bulk_se=
t_u64_done(gt, vfid, num_vfs, size,
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1770  					   pf_get_vf_config_=
lmem,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1771  					   "LMEM", n, err);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1772  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1773 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1774  /**
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1775   * xe_gt_sriov_pf_config_=
bulk_set_lmem() - Provision many VFs with LMEM.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1776   * @gt: the &xe_gt (can't=
 be media)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1777   * @vfid: starting VF ide=
ntifier (can't be 0)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1778   * @num_vfs: number of VF=
s to provision
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1779   * @size: requested LMEM =
size
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1780   *
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1781   * This function can only=
 be called on PF.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1782   *
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1783   * Return: 0 on success o=
r a negative error code on failure.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1784   */
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1785  int xe_gt_sriov_pf_config=
_bulk_set_lmem(struct xe_gt *gt, unsigned int vfid,
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1786  					unsigned int num_vfs=
, u64 size)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1787  {
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1788  	guard(mutex)(xe_gt_sriov=
_pf_master_mutex(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1789 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1790  	return xe_gt_sriov_pf_co=
nfig_bulk_set_lmem_locked(gt, vfid, num_vfs, size);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1791  }
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1792 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1793  /**
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1794   * xe_gt_sriov_pf_config_=
get_lmem_locked() - Get VF's LMEM quota.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1795   * @gt: the &xe_gt
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1796   * @vfid: the VF identifi=
er (can't be 0 =3D=3D PFID)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1797   *
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1798   * This function can only=
 be called on PF.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1799   *
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1800   * Return: VF's LMEM quot=
a.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1801   */
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1802  u64 xe_gt_sriov_pf_config=
_get_lmem_locked(struct xe_gt *gt, unsigned int vfid)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1803  {
146f25b40ce4b9 Michal Wajdeczko 2026-02-18 @1804  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1805  	xe_gt_assert(gt, IS_SRIO=
V_PF(gt_to_xe(gt)));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1806  	xe_gt_assert(gt, vfid);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1807 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1808  	return pf_get_vf_config_=
lmem(gt, vfid);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1809  }
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1810 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1811  /**
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1812   * xe_gt_sriov_pf_config_=
set_lmem_locked() - Provision VF with LMEM.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1813   * @gt: the &xe_gt (can't=
 be media)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1814   * @vfid: the VF identifi=
er (can't be 0 =3D=3D PFID)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1815   * @size: requested LMEM =
size
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1816   *
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1817   * This function can only=
 be called on PF.
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1818   */
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1819  int xe_gt_sriov_pf_config=
_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u64 size)
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1820  {
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1821  	int err;
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1822 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18 @1823  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1824  	xe_gt_assert(gt, xe_devi=
ce_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1825  	xe_gt_assert(gt, IS_SRIO=
V_PF(gt_to_xe(gt)));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1826  	xe_gt_assert(gt, xe_gt_i=
s_main_type(gt));
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1827  	xe_gt_assert(gt, vfid);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1828 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1829  	err =3D pf_provision_vf_=
lmem(gt, vfid, size);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1830 =20
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1831  	return pf_config_set_u64=
_done(gt, vfid, size,
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1832  				      pf_get_vf_confi=
g_lmem(gt, vfid),
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1833  				      "LMEM", err);
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1834  }
146f25b40ce4b9 Michal Wajdeczko 2026-02-18  1835 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
