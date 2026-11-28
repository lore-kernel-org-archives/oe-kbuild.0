Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795878033;
	b=jyIMHXcUl950VYTVvhlwGLtk/h26s0nt+SRjjry1ExQcgX6fb/6NE9aNKoR/C+uef3V7
	 KvJoo//MpjpoqUrZZwvhOuBNk9oU5kNaJq6caoQchn36ny1/b2Ti0h3MgdSmBnDTUD8nk
	 d3l3wteElyL65yuOHGJBpBZGPU99P5gkESnjRZSENh9nzsBSvuDgsKyOL8VYjOMc+gXbW
	 gV/djD9hpahmmNKAfTGNfWUlkYs6RrifqfALSJBlkioI+NJzpOWyozhUtzni1OMhteJV7
	 cBYFyUg2upHsSgkFaH6ykOdRYZfS/WjtxkWCr5ly2pa5U9fEw4Ss4RqX8ZTImj8Wi+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795878033;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=l3PY8YHC8tcBKNesWCJwve8OtXiqSPlHUYhqPcMjWh0=;
	b=p7AM1wrneyNGcYSduRdu15ivZ+iylJqvHkJHTE8yNEIAG/4+zEHjNmkPF1+V7BkSEqFX
	 6WBW3XFojcxQehxmFJlqml+gyVHX1dqwH5fO4q8GDmAmJlqc9fFlAhemRysQ7yhBKPrfG
	 KDoA33eka++r7JN8bpYK6ZhL1CQp7vIpfLaAoODsiGWaLx56es5NJ34yxKBmi9aXANEd2
	 vjJI8/d5vH/lUua+aFcnjaz+I6Ergx/hEf35q8U0ov14hZohcr1bub5CJvvJtt6TD9Ggb
	 zrG4ZFpSIv12g5MZOeKGVmr+KpASFPbPFo/ab2F/yUwLkIlX0QQs71+83CYpVGAGjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E74e6gwe;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AF0606A31F
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 15:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E74e6gwe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795878032; x=1827414032;
  h=date:from:to:cc:subject:message-id;
  bh=7FxD2AGpqpN5MV0SctNQ2XoWm8LDBtv4ODXfHKJYXjU=;
  b=E74e6gwexjk7O78oJ4Hgwdi276eHODOsxZe7v/QaVXMyi1Fl0UZUzaDr
   5h7YCEUPIffb10bZnRUjwLJleYB26SKr+Om1hAOosWQ/4Dcysi8N1znl9
   hj9LSsZvuiI5MTaEwA420CVaoboGetmOjL+O+5uWpPQjjYzU7vUfVgfo/
   ctHu6t9zl5lgAfaO3uULyCeXrrPsLx8YIPNVvFlDgE5IQaahtbbYGUWUp
   aWmS+gbNx6PAh/N9Hv+hcvH2J4Hz3TlWzTCsMvECkiKJsPsbTEVMGH6l/
   Zs0CVsuRtZuhNW9Gcni/JMiIaLuU4BQLjINsU6y+D8KNspof8urHT1fnJ
   Q==;
X-CSE-ConnectionGUID: gzb3X620SDyKIxjdYpbKyw==
X-CSE-MsgGUID: 0FyMZDJcR8GBDVdcodCPxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4768384"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4768384"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 07:00:31 -0800
X-CSE-ConnectionGUID: O46R7ddKQDKUEcweEpLy+g==
X-CSE-MsgGUID: lvyv/qDYSxOYfl0vUvOkZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12710083"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 28 Nov 2026 07:00:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXJue-000000000iw-2Pmy;
	Sat, 28 Nov 2026 15:00:28 +0000
Date: Sat, 28 Nov 2026 16:00:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [gclement-mvebu:mvebu/dt 1/10]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261128155336.RUolxQxm-lkp@intel.com>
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
TO: Georgi Valkov <gvalkov@gmail.com>
CC: Gregory CLEMENT <gregory.clement@bootlin.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git mvebu/dt
head:   276cef61eb25ac1a141a751b915049c784ab9764
commit: 76546bd86e9500705a0121dc7c38894917af6970 [1/10] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
:::::: branch date: 23 hours ago
:::::: commit date: 24 hours ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261128/20261128155336.RUolxQxm-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128155336.RUolxQxm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261128155336.RUolxQxm-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	from schema $id: http://devicetree.org/schemas/phy/marvell,armada-380-comphy.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mbus-controller@20000: failed to match any schema with compatible: ['marvell,mbus-controller']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/cpurst@20800: failed to match any schema with compatible: ['marvell,armada-370-cpu-reset']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mpcore-soc-ctrl@20d20: failed to match any schema with compatible: ['marvell,armada-380-mpcore-soc-ctrl']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/coherency-fabric@21010: failed to match any schema with compatible: ['marvell,armada-380-coherency-fabric']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/pmsu@22000: failed to match any schema with compatible: ['marvell,armada-380-pmsu']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@a8000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@e0000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): $nodename:0: 'sdhci@d8000' does not match '^mmc(@.*)?$'
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
>> arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/audio-controller@e8000: failed to match any schema with compatible: ['marvell,armada-380-audio']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f0000 (marvell,armada-380-xhci): reg: [[983040, 16384], [999424, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f8000 (marvell,armada-380-xhci): reg: [[1015808, 16384], [1032192, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram0 (mmio-sram): $nodename:0: 'sa-sram0' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram1 (mmio-sram): $nodename:0: 'sa-sram1' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
