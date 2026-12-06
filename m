Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556476;
	b=qqBHtXeA/P8YhwMj/he3LsGLW+WWJuhCnFT38n+Bd1f5/cZyI1j3yGAwHHs8vMpIwBsr
	 He0jvzCXH4yRby8RDAhz5v1RWrwLpRy8ADd1am3BYQiRUntWGJM2DS9dQ/BShsjg8C7MO
	 +qYMafiykeCPd/iMirNOaEQ+x7z7E5/UsHn2FiZFzrunYrV84EfO2CsXYYWy1AwKz68ny
	 5z5VbEPz2um+sJcbpmJmOmzBe2ioNsba9GjfpaifRou6iT6o/sXGM6Sq88NQvhL3uo92e
	 vUtKqI1vsKZyjuUEffpSjVtmbIR+n1AL492LmkqTw3ckzls6RRgmg5rWBg/K5+SCA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JUt2l19gBHrC7THdE3PgyvNbQBFqcfpGd4tkvy5N3n4=;
	b=4BOy044VwcxKRZhlBdQvre4CBs7wvyOFHtlSEX8ocxI6+oKjIDC8MVE6ezTix/dOfCKd
	 V7kfZYa44rniaGu4PQW3bh/rM8AJJbJ3zvOXLdtsS8kwfmQPH+v5nTOiIsPsq/Mez1NFC
	 XHtAPxcGLGw3wX1nI047NPnrcEucXqYGUKkQdPGIFJNNW3wksiQtSMlH+LCW5mwXCksth
	 PQCNOTMKix9zWYOz13ODnSll+UTTyFS6FDN03rgzsE7fVumkAmaW/viY29dvC53DZ3LHS
	 xHGqtNjpI4WgHpKwv2Oee4YMj4YbAHIEPHkyENQIah5Wn6xzhVEIayR5saR69dBMk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l09EP8sK;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB264606A333
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB264606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l09EP8sK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id;
  bh=JUt2l19gBHrC7THdE3PgyvNbQBFqcfpGd4tkvy5N3n4=;
  b=l09EP8sKE7JuQA9wNWsOtmd07rT7ROvkM+d7RT0/lnjVDrYiW2Lo1BqV
   F+fUJkZlj0LWhxkgT3hdA7RbxVpRHSNsAYT+nIXS0B1OnI2VFlGUbI6rf
   R3YMGl0Bwd1FTah8Xn125rHtGmalxpd1nH83d3W0M3XRUZD3QQAnidxjC
   eLNYLk+sjoIdnOCFLIBzDJImF03Ns+KQUMsfjWdmb9TVo29jbYGg4T9dc
   IM8DFL7ZT44ybxZTlgc115CFdPe/bSqgbddu4bYgDlu6aAgX+D2F2VYiS
   hWJgnNx6CtBfLSBU0h1Sf23JJFO9O3z5wxZlg8NPVvzNUw6oPBrds4lIc
   w==;
X-CSE-ConnectionGUID: rqiGKHMHQHeRnEvlnj2Ajg==
X-CSE-MsgGUID: MfLDgW2XRAS/eHvkaIuQ9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384238"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384238"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: XXrqtiaLTFaczL2gHNFL2A==
X-CSE-MsgGUID: SL/WtN0WRJ6qmZ3D93ftPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498744"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004t9-25PH;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [chrome-os:chromeos-6.6 131/131]
 drivers/gpu/drm/mediatek/mtk_dp_v2.c:4086:43-44: WARNING opportunity for
 max()
Message-ID: <20261204132556.MliYV268-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-6.6
head:   34c09c99464dd7f727e64783361ef89da9754bb8
commit: 2ed17d4e6c844f1eeb368329fb11285b75921891 [131/131] CHROMIUM: drm/mediatek: Backport ALOS MST to CROS 6.6
:::::: branch date: 6 hours ago
:::::: commit date: 32 hours ago
config: arm64-randconfig-r2101-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204132556.MliYV268-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261204132556.MliYV268-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/mediatek/mtk_dp_v2.c:4086:43-44: WARNING opportunity for max()
--
>> drivers/gpu/drm/mediatek/mtk_dp_mst.c:1970:8-17: opportunity for str_true_false(port -> mcs)
   drivers/gpu/drm/mediatek/mtk_dp_mst.c:1981:35-44: opportunity for str_true_false(port -> mcs)
   drivers/gpu/drm/mediatek/mtk_dp_mst.c:1894:6-27: opportunity for str_yes_no(port -> passthrough_aux)

vim +4086 drivers/gpu/drm/mediatek/mtk_dp_v2.c

