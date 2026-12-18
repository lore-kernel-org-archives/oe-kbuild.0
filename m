Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565837;
	b=yM+o1wXec/boHY7eBtoElwNn6l700sKZJ5z68m+KLRhA/R9heM4SuujBd04OGvmNrmd7
	 saoRy7OMuNYw7XOjcmYmFdH87ljSF+635ZZLiToT7oOWaECb7fX4USaayzleyvZiSkK2I
	 SrHz4+64M3Ga9MQ7B809UUxzYNJkXxJGG7Z1RGGvOpWnBoNw7t3NxdmHEzyXVfN/ZgDhx
	 a1XbnbL7wUvqfzp9i/DKkibCOaYjBOHYLQ7JWBI8sXBZwA3mgZeHOyJdaGbYfT7Yk63v9
	 8p2bxPhUZn5zYq6mEIEBvBk5JQajqeou1lIZpZycNvdvS6zlZeChEHrIyb6DoJbmQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565837;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nYb3H1GdvShPdoCcStFfTAbbSIKMcAWFyf1JZsubqm4=;
	b=rK0w1nUtLBwtmdcx6/6RTcATWz6GIvGkayQEE5YqJjypM2TjuKv+bTcam1xLIHII82Hc
	 xDn36M8tkRk1V/LYIo7DQO57L4kMWdfvqPm8tCStuVihqnjaLQMW0yuzkGidD0VXQPXSV
	 cp3YT0rQ9PjbMDH6dqTU++JQkUiHv/wxQfdnye8c7ayLtZQiLoJ4o3PMfFGC0Y5fVBE/8
	 h+oGCMwQWkt75mcF6yePQkYRkGwuxepDQYzPoCPEKTmAnm8Lsa/rDzKNyPzc0r13xlwbP
	 WaLHv6vqe2LGLPdwIBZSe6XVV1pE5Ly8iEviGI2XCfwWDodXwOQ+NnFzg+HAt8IhR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bI4Q/HYU";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608C6606A31D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 03:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bI4Q/HYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797565836; x=1829101836;
  h=date:from:to:cc:subject:message-id;
  bh=nYb3H1GdvShPdoCcStFfTAbbSIKMcAWFyf1JZsubqm4=;
  b=bI4Q/HYUTTfv9XiaPmQ8Qairt57D6JjxHi7zUMMxRFKM7T1TRtcCAEGM
   JrnD8lNVaNoEqOrablBBXWgcM4bu2TncMxauVfR4lEkgfPPlEZwO3Kjij
   +1mvo8rHeAL+bEpWIR9zj/4GjU6bKtKOC2ayctrS/1cZVXPCBZhTGLdUR
   EPhQTH/NtxD96q9dbyxlJUCqS15GQYvbJT1I6IhBiDD6Q9MwW6XzsymWh
   2HuYRPEJVQLKNgheyFABm7MvmY8xP4/U6uayBZy686JPRSR7ADQ+xmb06
   nlpi+lJ0bvVvYNojCO8Fnx9MbYJuBMV06ozlqW+A7HhJfJxA6DXj1FVSc
   w==;
X-CSE-ConnectionGUID: 2ppAcXRoReyyCLV8mp+UPw==
X-CSE-MsgGUID: 5yRfiHmyQUifvrBjLFXTSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756000"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756000"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:50:35 -0800
X-CSE-ConnectionGUID: cJ5uGtnoS5akuDL1Xdcfgg==
X-CSE-MsgGUID: PTXJlIleSxiTY5VnC/ANEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17964770"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 19:50:35 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeOzI-000000004QH-04o8;
	Fri, 18 Dec 2026 03:50:32 +0000
Date: Fri, 18 Dec 2026 04:50:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261218044521.pNERaJnG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Neil Armstrong <neil.armstrong@linaro.org>

tree:   https://github.com/superna9999/linux topic/sm8650/el2-integ-next
head:   f35d48f2ac65c55ba3f551938a0eda809d1ee941
commit: 8d56727e06ec75b039eb8ac939b44c7fc3fa153c [35/42] arm64: dts: qcom: add SM8650 LPASS CPU dtsi
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261218/20261218044521.pNERaJnG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218044521.pNERaJnG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218044521.pNERaJnG-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5234.27-5309.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5331.27-5387.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clocks: [[68], [182, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: audio@7b87000 (qcom,sm8650-lpass-cpu): iommus: [[76, 4352, 0], [76, 4353, 0], [76, 4354, 0], [76, 4357, 0]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-cpu.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
