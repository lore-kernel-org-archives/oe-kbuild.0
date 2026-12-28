Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453223;
	b=OjYQcxcDOJoRybJ0dGvr6D5M9w14U6pu39Pc7czas/P6p3h0w2/6cvcN1RJvT3zrpm2K
	 y1wx5m4ohUQ+IO29A4EgExHFTE3MpbqSc8Og/OWHR9K/NlN4XpPqTcXmPPDkZPAfgB6S6
	 ZNwtnuMGz+rub3itKAHlsvh7QADJdGAybKNWMoc3tz98FmyiyvzDfXsJ0aLirBEMbx9kZ
	 OldL9r6sHYntGWBCcrTkffPGjdLDSuH6YVJm8w8pT9KCEt7UgK74nYqnbcnSLziqy9Fdc
	 2rAgOvH/+76nwkUVCwNwaBsEgytP2hpoJ9iiMqhRvlXIA2lu0DEN4a4Wq7uy2FTIVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453223;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=qT5YpLLAXu1Op1h5P7OyAWINKmem0/8wv1vLUy1kbSM=;
	b=JLC4hoZd/tGjjKThONdD04khLZPihVN5Os8Q1TN512kaIcYz+bqU3KzbRiyCf/S9yp6F
	 FXtKM0O7INgWA+0eGd/43jePsPokwB96JcnSaA0CZLavMyYoV8KivU66kuD6vNnPiZzUb
	 4zLz9SnH77MqyU+zphlJxr1FVxVrWJBEjoOJ4+fqRwmrixf9Q0j2Bujkkz33Wvd6WJHIC
	 QyQ5JheXA6+7IUln8PzCR5ZBE4lSqHFouVA2HxGi1kuhnZGTiU5aM+T8vBRKw1T5o8AxE
	 Idy3kfjAPhbjEq+vkO04UcGB+fGGB9VkU7Ha8NU9eU7SOWjFvfsTbM8+9FO6lbKTtKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRUXJbyg;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57D0606A684
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 10:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57D0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRUXJbyg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798453223; x=1829989223;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=qT5YpLLAXu1Op1h5P7OyAWINKmem0/8wv1vLUy1kbSM=;
  b=IRUXJbygNoQGNhDeFPG+5qW0YS52LqxqReavRnehn2ilXZD0Bk1B0GPb
   AQb1Qvh3nvoC+v09tYvZmSMd6UvyT7bHkCnR09ffj3PJafeO/ChwZ0sEJ
   S3Jn7OLmsyVkaGMmhIvPz+epHG3dvy1yZcRk5lOaUwnqZRuJvQPH4Ed6C
   58gCofMC8yfSroQ6A8M4lqSxJy/khBxkGlGT8zoevhJWrNhyjZ1oJ3xGD
   rrEWjfB8eeNCG4m6iy1vmHjkFrobMUHbp+kfp4lnFbVP2r+2oxOooO4iG
   HywbNudAoX3TJ1LwWImH5/gaMPVEZINC8AyT2u+T9/egWqRx2O/eJVGs7
   Q==;
X-CSE-ConnectionGUID: Y+6y3w3nSgG1VGhdB3klBg==
X-CSE-MsgGUID: O4Td5AEoT/yf/2sL/mLeDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7256458"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7256458"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:20:21 -0800
X-CSE-ConnectionGUID: 5e3jVuztQ2KrhWt4XXuwvA==
X-CSE-MsgGUID: 9flhLqSsRbO6TJkSc6XdPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20271047"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 28 Dec 2026 02:20:19 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi7px-000000003h9-3JYz;
	Mon, 28 Dec 2026 10:20:17 +0000
Date: Mon, 28 Dec 2026 11:19:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Message-ID: <20261228111714.ZkfKyjKu-lkp@intel.com>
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
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261228/20261228111714.ZkfKyjKu-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228111714.ZkfKyjKu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261228111714.ZkfKyjKu-lkp@intel.com/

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
