Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117070;
	b=uaQp4wKb5/DkqIH1eQkruPlJ8tBppHW1qT1oyiNhRj11E4soM9VpjgigAUApZNWrmZWq
	 feY1L8+Nx6VDVFsjLUVS4Z/ho77wxz+zhIUbfJl/coe1mMheKXLsKxGzKzMft2O+0CvKX
	 MBAX7/ENPOmRIT3gUgDjxkwc+zsVaHWYZDzAMKCD9uPyJZOpGAFHzm8sVKdWKZZYTutD6
	 wCU8/e56FgBwRRSepZQFTXT2dDadLoc3HEk9WnCO3BIU/KJb+AoERlKsP4+kcIngPGGYP
	 maac/VQgCuWGZksKAcnpIx8bTu0VQrtIwzgGCRhZOdunHYXLOdELDo28S4Fa14OUxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WCk9Ia2c5RV2ABsVvDoNv0n57TxpCppibxlhiZkNDyY=;
	b=tmd2q6kfQnF9TQ53AVEHKfMKA4VUUPQ8d/1uTfAVAhoznBpg/BDv4XLeOV0n5JoAC1BL
	 hBYKBA/tO4VX596vUdXbplGdPY/4oSAYiprNFUETP1gEuPozlqcOjjY3NodcGhmvXHya8
	 gbPtkigR+/aX/JoXCu12+dkueDCHUpE+UkrjE5KvCgVgn+nP9SR20YDJ57nG5KYqCFMws
	 sw+OKyFcBNVkPV0H6wL5YpECexpxdwSZrDyp+BmlgW5SyaqLuK48+x2lOqFRbPnRBWJ2V
	 P31+qwfgLZkkD52iCB33adK+xunbVbdyKMKtTygUzNesj8kX4oAXrDspzuMmWKh70fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbGtOX86;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C42606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 23:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbGtOX86
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797117070; x=1828653070;
  h=date:from:to:cc:subject:message-id;
  bh=WCk9Ia2c5RV2ABsVvDoNv0n57TxpCppibxlhiZkNDyY=;
  b=PbGtOX86k5r3gLPQ8PPjx/ihgpTvKc7e3MIbqTsZ1cxZvvXJDcmGNCTm
   nyu8s+eeOWa3vybDEcAcA0iylGKyij0f8Pa5I5PzpEgbfiOcBtqVif3Mg
   TX7CBp8BnSlL7g/3RrdeAl5QWr1UQUmGfisE8W6rcxj5BnmSVfwblAX5x
   IkW8hTADGos0WbkYtSpzGV/C3AMKGTk1OzyNlCrrWMDB7MkBss+gcI5Hr
   nvTPuZmiCtQedlyjDuX1wSLLLNlG+aAJg2Y2z5EkYThvS+RIe1u5IbA+o
   064rtEOaf0cz1dJdvb7KOxblDO7CB0faeV7ELw9D+eQzw9KAizU7web/e
   g==;
X-CSE-ConnectionGUID: E8uQd34zS6qc5pT/WKgyeQ==
X-CSE-MsgGUID: dC7Ecb6WRdy3UUNf21eBPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6186517"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6186517"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 15:11:09 -0800
X-CSE-ConnectionGUID: 4A4hkDddThOxo3KmRQVUTQ==
X-CSE-MsgGUID: CLqHaR5zRba4msQ1Z7uYJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16422025"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 15:11:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcWF7-000000002Fz-35QN;
	Sat, 12 Dec 2026 23:11:05 +0000
Date: Sun, 13 Dec 2026 00:10:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linuxppc:next-test 62/94]
 arch/powerpc/boot/dts/mvme5100.dtb: isa (isa): Unevaluated properties are not
 allowed ('#address-cells', '#size-cells', 'device_type',
 'interrupt-controller@20', 'interrupt-parent', 'ranges' were unexpected)
Message-ID: <20261213000227.Z2aYPqkQ-lkp@intel.com>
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
TO: Thorsten Blum <blum@kernel.org>
CC: Madhavan Srinivasan <maddy@linux.ibm.com>

tree:   https://github.com/linuxppc/linux next-test
head:   315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398
commit: 3ff27c9f16e0ba105b1bff554abb58c30dd2c875 [62/94] powerpc: dts: mvme5100: Drop #interrupt-cells from ISA node
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: powerpc-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213000227.Z2aYPqkQ-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213000227.Z2aYPqkQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213000227.Z2aYPqkQ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/powerpc/boot/dts/mvme5100.dtb: serial@8200 (ns16550): reg-shift: 4 is not one of [0, 1, 2, 3]
   	from schema $id: http://devicetree.org/schemas/reg.yaml
   arch/powerpc/boot/dts/mvme5100.dtb: pci@feff0000 (hawk-pci): '#address-cells', '#interrupt-cells', '#size-cells', '8259-interrupt-acknowledge', 'bus-range', 'clock-frequency', 'device_type', 'interrupt-map', 'interrupt-map-mask', 'interrupt-parent', 'isa', 'ranges', 'reg' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/incomplete-devices.yaml
   arch/powerpc/boot/dts/mvme5100.dtb: pci@feff0000 (hawk-pci): 'broken-usage-of-incorrect-compatible' is a required property
   	from schema $id: http://devicetree.org/schemas/incomplete-devices.yaml
   arch/powerpc/boot/dts/mvme5100.dtb: pci@feff0000 (hawk-pci): 8259-interrupt-acknowledge: b'\xfe\xff\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/powerpc/boot/dts/mvme5100.dtb: isa (isa): $nodename:0: 'isa' does not match '^isa@'
   	from schema $id: http://devicetree.org/schemas/isa/isa-bridge.yaml
>> arch/powerpc/boot/dts/mvme5100.dtb: isa (isa): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'device_type', 'interrupt-controller@20', 'interrupt-parent', 'ranges' were unexpected)
   	from schema $id: http://devicetree.org/schemas/isa/isa-bridge.yaml
   arch/powerpc/boot/dts/mvme5100.dtb: /pci@feff0000/isa/interrupt-controller@20: failed to match any schema with compatible: ['chrp,iic']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
