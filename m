Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623237;
	b=M4OHzZOT2UKcQfhGRK0gKOVe8kbj40wsKeLRmWN4x5L95CU9Oc2w+66q+/TaHgQMhNxY
	 Mb3rCl6+2NrOBuMq7upaikyhQti/0zNEdd+5acJp4UeRq1j5kUVEqq8tvT2lc7P7I5Hok
	 XGYVrO6CntKqJZMXwDDy/XmfKjsyNohedQjBZZHcUP+ia/4x/Q1YxwR/77H7/cFMFoLJ7
	 icPpVWJ/w+zif5e9fh38T23OG8eXkrIu24n8+knvQ6g8SA6WN+lDKNvmdOhz1FK1L2+/5
	 wMyoMpXG1uXEjAwssuxisXB8/lW5OMkazWP9ezOKjXRvxllxDGMLxIcYqzph5smCEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kLw1hTiZeucLypGYIfk1o6jfVizWeCRykqyIShwfTmg=;
	b=SIo2xed70bKAGCNlPrfo6RYlNLA6HWmID0EcBJk/fqM2RyHv/zMESW4Jbz9eLO8ci83S
	 kQq/sNe0IVkjqdNyOOBywj4Uiw+7vI461zKcG4mQQLrEwRLAiGb8knJ69VwPxVM4Wa15W
	 pOquFi/FTWcJ45Vw3X2VtYRl/vlZjvI+vRc1pD8/aZBnvSL6Ez4DJy7jcrmiPvrG/djZQ
	 cpPWbb7E/wIlbK680XR78524VroNsNPISg+QBHhG0YTjmAP9q5Z/tiP9Vm2g7o3Pr/H3g
	 LOo1VWjMrSYDqekRmwl7oWK9QrsxZPZZ4oVR1k/AQWpnAjovJPD1bpI1+6lVNOP1HsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j0oim8kJ;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C621A606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 06:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C621A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j0oim8kJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796623236; x=1828159236;
  h=date:from:to:cc:subject:message-id;
  bh=QIc3xcOynh82+HSVhjxnRagnpM6r2YvAK9eDE+70lVI=;
  b=j0oim8kJKBLIUH7HFInKYGt07lHQqsVjyu9/1D5O5/RC9wWLSkmoQ9x7
   n25j8l9zwvsQHKtdE11NEGjT3WfvKCG4loRk6VP1ffstairsYlGmArqWj
   H630uZzYAktljR4e4yFeR++sOBhH+HHznFLmzXrTrNgpKrIURPAEKLqKx
   yBP5I5mLXsF7DNvr1xy6odik1hOcrHVJTTJ5r7CzXwLc0j0L4J0tNw3F8
   CsGE1mfjA8B5VLYbUzPv1e4qzS/j4wAOOL685oCP4CnrtK3bYaDQeLkmV
   TJE1eg2ip9JJowXNCM6RM2LpuhInR1VViZs4a3kszOqJbpUeKC44zigFl
   w==;
X-CSE-ConnectionGUID: CBmSVtjoRdy4GjziigbLXw==
X-CSE-MsgGUID: u9cmPk4rQJaTzRykGxAVSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="272580"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="272580"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:00:36 -0800
X-CSE-ConnectionGUID: c3J1X8adQkCfoyN43hPU/A==
X-CSE-MsgGUID: BvLPwRnGQI6RgGiOVEHIaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14767864"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 06 Dec 2026 22:00:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaRm5-000000005Oa-1HHT;
	Mon, 07 Dec 2026 06:00:33 +0000
Date: Mon, 07 Dec 2026 07:00:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 308/364]
 arch/arm64/boot/dts/qcom/msm8916-samsung-j5.dtb: proximity-sensor@44
 (sharp,gp2ap002s00f): 'leda-supply' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261207065723.5XCFWPGx-lkp@intel.com>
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
TO: Christoph Rudorff <chris@rudorff.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Linus Walleij <linusw@kernel.org>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 21003f56f6e6bda6bf7e172563876bc36eb2e41e [308/364] arm64: dts: qcom: msm8916-samsung-j5: Add proximity sensor
:::::: branch date: 26 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207065723.5XCFWPGx-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207065723.5XCFWPGx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207065723.5XCFWPGx-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/msm8916.dtsi:1609.27-1657.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@1a00000/dsi@1a98000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8916.dtsi:463.26-466.6: Warning (unique_unit_address_if_enabled): /soc@0/qfprom@5c000/base1@d0: duplicate unit-address (also used in node /soc@0/qfprom@5c000/s0-p1@d0)
   arch/arm64/boot/dts/qcom/msm8916.dtsi:478.26-481.6: Warning (unique_unit_address_if_enabled): /soc@0/qfprom@5c000/s1-p1@d2: duplicate unit-address (also used in node /soc@0/qfprom@5c000/s1-p2@d2)
   arch/arm64/boot/dts/qcom/msm8916.dtsi:491.26-494.6: Warning (unique_unit_address_if_enabled): /soc@0/qfprom@5c000/s2-p2@d4: duplicate unit-address (also used in node /soc@0/qfprom@5c000/s4-p1@d4)
   arch/arm64/boot/dts/qcom/msm8916.dtsi:503.26-506.6: Warning (unique_unit_address_if_enabled): /soc@0/qfprom@5c000/s4-p2@d5: duplicate unit-address (also used in node /soc@0/qfprom@5c000/s5-p1@d5)
>> arch/arm64/boot/dts/qcom/msm8916-samsung-j5.dtb: proximity-sensor@44 (sharp,gp2ap002s00f): 'leda-supply' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/iio/light/sharp,gp2ap002.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
