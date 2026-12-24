Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120987;
	b=FXQBG6eyZiun6c52KGb9+7qfQMTMRF54yP9nJQ5DY8PTr1QF6EeJaQgJukmTTOQ5AnlQ
	 wXhxy7KibkvoNxzQVEwcJ7ZuvbBeEFOX/pOikQZ6L0lHyBpCa3mILG4I7PjnBbFc7t43H
	 95y8g/45FOC4S7mjze+RQxaBf+sC2la7Clt9Qdlg/QwD7WCU2YhTI3GmeIMEiqrfUuiL5
	 bRfIFuvlr7ovngzn+o5byRh5YLgMW3lEn4MpJZhPTXE9si3gfv1//Thb901kn172whaBa
	 NvApyQ5k94VzJ7FvcZ/Ndm0S99PdVh1ZaC1Y5k3b4Q+muBnBTtdVlKUKMNuy/r5uRww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=8IRYjkovMW8B77cuv2eM+NPwrnTmvuD+yPb05vkEWjs=;
	b=ulcqCmisTnUpvmL1j1S+t+9VPrtduTfBQpPP5YoLmK6cDKBSe5kcJlUzFGO4LHoaoykv
	 /vwHq68ba9F2wx9Zvtq338lFo1sTUjTAgON1n0CpSOL24BW0j4GrPQYq1wLrJFfaTlAs4
	 YtuAbZ8ZitzKCfO5+P1uAsEq6Ji7qwdIFCzONOuYsqz87RAxQHRW7xofG4kKZsjznP9e+
	 BZDzwz8pZj703koqsukeOEHCJpPmFUiwAB+LWaxfEJ9ir3JCnLiT0Sabs+tPFhLY6q628
	 rcnI2LK2fzFekgybbuTFPfcPZl6/qCgezA7yfxQOh3JXRtsUmORzxhgQYcZpafiLlSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQq3bhdq;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0342606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 14:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQq3bhdq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798120985; x=1829656985;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8IRYjkovMW8B77cuv2eM+NPwrnTmvuD+yPb05vkEWjs=;
  b=lQq3bhdqdYoU+BuBLnbRTkCGvtmI6l3Z0V2akB25JEEOZpBHvONln79e
   VFMSuoXcCutKcxlShRdP+rv4lJYA9ODucu8lQyoFK5U/wPHgOfv7/Chts
   Z1WUsNGsTlSgT8DeR5eJzaqlivis5520Cspm5WBebNp/3KqU8RSENtEtu
   L6D2nz3UzYChZmZeemwtohWO//dvoBecf1zxIHZERT4ItrC3vMZuU8Ktt
   4CnXi7lkfemftknK2nPIxEcn1y5haX8o+XKHwt/DXf3zKKH2h3W1V6D5Y
   CEVs4mTpv8iwpD1qBbFvdoG2QF/GhAWWBlATBjid3YDzzjjGhJYlznadT
   Q==;
X-CSE-ConnectionGUID: D/2fViQQQleiCilOlLLo6Q==
X-CSE-MsgGUID: 00UHkT7zSkmiLzJLSFakAA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7252795"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7252795"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 06:03:04 -0800
X-CSE-ConnectionGUID: iHOwq2/DTSG68/cSa4ZbPg==
X-CSE-MsgGUID: YLbmcknXTS6AqlwvOLR43w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="16709810"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 24 Dec 2026 06:03:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgjPI-000000001rL-3bHe;
	Thu, 24 Dec 2026 14:03:00 +0000
Date: Thu, 24 Dec 2026 15:02:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v19 6/7] arm64: dts: rockchip: add NPU (RKNN) nodes to
 rk3576
Message-ID: <20261224145411.hYXHtsL7-lkp@intel.com>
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
In-Reply-To: <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
References: <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
TO: Jiaxing Hu <gahing@gahingwoo.com>
TO: tomeu@tomeuvizoso.net
TO: heiko@sntech.de
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
TO: joro@8bytes.org
TO: will@kernel.org
TO: robin.murphy@arm.com
TO: p.zabel@pengutronix.de
TO: ogabbay@kernel.org
TO: zhangqing@rock-chips.com
CC: ddrake@baylibre.com
CC: royalnet026@gmail.com
CC: sidong.yang@furiosa.ai
CC: ulf.hansson@oss.qualcomm.com
CC: abel.vesa@oss.qualcomm.com
CC: sebastian.reichel@collabora.com
CC: chaoyi.chen@rock-chips.com
CC: shawn.lin@rock-chips.com
CC: finley.xiao@rock-chips.com
CC: diederik@cknow-tech.com
CC: alchark@flipper.net
CC: leonard@lausen.nl
CC: vlwwwwww@gmail.com
CC: jeff.hugo@oss.qualcomm.com
CC: dri-devel@lists.freedesktop.org
CC: linux-rockchip@lists.infradead.org
CC: iommu@lists.linux.dev
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org

Hi Jiaxing,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiaxing-Hu/accel-rocket-factor-the-completion-tail-out-of-the-IRQ-handler/20261222-182940
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing%40gahingwoo.com
patch subject: [PATCH v19 6/7] arm64: dts: rockchip: add NPU (RKNN) nodes to rk3576
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224145411.hYXHtsL7-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224145411.hYXHtsL7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224145411.hYXHtsL7-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-cm5-io.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-lckfb-tspi-3m.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-luckfox-omni3576.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-roc-pc.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-lite.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5-v1.2-wifibt.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-evb1-v10-pcie1.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
--
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): clocks: [[23, 229], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@27702000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: /soc/iommu@27702000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clock-names: ['aclk', 'iface', 'aclk_cbuf', 'hclk_cbuf'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): clocks: [[23, 230], [23, 231], [23, 240], [23, 244]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: iommu@2770a000 (rockchip,rk3576-npu-iommu): compatible: 'oneOf' conditional failed, one must be fixed:
   	['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu'] is too long
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,iommu', 'rockchip,rk3568-iommu']
   	'rockchip,rk3576-npu-iommu' is not one of ['rockchip,rk3576-iommu', 'rockchip,rk3588-iommu']
   	from schema $id: http://devicetree.org/schemas/iommu/rockchip,iommu.yaml
>> arch/arm64/boot/dts/rockchip/rk3576-rock-4d-radxa-4k-cam.dtb: /soc/iommu@2770a000: failed to match any schema with compatible: ['rockchip,rk3576-npu-iommu', 'rockchip,rk3568-iommu']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
