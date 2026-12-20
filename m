Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744417;
	b=C87P/sF4VxBmJUFBZM9doAShEGf0Nl43zxyibUw3/oYygPXRvVUfS7fBh3OjztPe4BEp
	 yCmdz7pR0YcDbTZYjfcGauWiPAm6WoAz2NmGdfHpxnEhBXJyTTQfQYDvILikeOjHUdwF0
	 f28Jy41st29o4ezAj6G6r2OSBa7Htnyk5cJnUDMc86UnUJ5+/D26++/6htSNMSeVM0edj
	 by5ELgEYpdAEluuaK/2o0l88gHetX+x6BI2z0yj8Dy0lEKrxuXgQSndDPAnVQwweuByut
	 lASDS52Hs6DTqoWCoOhHEb0VcnkWIvUuxZoRmUZc0408Fr8//h1P+PS1pUKfIwYmIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=8LGttFrPoCYHGsl6rzCotpiVFB51GLCIGMi1ZTP6s/s=;
	b=CczIdA2/yy+EmAGaM1rYB9LwvD56idaWH8QaxgysvQX2xcmkdBmUWFp07VymgfnVXkT8
	 Z96u+7EUsfAuvlyONxIXczqGQ3Yod/k8CBIjKo2WIMoNTwcEuUQyInBeZIHi94OFxDhy+
	 CH753k/IHqt9/1Crk+oGn3iVurxnPkf7TFrFsl9yRWChysP1qHzHKUCpBa9OTGETZw2rx
	 2M5s9OsFSmKOXb5KYgBvPCIwVmjFesyEFYR+avCUC4e0KtdeQzVbQoaDZzYZYMFj0lgSr
	 JOfQyBwiySzJDrXQg/eYm5eq+yPbn1HIsSPGDGVLi25ax/hCzPcKCkB1YQ1/XT3w1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRECjh1W;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06219606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 05:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRECjh1W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797744417; x=1829280417;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8LGttFrPoCYHGsl6rzCotpiVFB51GLCIGMi1ZTP6s/s=;
  b=NRECjh1W9zeiMbeg49yORSpufe9wdSjyW5ytCnH1OSvMp6CE/46HsY7m
   d6Odr8ZW4EKmaasbWXSKmoxSo/Y1QJVocLVI3hsO+kkjBwcKvOeQerOFj
   +bRjXuFPmYF0K4blkavkmdNH9RuDCT97yBTOnqKMFMY8UFnnpSLAPRZlY
   RXd93Yg6vjKH+C9XI1kbGDGwwukg/66m0IodOWKHlS+8FJhFOR1F00ta8
   ypQ2x/Q58cCoBmaINc44NawC2iSss7l9FKS1phee2blgs/tepOTEGKwnc
   TnQWScRR0DIfZ5BBseoq/TDiJh4VGu0vcgL8rV1EBMs+CknkrNlMoaIrC
   Q==;
X-CSE-ConnectionGUID: pM6QYCbjRyWU/U2U/Qi9qw==
X-CSE-MsgGUID: FcbsS/PxR16kCK5XPOJTng==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6741969"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6741969"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 21:26:56 -0800
X-CSE-ConnectionGUID: ZcsF1oO4SZWPkLFH6wJLxw==
X-CSE-MsgGUID: 5uTobSLLTtKd5A29nQKiLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18308284"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 19 Dec 2026 21:26:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf9Rc-000000005ED-1Xmp;
	Sun, 20 Dec 2026 05:26:52 +0000
Date: Sun, 20 Dec 2026 06:26:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261220062356.ba8rXmNv-lkp@intel.com>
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
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220062356.ba8rXmNv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220062356.ba8rXmNv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220062356.ba8rXmNv-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: bluetooth (brcm,bcm43752-bt): compatible: 'oneOf' conditional failed, one must be fixed:
   	['brcm,bcm43752-bt', 'brcm,bcm4329-bt'] is too long
   	'brcm,bcm43752-bt' is not one of ['infineon,cyw43439-bt']
   	'brcm,bcm43752-bt' is not one of ['brcm,bcm20702a1', 'brcm,bcm4329-bt', 'brcm,bcm4330-bt', 'brcm,bcm4334-bt', 'brcm,bcm43430a0-bt', 'brcm,bcm43430a1-bt', 'brcm,bcm43438-bt', 'brcm,bcm4345c5', 'brcm,bcm43540-bt', 'brcm,bcm4335a0', 'brcm,bcm4349-bt', 'brcm,bcm4384-bt', 'cypress,cyw4373a0-bt', 'infineon,cyw55572-bt']
   	from schema $id: http://devicetree.org/schemas/net/bluetooth/brcm,bluetooth.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: /serial@feb40000/bluetooth: failed to match any schema with compatible: ['brcm,bcm43752-bt', 'brcm,bcm4329-bt']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
