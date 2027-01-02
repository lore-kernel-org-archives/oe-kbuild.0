Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871406;
	b=rVD01YQR7cDLlq88ZfXkdLv3WRXj2F8xVMkM1JE5MB9Vs1a+Ym00+Dd8uGSUlLrq2BZd
	 xiHBhODBLtpm3aKc/LUF7zpGZm2u84OFFzqmjI1pFkGi3ZgIXaRWt35NLbaAUqeamO56q
	 wR9YLRGm18Qh/BXQNiwbfGxhholFoqqpGpNfHYZ9DweVwv38ITBGKG3UBozCBRCnRUYuX
	 yXVCcZZwQrWmww+s8DwOSFLMdIXk78ZW1MAsvJLr9dLxbquYiU+O7cV66S707/7qNb48G
	 EHEyMJLX4auN/5zJjdW98mvKqu/BMzQlMnlNb7ZUNSpwx1Hw58IgRD0tfAQBoUqOxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MmsOUa+9UqBv5mMWSvJfjrDPDHvTOqoE/Z+HyQ3tJcw=;
	b=1uWS5pr3+QieSnoMyaLvO8ZrLf9MJ2lwI1K/O7WDK42CSM7yZyOgyDkNbDTaorDLucM8
	 flkjttOO95Cmkq8Zs//Lo7a/PfSjr+ClTughZypiT7b4stvQ+9JjO5Kx355mzp9qjfDNQ
	 Fpg6I71aR6JgPJVJHo6AVObRGsmlNZE5pGjWbBlb5zkYKB4QzaGsAmzDZzhEKP5giZYyq
	 Lf46lUkGdVkkxaW/waKHRxEXBOiYPrdM1gdSpHmVzCoZNViSJygszklD6MsSNGzBIFdA9
	 eGg3ramHSznfUp5P1HKdtk1ohwBABxdwrA3EIzFtUwffOy9xQ7WN/vt4+ZROdqOeATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWA51aLe;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F80606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 06:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWA51aLe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798871405; x=1830407405;
  h=date:from:to:cc:subject:message-id;
  bh=MmsOUa+9UqBv5mMWSvJfjrDPDHvTOqoE/Z+HyQ3tJcw=;
  b=SWA51aLehknqPZPyZYGJGTxvZJhWpeIhnmq/RLiLO5oPovIkmjS5KnrM
   3xtGMygdjdR/uyVBTicYqwVf8Wcbq/857xJxmEx3n+dryZB6KucwNZw30
   9i3v92KQXVTx/9XNuDuneMmvBiLLziEDlSAaMLOZACVZjNN2lH1SYWzCJ
   XU1FOweoYvMX+El53l9kXn9W8LLEfmIK/S+P7RB6PxMZzHKA4HdprOtsd
   UEIlYSboVCZDF6E8YiyKBM9Z1XUXYlRrkBVK5lq6go7C+07rQm/INPLUX
   H4ioFAk+ifNMmLrX9NDv2DnLidqj+cvmaqP6eeNl6zJivM2K5gOq21MOn
   Q==;
X-CSE-ConnectionGUID: shI5e1yCS9yKzrcqvZqM0g==
X-CSE-MsgGUID: o2tjg/JERMWoL5mp6T7Evw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7772248"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7772248"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:30:04 -0800
X-CSE-ConnectionGUID: G98a/LhBTF2XJ8LnX9et4Q==
X-CSE-MsgGUID: Ir4BxnEQTUm1NIpUXf3WeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22818071"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 22:30:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjscr-000000001A7-30mo;
	Sat, 02 Jan 2027 06:30:01 +0000
Date: Sat, 02 Jan 2027 07:29:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s-v7.4 11/11]
 arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: /connector-1:
 failed to match any schema with compatible: ['pcie-m2-1620-lga-connector',
 'pcie-m2-e-connector']
Message-ID: <20270102072546.FK7yx0CT-lkp@intel.com>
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
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20270102/20270102072546.FK7yx0CT-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102072546.FK7yx0CT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102072546.FK7yx0CT-lkp@intel.com/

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
