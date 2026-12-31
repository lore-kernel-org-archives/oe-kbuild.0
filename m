Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745361;
	b=oTpUOb9xfKlvyT2KOyDgn0y6lFOFq0xE/tCR9OUAM1QA0VLUp0bK8o798N1rmFKnLF+b
	 EfhagjYi/iYWEC/yPfCWgsE6G3qsqAQ/HLqklW7N8jd0ZnxTLOeUU7sv4uLkYja8tOAPT
	 QUai/mfadmhsNuFTxoBSCawpG+4Zqy4x1+JIc4XzXZtqyBxGCN1iu8mejyZOjuShGNjXX
	 xeeiI/wHzFyRaLdWXZV/69pwDhroPapGDf6dVu70D6uOOw0z9WJ/ZdO7q5DBOibpZ+Zgl
	 VqxQJGgvFAlvfR0n4VvDbUs89Danz0PXvoohB7pf6SJrvQ/PtXjscP4Gf5ZhT4BMgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745361;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c+Q7Ly+Rqpvz4RezHSMJp1MTyN1IO1wXat6lNmnLEz4=;
	b=Fz9tnjjW1kF2q0tw0kKt3NmCanh0aaWdK3H019Jgm+uVf/EuqbKrcoILm7VS2sjfdXEi
	 3TKNV2sr2aYEl23JUihQ0TfhPatYJ+hnwr2nuOh//uPKOqjRqzQnvCz1VQDtolJDb8dbV
	 68Z1826brRak53z9W9XCWhoe1Rv+jsLJGSKMvV6Fk+QfBS7ZO7IkfOtsO/BHaZF6+wUFV
	 sk+g1JRbj63ee1/8K6VWo6m35sWI2lfUh2VgpGaIeeHd3Rq/XQeBPq7SiDtD2pn+BXwdp
	 vLNLMPmr0a6U2W62E59IOMgG/B3A3vmRvpp5ZYJyx0BZyad9ZtSncQxTvB+OI1AdFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOn50awN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4AB606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 19:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOn50awN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798745361; x=1830281361;
  h=date:from:to:cc:subject:message-id;
  bh=c+Q7Ly+Rqpvz4RezHSMJp1MTyN1IO1wXat6lNmnLEz4=;
  b=kOn50awNUDAvHVUS1Rahc8ZTU6XrAZPeSsqQW5kwuphMz/5TRMx88daW
   RJk02cgvK6rQLoMqMaBRcrG4qCB0b38xuvtGPJmrAfcRuRln6w6U28fXF
   saYnSCF2VcUyxwEAqWw9tr7Zke68DJwV56xECtnurSHONfTfwiw5yYf4/
   +0n1zezJrpxv8eQb0JvhEsKHu/cpsXbGa4K0MEdS7ewgzsoHwxYdVcF16
   Hb25aafdQsR4TeamDsqlFGU261v8/7Ms1pza5D8alO/JsBuGEHi6/AOwB
   sPOymYakkPbpHQw3V21prkXJ60Rbka9Cd1AIyZSiDtuXP7tbEE3HVHHs6
   w==;
X-CSE-ConnectionGUID: JxxyAmQZS2WPRtcTXoclrg==
X-CSE-MsgGUID: 5s5Iz5lFQ7erh3CwHdZ+0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7783479"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7783479"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:29:20 -0800
X-CSE-ConnectionGUID: AygwS2uiS3+Cvbj8rE2Fwg==
X-CSE-MsgGUID: aqp2YQaNTQe/2ccBAWiXUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20911033"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 31 Dec 2026 11:29:19 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLps-000000000Zh-2o0W;
	Thu, 31 Dec 2026 19:29:16 +0000
Date: Thu, 31 Dec 2026 20:29:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/mediatek/mtk_hdmi_common.c:276:2-8: ERROR:
 missing put_device; call of_find_device_by_node on line 266, but without a
 corresponding object release within this function.
Message-ID: <20261231202221.YmXa5KpB-lkp@intel.com>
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
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: "Chun-Kuang Hu" <chunkuang.hu@kernel.org>
CC: CK Hu <ck.hu@mediatek.com>
CC: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
commit: 8d0f798862731c62b09e7138a9032964d70566c2 drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188
date:   1 year, 1 month ago
:::::: branch date: 2 hours ago
:::::: commit date: 1 year, 1 month ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231202221.YmXa5KpB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8d0f79886273 ("drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231202221.YmXa5KpB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/mediatek/mtk_hdmi_common.c:276:2-8: ERROR: missing put_device; call of_find_device_by_node on line 266, but without a corresponding object release within this function.
   drivers/gpu/drm/mediatek/mtk_hdmi_common.c:286:2-8: ERROR: missing put_device; call of_find_device_by_node on line 266, but without a corresponding object release within this function.

vim +276 drivers/gpu/drm/mediatek/mtk_hdmi_common.c

86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  254  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  255  static int mtk_hdmi_get_cec_dev(struct mtk_hdmi *hdmi, struct device *dev, struct device_node *np)
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  256  {
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  257  	struct platform_device *cec_pdev;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  258  	struct device_node *cec_np;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  259  	int ret;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  260  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  261  	/* The CEC module handles HDMI hotplug detection */
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  262  	cec_np = of_get_compatible_child(np->parent, "mediatek,mt8173-cec");
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  263  	if (!cec_np)
a71afdc00563d8e AngeloGioacchino Del Regno 2025-10-23  264  		return dev_err_probe(dev, -EOPNOTSUPP, "Failed to find CEC node\n");
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  265  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23 @266  	cec_pdev = of_find_device_by_node(cec_np);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  267  	if (!cec_pdev) {
a71afdc00563d8e AngeloGioacchino Del Regno 2025-10-23  268  		dev_err(hdmi->dev, "Waiting for CEC device %pOF\n", cec_np);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  269  		of_node_put(cec_np);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  270  		return -EPROBE_DEFER;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  271  	}
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  272  	of_node_put(cec_np);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  273  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  274  	ret = devm_add_action_or_reset(dev, mtk_hdmi_put_device, &cec_pdev->dev);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  275  	if (ret)
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23 @276  		return ret;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  277  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  278  	/*
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  279  	 * The mediatek,syscon-hdmi property contains a phandle link to the
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  280  	 * MMSYS_CONFIG device and the register offset of the HDMI_SYS_CFG
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  281  	 * registers it contains.
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  282  	 */
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  283  	hdmi->sys_regmap = syscon_regmap_lookup_by_phandle_args(np, "mediatek,syscon-hdmi",
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  284  								1, &hdmi->sys_offset);
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  285  	if (IS_ERR(hdmi->sys_regmap))
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  286  		return dev_err_probe(dev, PTR_ERR(hdmi->sys_regmap),
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  287  				     "Failed to get system configuration registers\n");
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  288  
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  289  	hdmi->cec_dev = &cec_pdev->dev;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  290  	return 0;
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  291  }
86b1e68fe0869bd AngeloGioacchino Del Regno 2025-10-23  292  

:::::: The code at line 276 was first introduced by commit
:::::: 86b1e68fe0869bdcb38ed5283a25931a5581ffcc drm/mediatek: mtk_hdmi: Split driver and add common probe function

:::::: TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
:::::: CC: Chun-Kuang Hu <chunkuang.hu@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
