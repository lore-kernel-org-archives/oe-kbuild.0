Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735336;
	b=cHyKxw5cqVH0PUL7r/1V9G/ycpwKg8jmRnhiEszhZP6kNH+In55Exb3Noefh0G/zgaaV
	 j6lZHq9VS8U+in6mr7nsYCx0Qv16DR8lQN+Kp23+E8fKpbfTkDL2AY2TCCnUthMQSnoqe
	 xBPdMevbOQFt4/EyabvL2I5+/+DV+NPP7zyxq7ksow/6yoGlYcMDQ/yTRKSUVRUjFErxl
	 9hMHrDzBUR93G3YAxOI80vGEncPFiBraVmXWeQWE9fVTZJfqm+Ze9JDkq7EUrNR7bGxV4
	 LRf367l4IHQZ7Xa+ajCBgoO5togUUP2WIs3tuoNKRPTMHFHu4BxfE8LQMDNnWnhdjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tWq0NFSOc+F3dyUH/MD0CglV/mBWGPooOKQ2YEKL1uQ=;
	b=v9hA1zFPpHVz9rTv7MdGX2wXt/bRhXahEvLjtVZxfvfvfx1LI2KKj2H3WKf365UqiSJ/
	 hmn1vgRGFs1mjm9GU5dqXIyzIw91dEEeYpYi9l5+fpza/iF6oaRqSRsWCqWcldf2XMS3Z
	 YKzYyQyVIYSf2NEaJKik7uANQgtHpm+Hp8+86Zu7c7LmoYCWdmstvpGGb7Lx8RqecXGtt
	 SvAswOJVLis9P9/QSItRjH8EFZIkTFgg7DuNjc50d/6uyG+nO/5IqOd7RuZVatgafxRY1
	 O9SsECzI0f5Nw/Y0JbYPskSbl9AcPJUhIrYc3GGjcAV890POKeapnJ4kVspgo0LY/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G5IaQHfY;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A31606A688
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 16:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A31606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G5IaQHfY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798735336; x=1830271336;
  h=date:from:to:cc:subject:message-id;
  bh=tWq0NFSOc+F3dyUH/MD0CglV/mBWGPooOKQ2YEKL1uQ=;
  b=G5IaQHfYz6k1WyciVr38d6Ya/kIGLvmYxdVzz7GtdGVkYDHV6fJUqE2n
   KTA6KejOKPjd46M0QSLhO5JG3nUu0L/O8tRpZQuZbc1H9UzUp1VT24Gnn
   ua7/KKKfX2rOeu0tCoI1GvV+fcEABXbdQaTgZ0rDD/Yocjb+gYRi6Ixa5
   9ZpzoSrzUgx8YXPmOz5zgmajNPgbGgJUKElTYufvhYe99+2hlBnrv9hYQ
   YlKeLFTW9eWZD1p35HnQRKdTBAn5FHMYaRiRpxI7f/PWlu7N3lKYvk1Ir
   AspVzmkOoHUjl8Fm666gvZonK+6V1tHrU6P6JONB0qsGd2pSiKHT8KB1e
   g==;
X-CSE-ConnectionGUID: PsFdwgMGT1mQmRj7fYqXoQ==
X-CSE-MsgGUID: vOW9atHpS6CsheSyzgh9fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7681963"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7681963"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 08:42:15 -0800
X-CSE-ConnectionGUID: e0mwNY/oRbOe2DuU54DIcA==
X-CSE-MsgGUID: OD3FjZFlRz61KO+Run4W7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21244986"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 31 Dec 2026 08:42:14 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjJEC-000000000Vj-1Un7;
	Thu, 31 Dec 2026 16:42:12 +0000
Date: Thu, 31 Dec 2026 17:42:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s-v7.4 11/11]
 arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: /connector-1:
 failed to match any schema with compatible: ['pcie-m2-1620-lga-connector',
 'pcie-m2-e-connector']
Message-ID: <20261231173242.2vaekJZC-lkp@intel.com>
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
TO: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>

tree:   https://github.com/krzk/linux track/x1e-t14s-v7.4
head:   7c9964d7d4d3ecbd06f0a914fcd899e23f34d616
commit: 7c9964d7d4d3ecbd06f0a914fcd899e23f34d616 [11/11] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2 1620 LGA connector
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231173242.2vaekJZC-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231173242.2vaekJZC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231173242.2vaekJZC-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible:0: 'pcie-m2-e-connector' was expected
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector'] is too long
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: /connector-1: failed to match any schema with compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector']
--
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible:0: 'pcie-m2-e-connector' was expected
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector'] is too long
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled.dtb: /connector-1: failed to match any schema with compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector']
--
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-el2.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible:0: 'pcie-m2-e-connector' was expected
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-el2.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector'] is too long
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-el2.dtb: /connector-1: failed to match any schema with compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector']
--
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible:0: 'pcie-m2-e-connector' was expected
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
   arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb: connector-1 (pcie-m2-1620-lga-connector): compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector'] is too long
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb: /connector-1: failed to match any schema with compatible: ['pcie-m2-1620-lga-connector', 'pcie-m2-e-connector']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
