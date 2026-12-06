Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556541;
	b=vG/VGY4Cob0fCIeXbjI/Bh9CRiWzACRojdCoxP3fJe2XclOCsw2GwW4BYnK7xQaeskAm
	 RKhxr09LmYH4VSIpUph299MLDJfFUilCVUrJDgDyxLypNhWpsI5qYOsfYrCaLFImtw+Yh
	 ox9LDybrPwbxoqhgxqyYCW6HbdncHdd+JnTRYLDXjNnKxVNFmZd1YFLWZFJ3rPfxTJQBU
	 bG0pxpjTo96PV9uoB+Fgc/PuJSPGQVHV88tU6b1lMAI4vZrqIskeaj1ggK4bQXoPuaZ9+
	 73fmX5m2FERaGaUzG5AMOXAg/h+k50rFVlq9LMd8Vu7qnACSFMQskl37UBrslMMxGOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556541;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=y4hhX+axkFfc/OjNtKDXMMd8sV98v33KbLfE/aVJswE=;
	b=gE2djWvGcx0cp/sd2SiLi2XOoCtgRyFL2a8SHXlBpzhszeOD/gG8TeeXiQxfh4Qlmwko
	 jsyGjATzjy+6hZ9s8THZ9jrhQEFd9FvnDmbwqAssAG7KJrgu90KJHqjns7P3q4Grm1CXC
	 LrfbFBXVQsKs4jBjzO0XLSsK6Je2cID9MssLAk56LAUcmDzbf14nu6jl/ctSVhZAi76/M
	 hloI2gGarkFtRshSAnnMjYDe/msBGTUZNZhGsUj2RdjroSZeTe0/yw/rCdd6TpZJv9LPH
	 1Lj1hp5LblseWS72xEaCzRNZWU4dTOXTbLU2ov2xs+mHkiqhyPRZNRnbfSVC0xkMtKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Sp/yYL84";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A77606A6A9
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A77606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sp/yYL84
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556540; x=1828092540;
  h=date:from:to:cc:subject:message-id;
  bh=y4hhX+axkFfc/OjNtKDXMMd8sV98v33KbLfE/aVJswE=;
  b=Sp/yYL8429/c4y2R1uEW9N2nVxyFM6sze2vf7lvG7YFVcMRdfEdVmXfc
   lKOQh7ol/iFgqKhcz/QPfE2+IxAhnU8re1k+v+AchnMtv7Knc6zqjOJYD
   UuwrNC0fNQd9TyFtgtDKoqlXvDPVqHUIREdpGc+w8L2R9iHCOR/toba3Z
   tjOP/iRL66ctQ3yq+Kjossjatk8ZaaOIMimwyg2NkYmWFhekX6pgHapYk
   ctCI6vlf3A8IG8ZMBCS6Dt/bn3LhLK0/2fuH7tXcee3zFq+iQjAyZamIu
   jI7g2q0z+MTSjMpOM70csiSR4B0jZCvd+LCIMaE5tjFZa5pL35Mfj6deR
   Q==;
X-CSE-ConnectionGUID: aHams1V+S3+P4YFckBXZ6A==
X-CSE-MsgGUID: g9OFJotGRIGAZ1SgomgPLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393313"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393313"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: tE9TKfI3QLefZD9buaFuIg==
X-CSE-MsgGUID: /nKDGBqUT3SdR3x42HYjpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930822"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wm-15BB;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/media/platform/qcom/camss/camss.c:4884:2-19:
 opportunity for str_true_false(camss -> legacy_phy)
Message-ID: <20261205005339.m3Z0bxoP-lkp@intel.com>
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
TO: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c3500c5ef648855b0063e763d3847688fe68711d
commit: 0ee6c8a921b13944aad03fcc30b18c6de31b8e32 media: qcom: camss: Add support for PHY API devices
date:   9 weeks ago
:::::: branch date: 2 hours ago
:::::: commit date: 9 weeks ago
config: openrisc-randconfig-r2104-20261204 (https://download.01.org/0day-ci/archive/20261205/20261205005339.m3Z0bxoP-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ee6c8a921b1 ("media: qcom: camss: Add support for PHY API devices")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261205005339.m3Z0bxoP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/platform/qcom/camss/camss.c:4884:2-19: opportunity for str_true_false(camss -> legacy_phy)

vim +4884 drivers/media/platform/qcom/camss/camss.c

a1d7c116fcf77c71 drivers/media/platform/qcom/camss-8x16/camss.c Todor Tomov      2017-08-08  4863  
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4864  static void camss_detect_legacy_phy(struct camss *camss)
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4865  {
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4866  	struct device_node *remote;
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4867  	struct device_node *ep;
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4868  
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4869  	camss->legacy_phy = true;
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4870  
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4871  	/* Find first remote-endpoint and determine if its a PHY */
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4872  	for_each_endpoint_of_node(camss->dev->of_node, ep) {
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4873  		remote = of_graph_get_remote_port_parent(ep);
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4874  		if (!remote)
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4875  			continue;
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4876  
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4877  		camss->legacy_phy = !of_node_name_eq(remote, "phy");
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4878  		of_node_put(remote);
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4879  		of_node_put(ep);
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4880  		break;
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4881  	}
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4882  
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4883  	dev_dbg(camss->dev, "legacy phy mode %s\n",
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18 @4884  		camss->legacy_phy ? "true" : "false");
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4885  }
0ee6c8a921b13944 drivers/media/platform/qcom/camss/camss.c      Bryan O'Donoghue 2026-09-18  4886  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
