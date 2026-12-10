Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900667;
	b=RWFJL4Oyn6O/oFZb8vkRnCzI7R5k2d1wx3lmdUBL/OqJRRV1LBaxNHGv5XQPPiGOkoWV
	 TmtiBHSudsch1EG2uquKfbTfyFSb+oZTR9AqfBrwbAG6fZsWM92nJ1+23NWhb8dba4Tqo
	 KgtEec+UpIcutNAWmv1sEzdiJHh9iEHAlIQSk6uhNk/2Owk5I37UqQs4jWLhPeTs8InU7
	 uhP6D0OkuZc2ELCtVWhDmo6B6Jqkc+7GN3MunhlpYckesNeiwu78D8nYeEI4cEZyGeRtd
	 FbhP0zIeDBvoRTweICUOf9QTb85IGG/5KPkvug6c0Hphj55v5XKEHgsTak6N6n5q3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9hoE4nDXrIhKFCdoU8eBBFncM3CsG9u9FWgYOW7v4NI=;
	b=tUM2jtEF9HvHgkJhXffK8AOAytZapeaUeuN2GQhrpgAA/BmpU/b8UnAsii6s+4yNbZIy
	 6tl/Q1g4HkFtFRcbA3ZEz9zHiAw5SiVcFn9Ytsb+SWnxtmLN2mdIGQAJMlmig4QS/QByb
	 5ZRJoLz+kysMsjRh4oilLFt3SKcDC2H9Js5jxuGEDFvtmuTQxC5eMF5cB3Q0V4eRGA5m+
	 Y7PckYDo9KrKlScyuDe4VN1o+U13aDiBxYuQtGt4VjQWLPV/4WSnzsR7E8lafZnoAetsL
	 mHarrns3C+LSaz8kL9lK3jLyQf5fsv3CCRBiUlKdXQGcxOPxS1seSs7UvWIZ5WYrsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMvF6Zvl;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38661606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 11:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38661606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMvF6Zvl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796900666; x=1828436666;
  h=date:from:to:cc:subject:message-id;
  bh=9hoE4nDXrIhKFCdoU8eBBFncM3CsG9u9FWgYOW7v4NI=;
  b=dMvF6ZvlHcgxbkW+xl7aS9Mz8WkH4zKLCfArdqQZJypVCjQtOl3SggyW
   isQyA3wWGqvm7HmEj47UwmmMrFQtkDeGutifArPojEpnfgP1joL7Qa4VG
   JfOAabUHDomt+AtWBpC+4MxRAgsTxwOXzUdZMU4tY10y5B+OWSQsAaJPv
   EIuctPVHuDs7LMFbo83WzqqxSE1WNAVfj6WhJb/083WVnb7ySQVidNqGw
   Wq1zjpsqjQ/X+AVx1hQaUFGJTHju7WkVLkl6qCGlRCFuIe5eoEHyDkhbv
   oPE5LfOxrF6cftwBVQeFkQxoXoxixVgwOnSTodDLq/jYsXTeccz52jpii
   g==;
X-CSE-ConnectionGUID: FjFYnKydSDuE1/8ClLpSzw==
X-CSE-MsgGUID: q/Fk9Q2LRAekmTXehhOaQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5970602"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5970602"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:04:26 -0800
X-CSE-ConnectionGUID: jPmbykGCTT6Q3/nJJMucwg==
X-CSE-MsgGUID: Clz2/d8+T1O0cm4T1ZDCtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17290164"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 10 Dec 2026 03:04:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbbwj-000000001WF-48M9;
	Thu, 10 Dec 2026 11:04:21 +0000
Date: Thu, 10 Dec 2026 12:04:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [chrome-os:chromeos-6.6 152/152]
 drivers/gpu/drm/mediatek/mtk_dp_v2.c:7359 mtk_dp_resume_v2() warn: missing
 error code 'ret'
Message-ID: <20261210115334.BQSDPT16-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-6.6
head:   7363c928da727e3e048e69ba1a55fcfa8057460b
commit: 2ed17d4e6c844f1eeb368329fb11285b75921891 [152/152] CHROMIUM: drm/mediatek: Backport ALOS MST to CROS 6.6
:::::: branch date: 15 hours ago
:::::: commit date: 7 days ago
config: arm-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210115334.BQSDPT16-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210115334.BQSDPT16-lkp@intel.com/

New smatch warnings:
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7359 mtk_dp_resume_v2() warn: missing error code 'ret'
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7407 mtk_dp_resume_v2() warn: 'mtk_dp->pclk' from clk_prepare_enable() not released on lines: 7407.

