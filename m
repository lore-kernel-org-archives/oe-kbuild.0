Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765953;
	b=0/Z3xpU1Fn11wP6uXiXf7uwhuHMjKwbgTCxby0Jb+bSFR6ScQoo5A/iuLx6vtMAbVwCx
	 kUD3UFZFs9F2XLzsTzg4aj32VsgpMhlDsjxCTd3YC9YS4HLm1BDdp/fdDcxsVD4OLqobR
	 iAqf2XkSVOQktmPR8fIpKIflkUtRIEVs0JGPOvZ5Z8XJTqDFJmRhRTjTDlOckxHNGDTEX
	 5lKQ8jMTWNuOihYDlPeEX/7RgJF9s7CNl4Wg3tUXKTYksxsBRyCk6gowrbZh14IjeS0wz
	 GPbrrF0O1JnITXRNe48jyFIoVpdERDNc7oMA8uGmm2Wf/fKyRG7GRMQZ9CRasJFaxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765953;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3b2wxyd1vNTpcV66vjqngz83byk2y+nRVB4OPo7fytI=;
	b=P99+o2Z8eImz+7fOVBszUm//gLZDuUevTqEaNxwQP2EU6DA555M/PGsuWdlBJYIJAaJH
	 Whc5UA32+M+UDZu8jc3w0lBSQsyEiimLgfkWiXX7ofBLoqclhV2fcHhV5m22//Ku64cGc
	 CYVejMI0UQDaC+A7dqovXBzb2T9Gk5oAhGLh4rytWDjSS7/xtsuwSBJkNrviq4tzubZAI
	 jSAYncIHket5cMMqkS3pR/+1O8uYq5oJCF0cV/R0OQmEeX98ruYvCEE/kvd0akbOHz1h0
	 5Nq/0SNOZCgOTLI+4OveT8xay+g2VwpKY0DdoVcwcXGmReM+e2EsyqknV13rg1J40mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=clobBb61;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B0C606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 01:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=clobBb61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798765953; x=1830301953;
  h=date:from:to:cc:subject:message-id;
  bh=3b2wxyd1vNTpcV66vjqngz83byk2y+nRVB4OPo7fytI=;
  b=clobBb61srfQ4KTED+6tBLI0x3+/TsafYTscH01HVdUfTRUXfe/nS7qB
   /ox7zzXARsrNTc2QT0+vw8yIAqYtUry0OKThBFgHs7YjSn7PYx6wkhjlx
   Kh18Nqd1Zs38H7d5Z5O8J98b4yjhDTp5FDRFnYtNHj37Q44vosWlXJDPO
   QY4WfXr0hD//fSqOulMGI01hY2MLSmEl9qh2EGC26lDDIltSndqzmOPXD
   9OLChpdt+muf/BKTZpWhRFPbtOWNg9bLimf6+i9liNi54nMzCEkUFWOBO
   L2L4r19MLiN7qC5ccpZYOIHZ6k1DRlCEPmoa9wPwqGgAO9G+c/nUVQwqF
   g==;
X-CSE-ConnectionGUID: oI62uZ39TaG93eiZDeuFaQ==
X-CSE-MsgGUID: LeNJoOoQTHiVEOulbhfmNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7617841"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7617841"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 17:12:32 -0800
X-CSE-ConnectionGUID: e1XRzW/gSEKCh7eTDnrynw==
X-CSE-MsgGUID: v9YHEpHsT32ExbB54i/2YA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21160476"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 31 Dec 2026 17:12:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjRC0-000000000kB-2sXC;
	Fri, 01 Jan 2027 01:12:28 +0000
Date: Fri, 01 Jan 2027 02:11:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/mediatek/mtk_disp_ovl_adaptor.c:573:3-9:
 ERROR: missing put_device; call of_find_device_by_node on line 566, but
 without a corresponding object release within this function.
Message-ID: <20270101020602.Ma3u0a2H-lkp@intel.com>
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
TO: Johan Hovold <johan@kernel.org>
CC: "Chun-Kuang Hu" <chunkuang.hu@kernel.org>
CC: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: e0f44f74ed6313e50b38eb39a2c7f210ae208db2 drm/mediatek: ovl_adaptor: Fix probe device leaks
date:   1 year, 1 month ago
:::::: branch date: 2 hours ago
:::::: commit date: 1 year, 1 month ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101020602.Ma3u0a2H-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e0f44f74ed63 ("drm/mediatek: ovl_adaptor: Fix probe device leaks")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101020602.Ma3u0a2H-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/mediatek/mtk_disp_ovl_adaptor.c:573:3-9: ERROR: missing put_device; call of_find_device_by_node on line 566, but without a corresponding object release within this function.

vim +573 drivers/gpu/drm/mediatek/mtk_disp_ovl_adaptor.c

