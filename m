Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992098;
	b=Ciei5pVZ6DdLkmlSu9RI08qg1zHW+MiIR1SiBd+2vafSHBzCJKWnGi5zZ8coIDcwDHGu
	 HntdY0j+fO5CiHUIYiPHPtasn1kDSgN+Oubp0JZSKcckDEu3+2PV3m3GdBl49QJgmQ+hz
	 EUgtXjTAAvI5OnEVhpGgyKOweqtdB8r0Jp2VCB7JqT5fy4B7d67iwvBUSD4AUTg5MYOmm
	 QULy2k0bCa88CeRZUpw6N0iZ9Qg4FgLuqSUn0iMpspcO5FAYm9I/1ljCRrYddWl99zhUd
	 RLpP3QwMT5LXmcCF7bFU8q3tPfLy3ME3GWW8FI4h5EdDXHoimyebdfKqk/ntnXr2toQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992098;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zmv/2Pc5bt2Mj7cIg8Yfpv3pzxHQFoBnJOsOqlvRwHQ=;
	b=MXpXiGpvSKkGX+b1L67kzCJtT01bB0XT2f+0iHlGEelxBvtTLZenYoGXnn2Jl/haJ0NU
	 I7UZl6x0x0NaxZBzU9H6cBkZwqGWo0I4OcwgoOOFkDssbXVqNlEihzJ4aX3eBYASREpGX
	 e8Z9bBHBzhMPo4fek74EhafM/7phf/r7DWwR/URp1kbaDs09BR58lRxIRxty8vbSMtwzv
	 52ACVxcU3ffpTLhed2aa7sDiIoMtgH00JCzq796P2j9y4L9JIp/D1lpffep/KCtNIeyWD
	 d2PsbY/yJ5Jk0hCaAl+lvaFcY4nHlnFLjOLfVGYdcrUyiqk6d8orw9klwuY0PPAq7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJNlEEyq;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5923606A336
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 12:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5923606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJNlEEyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992097; x=1828528097;
  h=date:from:to:cc:subject:message-id;
  bh=zmv/2Pc5bt2Mj7cIg8Yfpv3pzxHQFoBnJOsOqlvRwHQ=;
  b=YJNlEEyqo3s/ROiBR6M8WnE38TptNhM4XYv2TytQZD66cpgYjvw0UajZ
   8uXJMVvXVDKocERq0Y8rr6dtSml4b5iAWHQhJfb89nzCDZ8cjtFJkxSUe
   IpYmpbw3g+XnHB+vqqH15ITFQPRK7Lh8QGagbpzCWG/p4NrN25ukPEAHd
   TjRvpa5hBUK9142CY12BhHyXVyjIT5SilT3Onfu9WUjRRI0Gg/hh6x1F/
   LLSL/f0wejkEpO/oQcBzoBNF9OdImD8QHtnAW6QK3XhQX7++Y44E7RNnZ
   lCGAxNqnA0BTslR54izvjYVqdOXP7L+QmkBscHZasWbRlpiL0iLDMT1dF
   A==;
X-CSE-ConnectionGUID: lZiRPsCERfyW/4Mk7ymp4g==
X-CSE-MsgGUID: 73C3I+rNQXe0dTDLs4g0tA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5915961"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5915961"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:28:17 -0800
X-CSE-ConnectionGUID: VO+STDqtR0+c4BB7a9pPCQ==
X-CSE-MsgGUID: o2cT/YgHSlGgArdMSDhyWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17548493"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 04:28:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbzjR-000000001uF-3W4J;
	Fri, 11 Dec 2026 12:28:13 +0000
Date: Fri, 11 Dec 2026 13:27:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261211132358.JJFjRMxX-lkp@intel.com>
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
:::::: branch date: 22 hours ago
:::::: commit date: 22 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211132358.JJFjRMxX-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211132358.JJFjRMxX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211132358.JJFjRMxX-lkp@intel.com/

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
