Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818833;
	b=L7MkaofpwOd5P3JGWD7fPpDQWzAPDNij7UbggWb7+ErPApZIr1b7xoxpYat93jZf3LMf
	 3vjZ4/oDsn106LS+s53g6OyjyXliYxvW+y0qGFBBnZHKLZAJjYVpX9iH0I/Gi9PgDuiCL
	 +jQOlaShVv8ylta3nMLfMaqKy8Hr+JukW/a1GrFHheKIDhTg7Y35+KHwJKHIhWzAjONET
	 /JQBYx3Z77rzF1obtBxFrYuvLJ+CGmPA4bmgESSzGPzLYQzpz1h0nvObyQm0yMUYLDWDw
	 i1zRx9hAoV7vYpQX4kVv6QqysvBMmxZEXCKbRRjsR8oHzk0rLKXvijno/uyEHv0Wtnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pv8/4d1kraIxelxCm2lPAfsQg73SyBydPfomvYipiMM=;
	b=GxqiaAiq3uGAbRj9617J65FgxyAQ3wtUBICtaTl1fCvFzfEE52b7oPecdt8Stbrg6UgH
	 Rf/ND5sOrBjYGviU9miFB6MD5/kD68iXmUs9IQ2XYgOrsrLLRfZszeZ5ydX/j7M8OI6m3
	 3Z1h44C3+g6D1lMN5UlVjlnKUDv55NmupWwhv18NO3f+vkSaLak3jvpE6By8Jja2rDIFV
	 Nlvh63kVOXyPSLIVmXyAksAAkto5nNQw194kIYwgFZIRDTS5fWxTWO1Ll5QmVzchrgDGg
	 +9hjVlhlWbQwKHkK6tPvM+4sLYTIS4o3R3XhPB61AdyWPDYXnT8cAnzXP8R1csb4qlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZX9szlM;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EB4606A684
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 15:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EB4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZX9szlM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798818833; x=1830354833;
  h=date:from:to:cc:subject:message-id;
  bh=pv8/4d1kraIxelxCm2lPAfsQg73SyBydPfomvYipiMM=;
  b=OZX9szlMN9Essg3F+AFmyCO3lzRwNgp8cSOUctK4t4NYLSCrwfB+F7d3
   guXdvMHnUUUDUUoyypDlfnopmBKBQ2VHqCpANR9Gcb2Jkeq9uQrjYh4Nr
   TrebLIy7DLkXK6kQQIO7P+U2Ayywz7rFyO/8UTerBHv6V4Ifw7p+nJDiY
   X/bKK0PiyjvrjcBaQv8bYDkfKAw2iHi/mmlTeWDAGDFHjB6fouFATkEqG
   kR1SUhQFTPVoAaKwTfAwIijzXPmh8u1AG0t4ON8nPIwMBbKjdEROCwyVk
   v7gifgUwDDmsJIflv69GqWa+93cxJ7uTQ7Z4j4zHNtaL4ZZ1YC0GG5Tuw
   A==;
X-CSE-ConnectionGUID: z7wAS11OSEaa0ifob/FLmQ==
X-CSE-MsgGUID: 6rZFsHIdSp6VMKj3ygWT6w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7680952"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7680952"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 07:53:51 -0800
X-CSE-ConnectionGUID: M+tDygJ8S1i3HH1ZA2L6kg==
X-CSE-MsgGUID: hkQ0FHutSi+9lxoZnavQcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21003686"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 07:53:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjewu-000000000yD-06AJ;
	Fri, 01 Jan 2027 15:53:48 +0000
Date: Fri, 01 Jan 2027 16:53:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/mediatek/mtk_hdmi_common.c:276:2-8: ERROR:
 missing put_device; call of_find_device_by_node on line 266, but without a
 corresponding object release within this function.
Message-ID: <20270101165222.tSjlcZPT-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 8d0f798862731c62b09e7138a9032964d70566c2 drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188
date:   1 year, 1 month ago
:::::: branch date: 16 hours ago
:::::: commit date: 1 year, 1 month ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101165222.tSjlcZPT-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8d0f79886273 ("drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101165222.tSjlcZPT-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/mediatek/mtk_hdmi_common.c:276:2-8: ERROR: missing put_device; call of_find_device_by_node on line 266, but without a corresponding object release within this function.
>> drivers/gpu/drm/mediatek/mtk_hdmi_common.c:286:2-8: ERROR: missing put_device; call of_find_device_by_node on line 266, but without a corresponding object release within this function.

vim +276 drivers/gpu/drm/mediatek/mtk_hdmi_common.c

86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  254  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  255  static int mtk_hdmi_get_cec_dev(struct mtk_hdmi *hdmi, struct device *dev, struct device_node *np)
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  256  {
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  257  	struct platform_device *cec_pdev;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  258  	struct device_node *cec_np;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  259  	int ret;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  260  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  261  	/* The CEC module handles HDMI hotplug detection */
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  262  	cec_np = of_get_compatible_child(np->parent, "mediatek,mt8173-cec");
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  263  	if (!cec_np)
a71afdc00563d8 AngeloGioacchino Del Regno 2025-10-23  264  		return dev_err_probe(dev, -EOPNOTSUPP, "Failed to find CEC node\n");
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  265  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23 @266  	cec_pdev = of_find_device_by_node(cec_np);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  267  	if (!cec_pdev) {
a71afdc00563d8 AngeloGioacchino Del Regno 2025-10-23  268  		dev_err(hdmi->dev, "Waiting for CEC device %pOF\n", cec_np);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  269  		of_node_put(cec_np);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  270  		return -EPROBE_DEFER;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  271  	}
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  272  	of_node_put(cec_np);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  273  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  274  	ret = devm_add_action_or_reset(dev, mtk_hdmi_put_device, &cec_pdev->dev);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  275  	if (ret)
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23 @276  		return ret;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  277  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  278  	/*
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  279  	 * The mediatek,syscon-hdmi property contains a phandle link to the
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  280  	 * MMSYS_CONFIG device and the register offset of the HDMI_SYS_CFG
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  281  	 * registers it contains.
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  282  	 */
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  283  	hdmi->sys_regmap = syscon_regmap_lookup_by_phandle_args(np, "mediatek,syscon-hdmi",
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  284  								1, &hdmi->sys_offset);
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  285  	if (IS_ERR(hdmi->sys_regmap))
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  286  		return dev_err_probe(dev, PTR_ERR(hdmi->sys_regmap),
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  287  				     "Failed to get system configuration registers\n");
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  288  
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  289  	hdmi->cec_dev = &cec_pdev->dev;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  290  	return 0;
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  291  }
86b1e68fe0869b AngeloGioacchino Del Regno 2025-10-23  292  

:::::: The code at line 276 was first introduced by commit
:::::: 86b1e68fe0869bdcb38ed5283a25931a5581ffcc drm/mediatek: mtk_hdmi: Split driver and add common probe function

:::::: TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
:::::: CC: Chun-Kuang Hu <chunkuang.hu@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