e0f44f74ed6313 Johan Hovold               2025-09-23  536  
453c3364632a1f Nancy.Lin                  2023-03-21  537  static int ovl_adaptor_comp_init(struct device *dev, struct component_match **match)
453c3364632a1f Nancy.Lin                  2023-03-21  538  {
453c3364632a1f Nancy.Lin                  2023-03-21  539  	struct mtk_disp_ovl_adaptor *priv = dev_get_drvdata(dev);
6a4ae7f095aae3 Javier Carrasco            2024-06-24  540  	struct device_node *parent;
453c3364632a1f Nancy.Lin                  2023-03-21  541  	struct platform_device *comp_pdev;
453c3364632a1f Nancy.Lin                  2023-03-21  542  
453c3364632a1f Nancy.Lin                  2023-03-21  543  	parent = dev->parent->parent->of_node->parent;
453c3364632a1f Nancy.Lin                  2023-03-21  544  
6a4ae7f095aae3 Javier Carrasco            2024-06-24  545  	for_each_child_of_node_scoped(parent, node) {
453c3364632a1f Nancy.Lin                  2023-03-21  546  		enum mtk_ovl_adaptor_comp_type type;
4c932840db1de4 AngeloGioacchino Del Regno 2024-10-17  547  		int id, ret;
453c3364632a1f Nancy.Lin                  2023-03-21  548  
4c932840db1de4 AngeloGioacchino Del Regno 2024-10-17  549  		ret = ovl_adaptor_of_get_ddp_comp_type(node, &type);
4c932840db1de4 AngeloGioacchino Del Regno 2024-10-17  550  		if (ret)
453c3364632a1f Nancy.Lin                  2023-03-21  551  			continue;
453c3364632a1f Nancy.Lin                  2023-03-21  552  
453c3364632a1f Nancy.Lin                  2023-03-21  553  		if (!of_device_is_available(node)) {
453c3364632a1f Nancy.Lin                  2023-03-21  554  			dev_dbg(dev, "Skipping disabled component %pOF\n",
453c3364632a1f Nancy.Lin                  2023-03-21  555  				node);
453c3364632a1f Nancy.Lin                  2023-03-21  556  			continue;
453c3364632a1f Nancy.Lin                  2023-03-21  557  		}
453c3364632a1f Nancy.Lin                  2023-03-21  558  
453c3364632a1f Nancy.Lin                  2023-03-21  559  		id = ovl_adaptor_comp_get_id(dev, node, type);
453c3364632a1f Nancy.Lin                  2023-03-21  560  		if (id < 0) {
453c3364632a1f Nancy.Lin                  2023-03-21  561  			dev_warn(dev, "Skipping unknown component %pOF\n",
453c3364632a1f Nancy.Lin                  2023-03-21  562  				 node);
453c3364632a1f Nancy.Lin                  2023-03-21  563  			continue;
453c3364632a1f Nancy.Lin                  2023-03-21  564  		}
453c3364632a1f Nancy.Lin                  2023-03-21  565  
453c3364632a1f Nancy.Lin                  2023-03-21 @566  		comp_pdev = of_find_device_by_node(node);
6a4ae7f095aae3 Javier Carrasco            2024-06-24  567  		if (!comp_pdev)
453c3364632a1f Nancy.Lin                  2023-03-21  568  			return -EPROBE_DEFER;
453c3364632a1f Nancy.Lin                  2023-03-21  569  
e0f44f74ed6313 Johan Hovold               2025-09-23  570  		ret = devm_add_action_or_reset(dev, ovl_adaptor_put_device,
e0f44f74ed6313 Johan Hovold               2025-09-23  571  					       &comp_pdev->dev);
e0f44f74ed6313 Johan Hovold               2025-09-23  572  		if (ret)
e0f44f74ed6313 Johan Hovold               2025-09-23 @573  			return ret;
e0f44f74ed6313 Johan Hovold               2025-09-23  574  
453c3364632a1f Nancy.Lin                  2023-03-21  575  		priv->ovl_adaptor_comp[id] = &comp_pdev->dev;
453c3364632a1f Nancy.Lin                  2023-03-21  576  
07c39476a75bf2 Tang Dongxing              2025-04-03  577  		drm_of_component_match_add(dev, match, component_compare_of, node);
453c3364632a1f Nancy.Lin                  2023-03-21  578  		dev_dbg(dev, "Adding component match for %pOF\n", node);
453c3364632a1f Nancy.Lin                  2023-03-21  579  	}
453c3364632a1f Nancy.Lin                  2023-03-21  580  
453c3364632a1f Nancy.Lin                  2023-03-21  581  	if (!*match) {
453c3364632a1f Nancy.Lin                  2023-03-21  582  		dev_err(dev, "No match device for ovl_adaptor\n");
453c3364632a1f Nancy.Lin                  2023-03-21  583  		return -ENODEV;
453c3364632a1f Nancy.Lin                  2023-03-21  584  	}
453c3364632a1f Nancy.Lin                  2023-03-21  585  
453c3364632a1f Nancy.Lin                  2023-03-21  586  	return 0;
453c3364632a1f Nancy.Lin                  2023-03-21  587  }
453c3364632a1f Nancy.Lin                  2023-03-21  588  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
