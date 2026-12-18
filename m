Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630131;
	b=Yrrj4CW7H85vqTyFZR5XG0SNWXvuwLIlmlvk1X93XM9ReBDuuwVa79bxIqCa/cq/V8PE
	 5RdgPX7CfBSTpuqcFxSxDiRAtNaOEeNs4OcKyGfODBKB66sraceSor5HIHaJGjL1aCMcA
	 mKK/NHZ4rQqMJBUxQJt9afqzrCshH+JGc8cuBFmv0vi0Xl8D7dD7R9lPsmCOTPJdJkwtI
	 kw6pil2jITcOqo7DYnJK2+DIWKCiTgwkUelMn+JhQ1OCW/jgndznG78aeeiUzp/7d7t56
	 85hDCZ4YMecoZqapUUiIuu8qi563KAQ4UMGYKQmIZIQ5yeih8CP6KauGqNE3gB0rZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=82G5jvcSaXObO9vNY82xbVr7wqTqy/NV3dQVvihzSpw=;
	b=Zjed/YwhhWw7Yw/trsRgsdSGlr53TxwQ4HlHwqkuRJlkox95B0p6w/KxON8OG/xnoDex
	 8xtGKiueTVT2ovVqP/Pj7iDP89WHoybMCRVnbdKhq3+QvI/N5vLkMd1YwIJpmcjZJqWQQ
	 w1aeBn3Giz/PpB1x+PbE6X/CUulLeb4esaA4hZCyQBtgNexrN0+gBVjFt8S5wo1adYc6o
	 h9tnZgmgaSi0bqMzoM5vdMvEqkpuTk9Jj2b8XeWVuJvs+rN/nbHVuEzCYPgjRBtvOqeBp
	 gSzVD4JU+DfjbHxQwrsn65MWnzmeNcBQaylHA5z9KkxiUQyKjDJPkpX7+LENS3z6mfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVS8uuax;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFA2606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 21:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVS8uuax
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630131; x=1829166131;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=82G5jvcSaXObO9vNY82xbVr7wqTqy/NV3dQVvihzSpw=;
  b=LVS8uuax6ZCdpvlHeWzacU4LcjAUvkaX2rmRnipFBZjn718M5Tb0lk0v
   AD+TZlu2qhzPHAxJl6roBnmXtOFozxFUGJbi2iE3iqCvnFRfip9SJEcEN
   ejh9U/43ieMNjFWShkgeJnRg/ggkParTuGrnkxI2gMXLRqBYU9y/eYNH1
   asqfq6cYlkyM456MMiOPKWg6aYOLQxW2Gcpsazi1QlarqUKnOPAsUTGec
   TKsJzBLJ97NFG4Utv0anQFPSDBCW/m95S0rTO7ZBwQbNIUhjMAXT8AaNz
   zxOh6t99zoRegmTmQoUSxatjSIdoPo+8jtM6Z2CdF/wJDrRlGC/oMjJWw
   g==;
X-CSE-ConnectionGUID: qDEvhBdVRZu39WruXNl5Gg==
X-CSE-MsgGUID: fgwTb6E+TIe9DWOc/W4UQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6684773"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6684773"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:42:10 -0800
X-CSE-ConnectionGUID: 1NCaKBLlTtW8K1bi/kE7yA==
X-CSE-MsgGUID: h3Mmxu8ISUCCe7XMLT47uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18856830"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 18 Dec 2026 13:42:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xefiH-000000004i5-0eP8;
	Fri, 18 Dec 2026 21:42:05 +0000
Date: Fri, 18 Dec 2026 22:41:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Message-ID: <20261218223217.03r5c5oH-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
References: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
TO: Angelo Compagnucci <angelo.compagnucci@gmail.com>
TO: "Chen-Yu Tsai" <wens@kernel.org>
TO: Jernej Skrabec <jernej.skrabec@gmail.com>
TO: Samuel Holland <samuel@sholland.org>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Paul Walmsley <pjw@kernel.org>
CC: Palmer Dabbelt <palmer@dabbelt.com>
CC: Albert Ou <aou@eecs.berkeley.edu>
CC: Alexandre Ghiti <alex@ghiti.fr>
CC: devicetree@vger.kernel.org
CC: linux-sunxi@lists.linux.dev
CC: linux-arm-kernel@lists.infradead.org
CC: linux-riscv@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Hi Angelo,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c9700803be8261f3f0bb59c6032936a4c54ac95e]

url:    https://github.com/intel-lab-lkp/linux/commits/Angelo-Compagnucci/riscv-dts-allwinner-d1s-t113-Add-UART-compatible/20261218-093213
base:   c9700803be8261f3f0bb59c6032936a4c54ac95e
patch link:    https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci%40gmail.com
patch subject: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: riscv-allnoconfig (https://download.01.org/0day-ci/archive/20261218/20261218223217.03r5c5oH-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218223217.03r5c5oH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218223217.03r5c5oH-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-clockworkpi-v3.14.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-devterm-v3.14.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-dongshan-nezha-stu.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-480p.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-86-panel-720p.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv-dock.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-lichee-rv.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-mangopi-mq-pro.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1-nezha.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/riscv/boot/dts/allwinner/sun20i-d1s-mangopi-mq.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
