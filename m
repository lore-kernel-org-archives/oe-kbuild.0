Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633557;
	b=CgKPzAiOzpxP7VOpTxqnWXBjl+fXl9NTwd06BhwMerrXya0GSNMjC9Jhp2Uv097mzit5
	 YgX0EvZjeyQ8zukbbtAI8++g8v3tsLqj34g+oWaY9XAf129Gb2mvdyaVpVL/F+zbF6yqA
	 qfyI4nOFES3NO5TAJy04846g3wTdVUpzMWKqeH5qg73axb3iGph0lJlMYzVH6/wragznm
	 wNtH2SxUUNtDfwwW21ZuknLsPxUfdeNG2Airwx4DMTylO1CmgOsBwqlAtT+v+elg2MNwx
	 Ivkwb0Fop2t2oYBGYm/8KJI8mq3gEpPfrnNiYer83Q1rf9txhp44pdUCqoRG4lorakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HDSY1e9qnlQFt4CP4qJvVC918ybtgSUOyubhoyI9HeE=;
	b=PNbdGvXCetUaB2X+ab+6VT+6XDMLzPqy5CpkaJCAovnJYYvoEB/DKPt1l0hd4BEnJEgc
	 dSy9sNbEZ25FvArNINCHyqCA+6qHgwv5pSI35M4Io1SUR1zsYZufWvYl0YsMPBAmtfC/+
	 N6NbsQprjRKPq/8F5N4zuVT2/rwcWimHd4M6oCB11ODeOd4ugZJ3t4yDRIhDaVmNTthOw
	 gTx9TP7d4kBEKafan2pNHOmEjbdccx8znbQEfFggobCziEYmn0pIY9qwosoMeGPgA9l7v
	 mK1Yr6ZTSkUsVWdoCjRNM0eR7NELRLB0Vof1ifT22FIEHcwuQ/grFIV2Q794uWLiqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5wpTAEI;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72019606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72019606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5wpTAEI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798633557; x=1830169557;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=HDSY1e9qnlQFt4CP4qJvVC918ybtgSUOyubhoyI9HeE=;
  b=F5wpTAEIX5/5jyNkqKuPjGD22fIy03inAA9netmQa0IVMOTIa/ms44P8
   KVf4yMJryDIBZR7cNWjIV7s1oVhqyKV8v42PS7CZLbxXld9qpfwPC9V9X
   O/vBz/6WAPBG5xbETSejbT+33O5agtN6yMz74YawCgOMJSUBFs7yJK5Oo
   3cnCyfvPTs4gpuJX7D0M/QgaSHyNQu7vNT5WfiQMHXhDIcKoRKMvR0tqY
   IeKJsnFCKygOz1bVBjbrUEW+wjNKysu0moAQj6mmPwRzZGBz6lin3JPDj
   4zYI5mEvgCHT6sImHSZeajMiTuCsAOONLAk1ADUBCo7yn7sl+DJKMCyP6
   g==;
X-CSE-ConnectionGUID: txpI8LBwS8W8VjTVqsGhWA==
X-CSE-MsgGUID: fMUF+2GOR9aetk9dGk0wIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7448671"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7448671"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:25:56 -0800
X-CSE-ConnectionGUID: UAmhsIbmREWea5JkD/9vUg==
X-CSE-MsgGUID: R8qP+ChORG29BniwdAzg5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17865846"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 04:25:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiska-000000004bd-1yj3;
	Wed, 30 Dec 2026 12:25:52 +0000
Date: Wed, 30 Dec 2026 13:25:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20:
 xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...
