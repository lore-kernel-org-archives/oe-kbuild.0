Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042171;
	b=EaCIKec+y8yj2aRAbMCuyH3DR6oHoDl8zROJ2gxHjAdecPk+7Qd8zUWK5I1ms6FsDgSH
	 gk/gFecgtcVr1/OYthUJ6cHJt7XxM76N8N6rpzoqd+YY86aXZWY4dgLMfIO7/u4Qg2oaQ
	 bmrt4R5uH4oUujdKR/zq0FU6C42mHEkYaAvEhX/Mrx4gdumOCoV2LuquNc5vtikMcHw2Z
	 EojFD/pih2qdmSL4xonEopo92v0YBcKnpHgaH28xHtZY4P0K4XVAM4aodzr1ej9fAe9+P
	 sSADPCB2LF1UsrMUzC32riRt2BMKWdsrUUP7KsW11h2DXyOhP2Bc6t8WC3Aujdc9h3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9dO2hG6ZlbXcyFP8OlK/xwY3sWmxc4bLdjUibskhgng=;
	b=AWxy/+duDxglzQknSzZnRALCDX1sTlDzkIs5PduKm7bSbVSSEvQY8JLuBx65E8H2nPa+
	 hbAc3T/PpDirn9S7sAiL6w/Ud3JbHGdo06xwWs2a29a2eLxEOCgkgguwOzq6ATF9+u/Dh
	 LfAqn6yplLF4ftdNDYv5CO6exn5KxbA1sZeSeKMdFi4L+AWsUxSNxwMyUMByZhS2JBBe2
	 negr57abojtNya0dHfxbiToOvmRkHQ0G8ipBkwE9K5nQZ6qENcT5I41erJJ3quvH6pP97
	 c5xXS5A8H++aAqdQ2/ZmNTgFxsaRwB9/5J4usJvwERIUtRHNDgqFzZmN3zlqWgDCdAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GcP8EUh+;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BB4606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 12:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BB4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GcP8EUh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796042171; x=1827578171;
  h=date:from:to:cc:subject:message-id;
  bh=9dO2hG6ZlbXcyFP8OlK/xwY3sWmxc4bLdjUibskhgng=;
  b=GcP8EUh+juOmuHO02OLHsvKL12k8uYlIWn9DAOMkFILoFkkFdtLK4b5k
   LNTc1aQL7vWlpGNrpk86+qAtguWpb7JAEnHwnsMOxwK6NI8R9u6knTUgN
   +RDeIKx6vUazffCitYlKPCK0dVe3fYSW9Rss88hajQzWaupj3DBiUGAPe
   lSwd040VoHzIfEZ46nEcITXeXBkVGuO0kBnSBWuEJsvHeQxMtPlZ9JScT
   +ulQ5fOAE7l2za69NgPf4LEF+7Dp+ygXOOJL0RqvBvSiwdw1o+mqBA+KY
   noVuuFk6zoFwu1tkcaNfngrfaF+YONJgeKFoEKBF6oWF/PZkIEsgrrb+k
   A==;
X-CSE-ConnectionGUID: /n77s8gHRzCaPsbX8Y4IGw==
X-CSE-MsgGUID: dS/bi7ghRMem2H+XBfjg+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4712121"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4712121"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:36:09 -0800
X-CSE-ConnectionGUID: FnnHfgMySN6HyL47K9EhWw==
X-CSE-MsgGUID: mwJL6pI4TjqOw/oRSgpsMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13267981"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 04:36:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY0c1-000000001Ms-32fb;
	Mon, 30 Nov 2026 12:36:05 +0000
Date: Mon, 30 Nov 2026 13:35:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [gclement-mvebu:mvebu/dt 1/10]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261130133315.gzBxCqZF-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130133315.gzBxCqZF-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130133315.gzBxCqZF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130133315.gzBxCqZF-lkp@intel.com/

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
