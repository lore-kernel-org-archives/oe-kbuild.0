Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210769;
	b=Q0LcBpNtNYeDwLkz483QAv5gWhb+2VluTbG+DxitIeMxOo+VCPABLamYwbnu+GT6abvS
	 quCie7Ai/3wJFrFJBe4vUJ7it2L+ZtsjGWC6C8ZSHen4X3eYwtg5xgw+49gosMFSHXKd4
	 u8RNxfkyah2X/WZ9k02IGkfgNO1lQWab0q2ulshf6zr/Pj0KDxAQMCGl4Z26VZHbBwqh3
	 8jLFuDVyDlNs9EOQUAkdgHRn9BjpY3eYDv8D828Af0vbLBSp4Snc6DiCN7Y7PzbzO/yf9
	 grwlRykhBY0BK4ENd7QOMMINZqXI9g4MSbXtN7X4z/UeQ2NFCiMNHR8SH2I28PGqXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V6eubuCHzd7aD41VIFXKdbrQcV9aTfw1NZhSlynNIZI=;
	b=WFCXu6ZFCXr9UOxrI3JOqPA/nNaGnvjl8mzSWYOmfUsF4iF8VytFDpkKjiiC8k4N78iT
	 wwTwZF5hFPjmky8gs8Z0FvQNH35ERVjV/U0iL+jHPyJy+DQlo1lru4kd077HYU/rwqXWR
	 9AAuxAWHTULuuVS74y81YpLnOK42PRDnCK4xS8OUSqeNJO9/Hpd68/Di5cI+VNHcaeQ2k
	 NfDfUjBPHI5IgcHJmyEzsq52DeKZw21n7YvnCGrresf3kALv9z5ECAx5Phl5yHBM1bCMg
	 xKQIr2/nEdtGW402uzxgzYasx64bpHB6HgTdI7x1PkRI0v435fkqAPm8om7Ioe7sSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="C/mjKsvU";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29446606A681
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 11:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29446606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C/mjKsvU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796210768; x=1827746768;
  h=date:from:to:cc:subject:message-id;
  bh=V6eubuCHzd7aD41VIFXKdbrQcV9aTfw1NZhSlynNIZI=;
  b=C/mjKsvUIQRh8RbGWy6LVZHvh+nZ5+j+j6HQ0EN/cWLtkIS33QjFO2n9
   9f/VssIqak0CB1QLgy3bRp+rlHwu3kwEjBbRE3Z5aRt6BTtX6UZiufiXo
   ydSwIKZ4HW+Baitfm9iStWcc/1d84Org00JW0z8gWpaSDuBLGVLNPobXj
   2bCGZggGoCc5D+NPkOOQYWCLMqzACeIg3mR0FFjL3yapvJ8/lGVfm7FX/
   NLeuN6q0rp5QDWaOxTdeFQpEGn/tVwYuC0FasHfEH2Sp/y2IX5moTYc+G
   NMgcE9AccwjRMMpCyPi1eVNkeAFelMHNB9Uu1JYmSA8dgR+h04zLu7tuX
   g==;
X-CSE-ConnectionGUID: UOLXcwBPSOmo/9dkaF6srA==
X-CSE-MsgGUID: J/coJhS8T02oVB8Vsf8FwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5133618"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5133618"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:26:07 -0800
X-CSE-ConnectionGUID: 7yYcxsDfTE2sFqjhxn66UA==
X-CSE-MsgGUID: VPwzv8+vR9GIIQHaE01zMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13799360"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 03:26:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYiTL-000000002wY-1SMA;
	Wed, 02 Dec 2026 11:26:03 +0000
Date: Wed, 02 Dec 2026 12:25:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:948
 npc_update_entry() error: buffer overflow 'kw' 8 <= 8
