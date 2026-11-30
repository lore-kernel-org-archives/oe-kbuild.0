Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033527;
	b=W8r9xGqovHtoOCK4ZPrQW2xzuWBy7xpSW9ZE9ZzYjLYTyTtJg6y348qPxVdMwTpbIW27
	 HEP1q9SCPvG3bAhgwis3PHIIv2REMBoUmJxv0WUqZwaclVkPg3j7N3E9yqKmzxcrPinlj
	 3Dh/qhsijKXN5dldrGyWx6OYLHEeIiALnednxKiRyj3RrBcKqhKdPEnSBH3gP0xdfRX2n
	 iJXXXNBcp6HU7zlRsJLhlp5cfhG0wA5dDGTxVtESrr1tI/CK1IbA/hit99YD9X9xtUDg4
	 igot/PDslQbsds+B8AnJ+Jmn8ebEynqaSBjRYhrnEkZbhx5JlWBXsG3HXMhVyYDg9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033527;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PauPQSGZJSSZeEWkCFqQELIcIJ0rGPSZzP6PSCSV3dY=;
	b=KF0yeccddhFVToqHlrZ8MY3Llhn16GZuFQCpAZ7H2qvCl/uzuQ/TaFUnUvlppMk7zcLF
	 wMkGPvLalUuz3XlIkkLYu8OpVJEb2ZBy4/9YuYGUptYTbOZcqKdAF9LBRir0dqGlapvMH
	 62KT8VZ2L3cGs0U1R71yCR6B4XuVHdUi4yAIMhdgNnLXQfo5apdQm+F1nEPKCHEwTU2iS
	 byHan4Q3mf5TxMpRm65XnZ4j+Z8NwOaqANphHZ1rVbow26qs7U4bAtigr61WqxHh/TQA8
	 jPBBoLVSOzx00WbfXEgaJ0vufx+OJpxgKOGiywBjjtcte807amnr+LaqFPqWhHxjG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HmrOmBTg;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E1A606A320
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 10:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E1A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HmrOmBTg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796033526; x=1827569526;
  h=date:from:to:cc:subject:message-id;
  bh=PauPQSGZJSSZeEWkCFqQELIcIJ0rGPSZzP6PSCSV3dY=;
  b=HmrOmBTgsTOQGVTd8PlgMgX3SnrieLaaTM6gGbHThPQc3tvUEHVBKLYk
   mvyruQ/P/2QZacF2yCOdqrBH4T4S7hCxFxk+OI1dJtb6zq9IJlf4+KYO0
   Z6klBZcCOHndA5f5j864s71QLL13NWc4o1EdGIQgvAo8J6/IL7R8aNQQh
   5UFeko5vJEmPodP2+1+mgOAiT+a7ybE+Me8x0XL5uLJ0KitfyBEF0uQxI
   BTnYSZ22UMDi3/j7oXMKm58Q2mqT74y9kU34gi/ui+v0Ijj4iCnT3iJv3
   vac9Hi2exNPwxuFlitfd4iGiddMRgYSDFYFt+mz6dh6K+x6VD8rgKEtrB
   Q==;
X-CSE-ConnectionGUID: DEOWyZ4nTL2u22LwNZXDug==
X-CSE-MsgGUID: lbcaPBR9QBGc1dYzBXakvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4846046"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4846046"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:12:06 -0800
X-CSE-ConnectionGUID: VSliDuQWTz+1l3XZIkzddQ==
X-CSE-MsgGUID: +o+9ZYS6Q3KqFpP7dKepcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12796675"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 30 Nov 2026 02:12:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXyMc-000000001LO-2Wcq;
	Mon, 30 Nov 2026 10:12:02 +0000
Date: Mon, 30 Nov 2026 11:11:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 97/98]
 arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: /soc/dfi@2a000000:
 failed to match any schema with compatible: ['rockchip,rk3576-dfi']
Message-ID: <20261130110155.B7oGPm4P-lkp@intel.com>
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
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
TO: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
CC: Heiko Stuebner <heiko@sntech.de>
CC: Sebastian Reichel <sebastian.reichel@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3e016cc87fb9ff7b4174f9338cbd31314428c1a7
commit: b4f857a1d2ca5999295247933d29ebaf3b5377db [97/98] arm64: dts: rockchip: add DFI node to RK3576
:::::: branch date: 16 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130110155.B7oGPm4P-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130110155.B7oGPm4P-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130110155.B7oGPm4P-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
--
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
