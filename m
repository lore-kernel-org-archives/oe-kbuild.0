Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667134;
	b=EAPggSiWHKyMiw7TwkUu2FPqD2UlyVOdGuCKzwvOOIZncNw6a6FqS8KoPwVrEZB/nVKL
	 ibjjz/Aem+1dIjHHFUG+pXSe9pnD8leR2Q8IxLQxQI3dyPW9hLCbmfhQk12ZdooRhBjyF
	 2v5G5TJxe6DrRkAjPtUPV8J8wm7o9oL1sDbc6f0ZBV8ZXUfU36VbqMVFHeMrQUt6HnQaK
	 qEZBHc7WHS9DOpVYZ8V+U+tKFMRd1InKkRNB1FHuKlzcmNxZyBGsRPAfgx/L76WKg3gdI
	 0y9k7TtgYCcYoZ2Rj04OPQSBJS9GJoRZDSOK6jkD5Fr2zlOCa49qpA7IQqBhkDWY3IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wUqHOlrlIjvKk+w7ItKfPsVIfpN1cob6K7obyXeA62Q=;
	b=VnHnXLjNkmq4mLdZMoK3Ik2Tgt+9DRL+lmab7dRz+q4CdNgtisJ/Xya62nUoX4laQunJ
	 XufaSFJV5ScEz/+V4pDNcCDaP4Op/iZM4XaHSXSktdWRXsee5ffgYZcWQgpvaf5xc9gYa
	 eI0nhcqddkqK1TBnwS7L0Dygiv42TO10M1TAh8EFUgqnFLAquO6R2a/ikxnh6vkcVXf3J
	 zsAXfcge+1p1SHbxv8nTeVztxH0eaMwfYEjuJYtXYKStx6NdYeK/sJRiPQ7wgswM4sHS3
	 QDT0HIkSQdjWqCzJG7QSmETiGGSFjE49+5J9+tjb10WSoUj3/jipqOyIeHx3vMEDTeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NEjFguS1;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612FF606A684
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 21:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NEjFguS1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798667134; x=1830203134;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=wUqHOlrlIjvKk+w7ItKfPsVIfpN1cob6K7obyXeA62Q=;
  b=NEjFguS12WFdeBM1sQP8/cLYtaTFztlh+aKxdAxmQ+ySrtvgrDeE+IPC
   Hy5lZgA0ezfZK+c0VXc2MB0WrlR+gmHFaCLkbaPtwi3lfGtN0rS8VXkFM
   L5tfpQ8tS86TxV0PgxxcM9ej8mZ3IWysnT5kUri1p7sadcrhe10mmK/Bg
   +Uv695PhQ5e6N/JxfPMuUvMHz4wj6Bi2zu7w/rU/IVEppwzD4glcn8TTo
   WD0mjDOyObLIF4zHppgCugmhFb/eqZRg//2b6pQ6lf883Dl7JZotboJIu
   EzLuZ/NNB/MyIJ5Tm70tiCLeLt3pijOx4xPF18X91qF62NCAKpUrfkKQL
   g==;
X-CSE-ConnectionGUID: ajyFijsQTZSuG7GJeVAYyQ==
X-CSE-MsgGUID: TX8tdAJgS76y19mCoNLa6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7633695"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7633695"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:45:32 -0800
X-CSE-ConnectionGUID: Rxzvm8DlS2aWhgoH0ojDIg==
X-CSE-MsgGUID: brUFjN2jQqyEbgATYUrIHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20620361"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 13:45:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj1U8-00000000047-42KK;
	Wed, 30 Dec 2026 21:45:28 +0000
Date: Wed, 30 Dec 2026 22:44:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20:
 xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(...
Message-ID: <20261230223554.kH3fs2ef-lkp@intel.com>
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
:::::: branch date: 20 hours ago
:::::: commit date: 1 year, 2 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261230/20261230223554.kH3fs2ef-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 5186df42bd5c ("drm/xe/pf: Add _locked variants of the VF EQ config=
 functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230223554.kH3fs2ef-lkp@intel.com/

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

ac6598aed1b36d Michal Wajdeczko 2024-04-15  1733 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1734  /**
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1735   * xe_gt_sriov_pf_config_=
set_exec_quantum_locked() - Configure PF/VF execution quantum.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1736   * @gt: the &xe_gt
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1737   * @vfid: the PF or VF id=
entifier
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1738   * @exec_quantum: request=
ed execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1739   *
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1740   * This function can only=
 be called on PF with the master mutex hold.
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1741   * It will log the provis=
ioned value or an error in case of the failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1742   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1743   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1744   */
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1745  int xe_gt_sriov_pf_config=
_set_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1746  						  u32 exec_quantum)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1747  {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1748  	int err;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1749 =20
5186df42bd5c48 Michal Wajdeczko 2025-10-30 @1750  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1751 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1752  	err =3D pf_provision_exe=
c_quantum(gt, vfid, exec_quantum);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1753 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1754  	return pf_config_set_u32=
_done(gt, vfid, exec_quantum,
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1755  				      pf_get_exec_qua=
ntum(gt, vfid),
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1756  				      "execution quan=
tum", exec_quantum_unit, err);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1757  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1758 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1759  /**
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1760   * xe_gt_sriov_pf_config_=
set_exec_quantum() - Configure PF/VF execution quantum.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1761   * @gt: the &xe_gt
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1762   * @vfid: the PF or VF id=
entifier
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1763   * @exec_quantum: request=
ed execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1764   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1765   * This function can only=
 be called on PF.
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1766   * It will log the provis=
ioned value or an error in case of the failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1767   *
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1768   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1769   */
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1770  int xe_gt_sriov_pf_config=
_set_exec_quantum(struct xe_gt *gt, unsigned int vfid,
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1771  					   u32 exec_quantum)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1772  {
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1773  	guard(mutex)(xe_gt_sriov=
_pf_master_mutex(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1774 =20
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1775  	return xe_gt_sriov_pf_co=
nfig_set_exec_quantum_locked(gt, vfid, exec_quantum);
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1776  }
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1777 =20
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1778  /**
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1779   * xe_gt_sriov_pf_config_=
get_exec_quantum_locked() - Get PF/VF execution quantum.
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1780   * @gt: the &xe_gt
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1781   * @vfid: the PF or VF id=
entifier
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1782   *
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1783   * This function can only=
 be called on PF with the master mutex hold.
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1784   *
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1785   * Return: execution quan=
tum in milliseconds (or 0 if infinity).
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1786   */
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1787  u32 xe_gt_sriov_pf_config=
_get_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid)
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1788  {
5186df42bd5c48 Michal Wajdeczko 2025-10-30 @1789  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1790 =20
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1791  	return pf_get_exec_quant=
um(gt, vfid);
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1792  }
5186df42bd5c48 Michal Wajdeczko 2025-10-30  1793 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
