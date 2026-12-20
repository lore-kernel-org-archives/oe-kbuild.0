Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805600;
	b=pVx/r8Owe+4vB/YXhYG9/wXl+W6xGOHr1zt7s49ieEdyQ8KPRK6msUGuvpQoDA9Pdtg7
	 p8cznXm4n1Gg8iMb5KT5MC4L5ACbPdq0WJbXKqKB2p13rIGBNPgO4yX6tR+9gDkuJY9Z7
	 lD51AKf3Lh3uAJhKhthqDXX5/tPK1nvOf+6TxcCYApqpCn3o3Bdl1VLSPk0pjKFjimb1b
	 NAmWX4IxbFC6upe26TlvfQuP1BOSsSer1m81mOwjallOx4Hlx4gGd6I2KbtNF5GfWESki
	 ntVahmGFwNr5JMnnf3VnYoJdFLt1ACIZBEbMhCMLIi1v/XCPuErA1FC/IX1V0c/No4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=sUXzMiKSilGXtXa9tXYFWxu0wIjxczUeriC1KUVQN3o=;
	b=EkKZVwpkxRvtc1nXYvR+fa0X/jOhzwfpdWrbyMeVA4SD4Rv+I1hOTattWaSKiL7QI2AE
	 kL2MIceHKn9D0OykLotgbHoGrDxpn+q5BKIMZ5LSEp/+/mAzdxhqo6P308VnyMPrHuH8I
	 t6RSyQDQz31qJ76jC8tFEMnoNX43TpJITGz3TfZCqwBvM412PnKbzA6qmq2RRNCk0mWGK
	 9dKJBW9/wbZMBLeYfaauhGnvfWsasTWaksPcVpoXgUq8lFm+4Mc/P9mZGzuOu54CM5MoF
	 Bgrqg6P1XMCKHH53aR6hyc+fLhps+WVjGX9gjrZq13/7X0TIvVRn94p9O8ecX7h1d1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZ3+fKLT;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290D8606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZ3+fKLT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797805598; x=1829341598;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sUXzMiKSilGXtXa9tXYFWxu0wIjxczUeriC1KUVQN3o=;
  b=AZ3+fKLTUj9q9bW29zDgnWMpxqEKvDCAQyl5a7Tisa1330mhQzDeKNlb
   xaCcm3+5ZOsGrrqR6PvjXzDbpkzVhc0R+8hUK60wFiyKXcDO1Ij5s2fo5
   qHErX6y+Cl815s7L52+9cMAdOlIGGHdranjKZSRYpyQl3Slv3AXRkppVP
   0HyQx+WkBKWdHv39OGW9IFNg2asn8JQSg+lsJvwidZYM+I5YlIUhUkQj7
   cMquuT9YGGwC1PilAeBrUi1lwvm7eLgDWipu4dC7r2/H0O4X7KcxPMSR2
   lnqHO7DFN44RGijQqyG+lliXWM8B3EWQ9UfiG4ZLFzgqml+Li/nQxjAtu
   w==;
X-CSE-ConnectionGUID: o2tSvvxGRzmnGUvA+EHOfg==
X-CSE-MsgGUID: g+32OlE+ROGyxP9TNQ4Q4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6896487"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6896487"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 14:26:38 -0800
X-CSE-ConnectionGUID: 6rlusrTEQo6XlllbQnf/qA==
X-CSE-MsgGUID: F2bvdZbuSva2dhOWb/bxSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18445978"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 20 Dec 2026 14:26:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfPMQ-000000000DX-261q;
	Sun, 20 Dec 2026 22:26:34 +0000
Date: Sun, 20 Dec 2026 23:26:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261220231828.U5XV8hZC-lkp@intel.com>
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
In-Reply-To: <20261217165244.2284702-4-weihong.guan@gmail.com>
References: <20261217165244.2284702-4-weihong.guan@gmail.com>
TO: Weihong Guan <weihong.guan@gmail.com>
TO: Heiko Stuebner <heiko@sntech.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Zhang Yinkui <yinkui.zhang@nanocode.cn>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: Weihong Guan <weihong.guan@gmail.com>

Hi Weihong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b26739a0015c6bf48c488be6965c86b4ae0e95b9]

url:    https://github.com/intel-lab-lkp/linux/commits/Weihong-Guan/dt-bindings-vendor-prefixes-Add-Gedu-Information-Technology/20261217-165242
base:   b26739a0015c6bf48c488be6965c86b4ae0e95b9
patch link:    https://lore.kernel.org/r/20261217165244.2284702-4-weihong.guan%40gmail.com
patch subject: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220231828.U5XV8hZC-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220231828.U5XV8hZC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220231828.U5XV8hZC-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: bluetooth (brcm,bcm43752-bt): compatible: 'oneOf' conditional failed, one must be fixed:
   	['brcm,bcm43752-bt', 'brcm,bcm4329-bt'] is too long
   	'brcm,bcm43752-bt' is not one of ['infineon,cyw43439-bt']
   	'brcm,bcm43752-bt' is not one of ['brcm,bcm20702a1', 'brcm,bcm4329-bt', 'brcm,bcm4330-bt', 'brcm,bcm4334-bt', 'brcm,bcm43430a0-bt', 'brcm,bcm43430a1-bt', 'brcm,bcm43438-bt', 'brcm,bcm4345c5', 'brcm,bcm43540-bt', 'brcm,bcm4335a0', 'brcm,bcm4349-bt', 'brcm,bcm4384-bt', 'cypress,cyw4373a0-bt', 'infineon,cyw55572-bt']
   	from schema $id: http://devicetree.org/schemas/net/bluetooth/brcm,bluetooth.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: /serial@feb40000/bluetooth: failed to match any schema with compatible: ['brcm,bcm43752-bt', 'brcm,bcm4329-bt']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