Message-ID: <20261230132147.bqZDuScN-lkp@intel.com>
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
:::::: branch date: 11 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261230/20261230132147.bqZDuScN-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 146f25b40ce4 ("drm/xe/pf: Add locked variants of VRAM configuratio=
n functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230132147.bqZDuScN-lkp@intel.com/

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

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1736 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1737  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1738   * xe_gt_sriov_pf_config=
_bulk_set_lmem_locked() - Provision many VFs with LMEM.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1739   * @gt: the &xe_gt (can'=
t be media)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1740   * @vfid: starting VF id=
entifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1741   * @num_vfs: number of V=
Fs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1742   * @size: requested LMEM=
 size
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1743   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1744   * This function can onl=
y be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1745   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1746   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1747   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1748  int xe_gt_sriov_pf_confi=
g_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1749  					       unsigned int=
 num_vfs, u64 size)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1750  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1751  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1752  	int err =3D 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1753 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1754  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1755  	xe_gt_assert(gt, xe_dev=
ice_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1756  	xe_gt_assert(gt, IS_SRI=
OV_PF(gt_to_xe(gt)));
ffab82b062a8e75 Michal Wajdeczko 2025-07-13  1757  	xe_gt_assert(gt, xe_gt_=
is_main_type(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1758  	xe_gt_assert(gt, vfid);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1759 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1760  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1761  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1762 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1763  	for (n =3D vfid; n < vf=
id + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1764  		err =3D pf_provision_v=
f_lmem(gt, n, size);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1765  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1766  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1767  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1768 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1769  	return pf_config_bulk_s=
et_u64_done(gt, vfid, num_vfs, size,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1770  					   pf_get_vf_config=
_lmem,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1771  					   "LMEM", n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1772  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1773 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1774  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1775   * xe_gt_sriov_pf_config=
_bulk_set_lmem() - Provision many VFs with LMEM.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1776   * @gt: the &xe_gt (can'=
t be media)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1777   * @vfid: starting VF id=
entifier (can't be 0)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1778   * @num_vfs: number of V=
Fs to provision
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1779   * @size: requested LMEM=
 size
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1780   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1781   * This function can onl=
y be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1782   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1783   * Return: 0 on success =
or a negative error code on failure.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1784   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1785  int xe_gt_sriov_pf_confi=
g_bulk_set_lmem(struct xe_gt *gt, unsigned int vfid,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1786  					unsigned int num_vf=
s, u64 size)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1787  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1788  	guard(mutex)(xe_gt_srio=
v_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1789 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1790  	return xe_gt_sriov_pf_c=
onfig_bulk_set_lmem_locked(gt, vfid, num_vfs, size);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1791  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1792 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1793  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1794   * xe_gt_sriov_pf_config=
_get_lmem_locked() - Get VF's LMEM quota.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1795   * @gt: the &xe_gt
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1796   * @vfid: the VF identif=
ier (can't be 0 =3D=3D PFID)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1797   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1798   * This function can onl=
y be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1799   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1800   * Return: VF's LMEM quo=
ta.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1801   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1802  u64 xe_gt_sriov_pf_confi=
g_get_lmem_locked(struct xe_gt *gt, unsigned int vfid)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1803  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1804  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1805  	xe_gt_assert(gt, IS_SRI=
OV_PF(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1806  	xe_gt_assert(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1807 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1808  	return pf_get_vf_config=
_lmem(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1809  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1810 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1811  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1812   * xe_gt_sriov_pf_config=
_set_lmem_locked() - Provision VF with LMEM.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1813   * @gt: the &xe_gt (can'=
t be media)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1814   * @vfid: the VF identif=
ier (can't be 0 =3D=3D PFID)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1815   * @size: requested LMEM=
 size
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1816   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1817   * This function can onl=
y be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1818   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1819  int xe_gt_sriov_pf_confi=
g_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u64 size)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1820  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1821  	int err;
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1822 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1823  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1824  	xe_gt_assert(gt, xe_dev=
ice_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1825  	xe_gt_assert(gt, IS_SRI=
OV_PF(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1826  	xe_gt_assert(gt, xe_gt_=
is_main_type(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1827  	xe_gt_assert(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1828 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1829  	err =3D pf_provision_vf=
_lmem(gt, vfid, size);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1830 =20
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1831  	return pf_config_set_u6=
4_done(gt, vfid, size,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1832  				      pf_get_vf_conf=
ig_lmem(gt, vfid),
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1833  				      "LMEM", err);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1834  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1835 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
