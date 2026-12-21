Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865733;
	b=yC+jK/QJJVK2c+czqF23uguktjUCUs4uAMgU7QOPq0g8/zfpfVCNjot2K0RSNckaJL/Z
	 9vdWbZ7+NS5toFLFa98aTgYx6d4ycoaGtO5zVcr84NdhGQPCz1L0+pr+GRL8LZkFAYES8
	 udwY8EHcRD2lvIMv+yJ9r5fTOkTDtBSlHqGFBsKvQ+7/5IDuKbK2kH2hANos0CliKQyBn
	 GuCPOq4kxKl7oofkkqsrjXsNUeWMNXSY9bt5DDBuQrFM88ZCuaJkN+khOXpBYhBJqCSXI
	 NtwiCVyIMdKSxPF0ICsnZnlbTgwTkSbPw6DeHLTxC6vHrkAgO0m82hwqoE80Jpkb8jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=F755ekQ1B1kretOw+8j9iWSMwq6pbjS8Pm035SPMXJw=;
	b=dHJlCw1MadKmXVhL7Iyef/IHJl3KiTMq8Ie/PwbupBLbmVsG5omkKvcKIicDFxKrIN0y
	 bNFMV/u1SgvqKrkPF9fh5SFpAOftdA4hs+sg1ZKXjYcl4UfJOVmn25uOVQoyDJBb2i71c
	 FiKrqITJCJmKL1ks5FrVY+4Ib+lBBYnwAt2hrSKYYY0VVy/QKYTLkMKyl3wJDLYvjQoIv
	 sRe+lpgNthjbxRfVthWk9Z4w5vHAS3umFSXttmazIMECfLO7Q39MYP+9jnm71LD1QbeoQ
	 vYnvKmnTO80TN7EW/3c26FgCsEXvGC3cMIymWNX6NbVng9n4OKb5lP1kR230n+MtKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWejg6wl;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3AD606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 15:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWejg6wl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797865731; x=1829401731;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=JxyJ0SxE7UARZ7tt9KsXhVaSqW3cFarIJKGAIAP+2SU=;
  b=UWejg6wlEDRQe7yai+JD9MiZ+YlBWUeWN5PY94JN2Urx9HAbRBfhYboO
   Hqzahx7R2WRj5akxjyA+ECXiX3C3hN4/PTDjDvOoJTO2GvKDfK/d1Qbtf
   btgDZ0jBTaQr2PBQqMR35W7XEksvR4oUq5XiLy4CtSkoKpzCTEJbssHCu
   0dNoQ9VoC+Hmck4fcBvExI13nCvhZttetjRWXF1dMj3nPSIceQy8KWsRb
   gCG7OgJqW/b25lVp00sReNWqyMo1s2W/4JLHom5W76k1rRV3wdBWnbCvt
   CMLbX8Y9OmlFKSStVBMAK0Mmij0+roqWMkIQsBGi13xuKwXeCaSXU4Tvn
   g==;
X-CSE-ConnectionGUID: 4J58w+7WT+agSItaF6oEVQ==
X-CSE-MsgGUID: An7s4Hl4QG2+oXdWQ4+I9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1712351"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1712351"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 07:08:50 -0800
X-CSE-ConnectionGUID: mgpNC+xESWCKyy3504g7LQ==
X-CSE-MsgGUID: /NFggznbQXa7wB+zLd8urg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18672016"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 07:08:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xff0J-000000000QN-0K7c;
	Mon, 21 Dec 2026 15:08:47 +0000
Date: Mon, 21 Dec 2026 16:07:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Message-ID: <20261221160305.NFH89YPu-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261221/20261221160305.NFH89YPu-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221160305.NFH89YPu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221160305.NFH89YPu-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-mangopi-mq-r-t113.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-dobermann.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-basic-carrier.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2500000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: /soc/serial@2500000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2500400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: /soc/serial@2500400: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2500800 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: /soc/serial@2500800: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2500c00 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: /soc/serial@2500c00: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2501000 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun20i-d1-uart' is not one of ['allwinner,sun60i-a733-uart', 'anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: /soc/serial@2501000: failed to match any schema with compatible: ['allwinner,sun20i-d1-uart', 'snps,dw-apb-uart']
   arch/arm/boot/dts/allwinner/sun8i-t113s-netcube-nagami-keypad-carrier.dtb: serial@2501400 (allwinner,sun20i-d1-uart): compatible: 'oneOf' conditional failed, one must be fixed:

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