2ed17d4e6c844f1 Hank Liou 2026-11-16  4052  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4053  /*
2ed17d4e6c844f1 Hank Liou 2026-11-16  4054   * Read the LTTPR Capability and ID field (F0000h-F0009h) as the first AUX
2ed17d4e6c844f1 Hank Liou 2026-11-16  4055   * transaction after HPD, as required by DP 2.1 Link CTS 4.9.1.22.
2ed17d4e6c844f1 Hank Liou 2026-11-16  4056   */
2ed17d4e6c844f1 Hank Liou 2026-11-16  4057  static void mtk_dp_read_lttpr_cap_v2(struct mtk_dp *mtk_dp)
2ed17d4e6c844f1 Hank Liou 2026-11-16  4058  {
2ed17d4e6c844f1 Hank Liou 2026-11-16  4059  	u8 *caps = mtk_dp->training_info.lttpr_common_caps;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4060  	u8 buf[LTTPR_CAP_ID_SIZE] = {};
2ed17d4e6c844f1 Hank Liou 2026-11-16  4061  	int count = 0;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4062  	int ret;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4063  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4064  	memset(caps, 0, DP_LTTPR_COMMON_CAP_SIZE);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4065  	memset(mtk_dp->training_info.lttpr_phy_caps, 0,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4066  	       sizeof(mtk_dp->training_info.lttpr_phy_caps));
2ed17d4e6c844f1 Hank Liou 2026-11-16  4067  	mtk_dp->training_info.lttpr_phy_caps_valid = false;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4068  	mtk_dp->training_info.lttpr_count = 0;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4069  	mtk_dp->training_info.lttpr_non_transparent = false;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4070  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4071  	if (!mtk_dp->data->support_lttpr)
2ed17d4e6c844f1 Hank Liou 2026-11-16  4072  		return;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4073  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4074  	mtk_dp_aux_lttpr_timeout_v2(mtk_dp, true);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4075  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4076  	ret = drm_dp_dpcd_read(&mtk_dp->aux,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4077  			       DP_LT_TUNABLE_PHY_REPEATER_FIELD_DATA_STRUCTURE_REV,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4078  			       buf, sizeof(buf));
2ed17d4e6c844f1 Hank Liou 2026-11-16  4079  	if (ret != sizeof(buf)) {
2ed17d4e6c844f1 Hank Liou 2026-11-16  4080  		drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] read LTTPR caps fail\n");
2ed17d4e6c844f1 Hank Liou 2026-11-16  4081  	} else {
2ed17d4e6c844f1 Hank Liou 2026-11-16  4082  		memcpy(caps, buf, DP_LTTPR_COMMON_CAP_SIZE);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4083  		count = drm_dp_lttpr_count(caps);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4084  	}
2ed17d4e6c844f1 Hank Liou 2026-11-16  4085  
2ed17d4e6c844f1 Hank Liou 2026-11-16 @4086  	mtk_dp->training_info.lttpr_count = count > 0 ? count : 0;
2ed17d4e6c844f1 Hank Liou 2026-11-16  4087  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4088  	/* Reset a detected chain to transparent mode before selecting a mode. */
2ed17d4e6c844f1 Hank Liou 2026-11-16  4089  	if (mtk_dp_lttpr_present_v2(mtk_dp) &&
2ed17d4e6c844f1 Hank Liou 2026-11-16  4090  	    drm_dp_dpcd_writeb(&mtk_dp->aux, DP_PHY_REPEATER_MODE,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4091  			       DP_PHY_REPEATER_MODE_TRANSPARENT) != 1)
2ed17d4e6c844f1 Hank Liou 2026-11-16  4092  		drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] LTTPR set transparent fail\n");
2ed17d4e6c844f1 Hank Liou 2026-11-16  4093  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4094  	/* Keep the longer AUX timeout for detected repeaters. */
2ed17d4e6c844f1 Hank Liou 2026-11-16  4095  	if (!caps[0] && !count)
2ed17d4e6c844f1 Hank Liou 2026-11-16  4096  		mtk_dp_aux_lttpr_timeout_v2(mtk_dp, false);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4097  
2ed17d4e6c844f1 Hank Liou 2026-11-16  4098  	if (count > 0)
2ed17d4e6c844f1 Hank Liou 2026-11-16  4099  		drm_dbg_kms(mtk_dp->drm_dev,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4100  			    "[DPTX] LTTPR count:%d, max_rate:0x%x, max_lane:0x%x\n",
2ed17d4e6c844f1 Hank Liou 2026-11-16  4101  			    count, caps[1], drm_dp_lttpr_max_lane_count(caps));
2ed17d4e6c844f1 Hank Liou 2026-11-16  4102  	else
2ed17d4e6c844f1 Hank Liou 2026-11-16  4103  		drm_dbg_kms(mtk_dp->drm_dev,
2ed17d4e6c844f1 Hank Liou 2026-11-16  4104  			    "[DPTX] no LTTPR (rev:0x%x)\n", caps[0]);
2ed17d4e6c844f1 Hank Liou 2026-11-16  4105  }
2ed17d4e6c844f1 Hank Liou 2026-11-16  4106  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