Message-ID: <20261202121627.MbSxcQlU-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Ratheesh Kannoth <rkannoth@marvell.com>
CC: Jakub Kicinski <kuba@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: de3f88b465c8fda07b1dc44648a99f7dec390705 octeontx2-af: npc: cn20k: Prepare for new SoC
date:   9 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 9 months ago
config: arm64-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202121627.MbSxcQlU-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: de3f88b465c8 ("octeontx2-af: npc: cn20k: Prepare for new SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261202121627.MbSxcQlU-lkp@intel.com/

New smatch warnings:
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:948 npc_update_entry() error: buffer overflow 'kw' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:953 npc_update_entry() error: buffer overflow 'kw_mask' 8 <= 8

Old smatch warnings:
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:947 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:952 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:961 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:963 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 9
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:964 npc_update_entry() error: buffer overflow 'kw' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:965 npc_update_entry() error: buffer overflow 'kw' 8 <= 9
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:969 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:971 npc_update_entry() error: buffer overflow 'field->kw_mask' 8 <= 9
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:972 npc_update_entry() error: buffer overflow 'kw_mask' 8 <= 8
drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c:973 npc_update_entry() error: buffer overflow 'kw_mask' 8 <= 9

vim +/kw +948 drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c

55307fcb925846 Subbaraya Sundeep 2020-11-15  893  
55307fcb925846 Subbaraya Sundeep 2020-11-15  894  /* npc_update_entry - Based on the masks generated during
55307fcb925846 Subbaraya Sundeep 2020-11-15  895   * the key scanning, updates the given entry with value and
55307fcb925846 Subbaraya Sundeep 2020-11-15  896   * masks for the field of interest. Maximum 16 bytes of a packet
55307fcb925846 Subbaraya Sundeep 2020-11-15  897   * header can be extracted by HW hence lo and hi are sufficient.
55307fcb925846 Subbaraya Sundeep 2020-11-15  898   * When field bytes are less than or equal to 8 then hi should be
55307fcb925846 Subbaraya Sundeep 2020-11-15  899   * 0 for value and mask.
55307fcb925846 Subbaraya Sundeep 2020-11-15  900   *
55307fcb925846 Subbaraya Sundeep 2020-11-15  901   * If exact match of value is required then mask should be all 1's.
55307fcb925846 Subbaraya Sundeep 2020-11-15  902   * If any bits in mask are 0 then corresponding bits in value are
55307fcb925846 Subbaraya Sundeep 2020-11-15  903   * dont care.
55307fcb925846 Subbaraya Sundeep 2020-11-15  904   */
56d9f5fd224624 Ratheesh Kannoth  2022-07-08  905  void npc_update_entry(struct rvu *rvu, enum key_fields type,
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  906  		      struct mcam_entry_mdata *mdata, u64 val_lo,
55307fcb925846 Subbaraya Sundeep 2020-11-15  907  		      u64 val_hi, u64 mask_lo, u64 mask_hi, u8 intf)
55307fcb925846 Subbaraya Sundeep 2020-11-15  908  {
55307fcb925846 Subbaraya Sundeep 2020-11-15  909  	struct npc_mcam *mcam = &rvu->hw->mcam;
55307fcb925846 Subbaraya Sundeep 2020-11-15  910  	struct mcam_entry dummy = { {0} };
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  911  	u64 *kw, *kw_mask, *val, *mask;
55307fcb925846 Subbaraya Sundeep 2020-11-15  912  	struct npc_key_field *field;
55307fcb925846 Subbaraya Sundeep 2020-11-15  913  	u64 kw1, kw2, kw3;
ef992a0f12e826 Suman Ghosh       2026-02-24  914  	int i, max_kw;
55307fcb925846 Subbaraya Sundeep 2020-11-15  915  	u8 shift;
55307fcb925846 Subbaraya Sundeep 2020-11-15  916  
55307fcb925846 Subbaraya Sundeep 2020-11-15  917  	field = &mcam->rx_key_fields[type];
55307fcb925846 Subbaraya Sundeep 2020-11-15  918  	if (is_npc_intf_tx(intf))
55307fcb925846 Subbaraya Sundeep 2020-11-15  919  		field = &mcam->tx_key_fields[type];
55307fcb925846 Subbaraya Sundeep 2020-11-15  920  
55307fcb925846 Subbaraya Sundeep 2020-11-15  921  	if (!field->nr_kws)
55307fcb925846 Subbaraya Sundeep 2020-11-15  922  		return;
55307fcb925846 Subbaraya Sundeep 2020-11-15  923  
ef992a0f12e826 Suman Ghosh       2026-02-24  924  	max_kw = NPC_MAX_KWS_IN_KEY;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  925  	kw = dummy.kw;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  926  	kw_mask = dummy.kw_mask;
ef992a0f12e826 Suman Ghosh       2026-02-24  927  
ef992a0f12e826 Suman Ghosh       2026-02-24  928  	for (i = 0; i < max_kw; i++) {
55307fcb925846 Subbaraya Sundeep 2020-11-15  929  		if (!field->kw_mask[i])
55307fcb925846 Subbaraya Sundeep 2020-11-15  930  			continue;
55307fcb925846 Subbaraya Sundeep 2020-11-15  931  		/* place key value in kw[x] */
55307fcb925846 Subbaraya Sundeep 2020-11-15  932  		shift = __ffs64(field->kw_mask[i]);
55307fcb925846 Subbaraya Sundeep 2020-11-15  933  		/* update entry value */
55307fcb925846 Subbaraya Sundeep 2020-11-15  934  		kw1 = (val_lo << shift) & field->kw_mask[i];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  935  		kw[i] = kw1;
55307fcb925846 Subbaraya Sundeep 2020-11-15  936  		/* update entry mask */
55307fcb925846 Subbaraya Sundeep 2020-11-15  937  		kw1 = (mask_lo << shift) & field->kw_mask[i];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  938  		kw_mask[i] = kw1;
55307fcb925846 Subbaraya Sundeep 2020-11-15  939  
55307fcb925846 Subbaraya Sundeep 2020-11-15  940  		if (field->nr_kws == 1)
55307fcb925846 Subbaraya Sundeep 2020-11-15  941  			break;
55307fcb925846 Subbaraya Sundeep 2020-11-15  942  		/* place remaining bits of key value in kw[x + 1] */
55307fcb925846 Subbaraya Sundeep 2020-11-15  943  		if (field->nr_kws == 2) {
55307fcb925846 Subbaraya Sundeep 2020-11-15  944  			/* update entry value */
55307fcb925846 Subbaraya Sundeep 2020-11-15  945  			kw2 = shift ? val_lo >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  946  			kw2 |= (val_hi << shift);
55307fcb925846 Subbaraya Sundeep 2020-11-15  947  			kw2 &= field->kw_mask[i + 1];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24 @948  			kw[i + 1] = kw2;
55307fcb925846 Subbaraya Sundeep 2020-11-15  949  			/* update entry mask */
55307fcb925846 Subbaraya Sundeep 2020-11-15  950  			kw2 = shift ? mask_lo >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  951  			kw2 |= (mask_hi << shift);
55307fcb925846 Subbaraya Sundeep 2020-11-15  952  			kw2 &= field->kw_mask[i + 1];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24 @953  			kw_mask[i + 1] = kw2;
55307fcb925846 Subbaraya Sundeep 2020-11-15  954  			break;
55307fcb925846 Subbaraya Sundeep 2020-11-15  955  		}
55307fcb925846 Subbaraya Sundeep 2020-11-15  956  		/* place remaining bits of key value in kw[x + 1], kw[x + 2] */
55307fcb925846 Subbaraya Sundeep 2020-11-15  957  		if (field->nr_kws == 3) {
55307fcb925846 Subbaraya Sundeep 2020-11-15  958  			/* update entry value */
55307fcb925846 Subbaraya Sundeep 2020-11-15  959  			kw2 = shift ? val_lo >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  960  			kw2 |= (val_hi << shift);
55307fcb925846 Subbaraya Sundeep 2020-11-15  961  			kw2 &= field->kw_mask[i + 1];
55307fcb925846 Subbaraya Sundeep 2020-11-15  962  			kw3 = shift ? val_hi >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  963  			kw3 &= field->kw_mask[i + 2];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  964  			kw[i + 1] = kw2;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  965  			kw[i + 2] = kw3;
55307fcb925846 Subbaraya Sundeep 2020-11-15  966  			/* update entry mask */
55307fcb925846 Subbaraya Sundeep 2020-11-15  967  			kw2 = shift ? mask_lo >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  968  			kw2 |= (mask_hi << shift);
55307fcb925846 Subbaraya Sundeep 2020-11-15  969  			kw2 &= field->kw_mask[i + 1];
55307fcb925846 Subbaraya Sundeep 2020-11-15  970  			kw3 = shift ? mask_hi >> (64 - shift) : 0;
55307fcb925846 Subbaraya Sundeep 2020-11-15  971  			kw3 &= field->kw_mask[i + 2];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  972  			kw_mask[i + 1] = kw2;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  973  			kw_mask[i + 2] = kw3;
55307fcb925846 Subbaraya Sundeep 2020-11-15  974  			break;
55307fcb925846 Subbaraya Sundeep 2020-11-15  975  		}
55307fcb925846 Subbaraya Sundeep 2020-11-15  976  	}
55307fcb925846 Subbaraya Sundeep 2020-11-15  977  	/* dummy is ready with values and masks for given key
55307fcb925846 Subbaraya Sundeep 2020-11-15  978  	 * field now clear and update input entry with those
55307fcb925846 Subbaraya Sundeep 2020-11-15  979  	 */
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  980  
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  981  	val = mdata->kw;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  982  	mask = mdata->kw_mask;
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  983  
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  984  	for (i = 0; i < max_kw; i++, val++, mask++) {
55307fcb925846 Subbaraya Sundeep 2020-11-15  985  		if (!field->kw_mask[i])
55307fcb925846 Subbaraya Sundeep 2020-11-15  986  			continue;
55307fcb925846 Subbaraya Sundeep 2020-11-15  987  
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  988  		*val &= ~field->kw_mask[i];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  989  		*mask &= ~field->kw_mask[i];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  990  
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  991  		*val |= kw[i];
de3f88b465c8fd Ratheesh Kannoth  2026-02-24  992  		*mask |= kw_mask[i];
55307fcb925846 Subbaraya Sundeep 2020-11-15  993  	}
55307fcb925846 Subbaraya Sundeep 2020-11-15  994  }
55307fcb925846 Subbaraya Sundeep 2020-11-15  995  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