Old smatch warnings:
drivers/gpu/drm/mediatek/mtk_dp_v2.c:6890 mtk_dp_find_property_v2() warn: variable dereferenced before check 'property' (see line 6889)
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7240 mtk_dp_dt_parse_pdata_v2() warn: 'mtk_dp->mac_power_regs' from of_iomap() not released on lines: 7235.
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7240 mtk_dp_dt_parse_pdata_v2() warn: 'mtk_dp->phy_mux_regs' from of_iomap() not released on lines: 7235.
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7240 mtk_dp_dt_parse_pdata_v2() warn: 'mtk_dp->phyd_regs' from of_iomap() not released on lines: 7235.
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7240 mtk_dp_dt_parse_pdata_v2() warn: 'mtk_dp->regs' from of_iomap() not released on lines: 7235.
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7440 mtk_dp_pm_init_v2() warn: passing zero to 'PTR_ERR'
drivers/gpu/drm/mediatek/mtk_dp_v2.c:7448 mtk_dp_pm_init_v2() warn: passing zero to 'PTR_ERR'

vim +/ret +7359 drivers/gpu/drm/mediatek/mtk_dp_v2.c

8fd26707ff2ec98f mac.shen     2025-01-27  7314  
8fd26707ff2ec98f mac.shen     2025-01-27  7315  static int mtk_dp_resume_v2(struct device *dev)
8fd26707ff2ec98f mac.shen     2025-01-27  7316  {
8fd26707ff2ec98f mac.shen     2025-01-27  7317  	struct mtk_dp *mtk_dp = dev_get_drvdata(dev);
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7318  	int ret = 0;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7319  	bool hpd_pin_state;
8fd26707ff2ec98f mac.shen     2025-01-27  7320  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7321  	if (!mtk_dp)
8fd26707ff2ec98f mac.shen     2025-01-27  7322  		return 0;
8fd26707ff2ec98f mac.shen     2025-01-27  7323  
8fd26707ff2ec98f mac.shen     2025-01-27  7324  	if (mtk_dp->disp_state == DP_DISP_STATE_RESUME) {
cbdfa10647ec4d4e Yu-ting Wei  2025-03-26  7325  		drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] have resumed and do nothing\n");
8fd26707ff2ec98f mac.shen     2025-01-27  7326  		return 0;
8fd26707ff2ec98f mac.shen     2025-01-27  7327  	}
8fd26707ff2ec98f mac.shen     2025-01-27  7328  
cbdfa10647ec4d4e Yu-ting Wei  2025-03-26  7329  	drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] pm_runtime_get_sync\n");
8fd26707ff2ec98f mac.shen     2025-01-27  7330  	pm_runtime_get_sync(dev);
8fd26707ff2ec98f mac.shen     2025-01-27  7331  	mtk_dp->disp_state = DP_DISP_STATE_RESUME;
8fd26707ff2ec98f mac.shen     2025-01-27  7332  
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7333  	ret = clk_prepare_enable(mtk_dp->pclk);
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7334  	if (ret) {
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7335  		dev_err(mtk_dp->dev, "[DPTX] Failed to prepare and enable clock\n");
2ed17d4e6c844f1e Hank Liou    2026-11-16  7336  		mtk_dp->disp_state = DP_DISP_STATE_SUSPEND;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7337  		pm_runtime_put_sync(dev);
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7338  		return ret;
39d7cacdc43ec036 Yu-ting Wei  2025-03-20  7339  	}
8fd26707ff2ec98f mac.shen     2025-01-27  7340  
4f86e88a0ffae9bb Tucker Lee   2025-07-04  7341  	mtk_dp_enable_mac_power_v2(mtk_dp);
8fd26707ff2ec98f mac.shen     2025-01-27  7342  
8fd26707ff2ec98f mac.shen     2025-01-27  7343  	mtk_dp_init_port_v2(mtk_dp);
10ae848e317670b5 Jason-jh Lin 2025-03-11  7344  
10ae848e317670b5 Jason-jh Lin 2025-03-11  7345  	/* Set vdisp_ao default config to get merge irq normally */
10ae848e317670b5 Jason-jh Lin 2025-03-11  7346  	if (mtk_dp->vdisp_ao_dev)
10ae848e317670b5 Jason-jh Lin 2025-03-11  7347  		mtk_mmsys_default_config(mtk_dp->vdisp_ao_dev);
10ae848e317670b5 Jason-jh Lin 2025-03-11  7348  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7349  	msleep(HPD_DEBOUNCE);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7350  	hpd_pin_state = mtk_dp_hpd_get_pin_level_v2(mtk_dp);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7351  	mtk_dp->training_info.cable_plug_in = hpd_pin_state;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7352  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7353  	enable_irq(mtk_dp->irq);
8fd26707ff2ec98f mac.shen     2025-01-27  7354  	mtk_dp_hpd_interrupt_enable_v2(mtk_dp, true);
8fd26707ff2ec98f mac.shen     2025-01-27  7355  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7356  	if (!hpd_pin_state) {
2ed17d4e6c844f1e Hank Liou    2026-11-16  7357  		drm_dbg_kms(mtk_dp->drm_dev,
2ed17d4e6c844f1e Hank Liou    2026-11-16  7358  			    "[DPTX] HPD pin low, no device connected, skip MST resume\n");
2ed17d4e6c844f1e Hank Liou    2026-11-16 @7359  		goto mst_cleanup;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7360  	}
2ed17d4e6c844f1e Hank Liou    2026-11-16  7361  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7362  	if (!mtk_dp_wait_sink_cap_ready_v2(mtk_dp))
2ed17d4e6c844f1e Hank Liou    2026-11-16  7363  		goto mst_cleanup;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7364  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7365  	set_bit(DP_NEEDS_TRAINING, &mtk_dp->training_state);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7366  	ret = mtk_dp_training_handle_v2(mtk_dp);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7367  	if (ret || !mtk_dp->dp_ready)
2ed17d4e6c844f1e Hank Liou    2026-11-16  7368  		goto mst_cleanup;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7369  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7370  	/*
2ed17d4e6c844f1e Hank Liou    2026-11-16  7371  	 * MST resume: resume topology and update epoch counter. Only if the
2ed17d4e6c844f1e Hank Liou    2026-11-16  7372  	 * MST core still has one, see mtk_dp_suspend_v2(): after HPD_DISCON
2ed17d4e6c844f1e Hank Liou    2026-11-16  7373  	 * there is none, and preparing the MST transmitter for a sink plugged
2ed17d4e6c844f1e Hank Liou    2026-11-16  7374  	 * in during suspend would only fail the topology resume below.
2ed17d4e6c844f1e Hank Liou    2026-11-16  7375  	 */
2ed17d4e6c844f1e Hank Liou    2026-11-16  7376  	if (mtk_dp->mgr.mst_state) {
2ed17d4e6c844f1e Hank Liou    2026-11-16  7377  		drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] MST resume start\n");
2ed17d4e6c844f1e Hank Liou    2026-11-16  7378  		mtk_dp_mst_drv_resume(mtk_dp);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7379  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7380  		ret = drm_dp_mst_topology_mgr_resume(&mtk_dp->mgr, true);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7381  		if (ret < 0) {
2ed17d4e6c844f1e Hank Liou    2026-11-16  7382  			dev_err(mtk_dp->dev,
2ed17d4e6c844f1e Hank Liou    2026-11-16  7383  				"[DPTX] MST topology changed during suspend\n");
2ed17d4e6c844f1e Hank Liou    2026-11-16  7384  			goto mst_cleanup;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7385  		}
2ed17d4e6c844f1e Hank Liou    2026-11-16  7386  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7387  		mtk_dp_mst_drv_update_timeslot_info(mtk_dp);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7388  	}
2ed17d4e6c844f1e Hank Liou    2026-11-16  7389  
cbdfa10647ec4d4e Yu-ting Wei  2025-03-26  7390  	drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] resume done\n");
8fd26707ff2ec98f mac.shen     2025-01-27  7391  
8fd26707ff2ec98f mac.shen     2025-01-27  7392  	return 0;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7393  
2ed17d4e6c844f1e Hank Liou    2026-11-16  7394  mst_cleanup:
2ed17d4e6c844f1e Hank Liou    2026-11-16  7395  	/*
2ed17d4e6c844f1e Hank Liou    2026-11-16  7396  	 * Clean up MST state. Unprepare rather than just clearing mst_start:
2ed17d4e6c844f1e Hank Liou    2026-11-16  7397  	 * MST may have been prepared above, and mst_start is what tells the
2ed17d4e6c844f1e Hank Liou    2026-11-16  7398  	 * rest of the driver, under mst_mutex, whether the transmitter is.
2ed17d4e6c844f1e Hank Liou    2026-11-16  7399  	 */
2ed17d4e6c844f1e Hank Liou    2026-11-16  7400  	if (mtk_dp->data->mst_support) {
2ed17d4e6c844f1e Hank Liou    2026-11-16  7401  		drm_dp_mst_topology_mgr_set_mst(&mtk_dp->mgr, false);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7402  		mtk_dp_mst_drv_unprepare(mtk_dp);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7403  	}
2ed17d4e6c844f1e Hank Liou    2026-11-16  7404  	mtk_dp->mst_enable = false;
2ed17d4e6c844f1e Hank Liou    2026-11-16  7405  	clear_bit(DP_NEEDS_TRAINING, &mtk_dp->training_state);
2ed17d4e6c844f1e Hank Liou    2026-11-16  7406  	drm_dbg_kms(mtk_dp->drm_dev, "[DPTX] resume done (MST cleaned up)\n");
2ed17d4e6c844f1e Hank Liou    2026-11-16 @7407  	return ret;
8fd26707ff2ec98f mac.shen     2025-01-27  7408  }
8fd26707ff2ec98f mac.shen     2025-01-27  7409  #endif
8fd26707ff2ec98f mac.shen     2025-01-27  7410  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
