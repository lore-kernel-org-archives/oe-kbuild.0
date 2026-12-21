Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882326;
	b=RrBByGuodqGV99fPGb+YLU6MUmMPjiNSHJU2wjC1gbxmDFtavjfLonviqxYIlFVEO3o8
	 Ienhqteovmgv1tdvXyzPQo8ltEgHkoJ2ya6IMeVC5H4xTlciOPaV/3wQ/Ksh0PDpmgkI5
	 UX6icEGwWT7/mmtAVR/iOE3qXMsQVMprYps09GN/BHnp+puVNGLIK7CTaogG0RtE87xJ1
	 5CQjAK3UDyw09RWmiGp/GTnrFgMLUU0k/xv+nnga9HlnTs6rpPSJmvt4R01AYC2ZlV/vH
	 Wrov+qezllPengsaJgcT7Hgl+5gouiqG/wonLyCuDZCi986yGVXgqg4WuZqaizTWOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882326;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=GpVLBgq0FMxcFQUSiniVK+Kbz58g+9InBBv9c4zw/FY=;
	b=hfQQp8QzdYWi+Ihwr4cG3ymY+3tVE6D/VSOZGWWmgXE/OQZ6+RoLKgUQ21OUuR6nOY8P
	 ma3ygydL8ieGS5QvlQ7RX7DN+5zaK0yz+ImMXqoHMOeY/h9uKU8l/3qUJg/pcdDJKGoue
	 quk5Njkvf4QTRA2UqHrETKHFW8sgGBXVMl/nnRci8t1E1GUID30D0S0NNcYYZpqG2NX8P
	 yjm8HnjtE0gYkhJs9iUz9bE9JnWyGMQLDC7cGR/2aS8OE4yUOUGK+BWCo4DpE90FSIGqv
	 d+RTxEnlCe3mz4l8h5DPqCSyF7dcyUTsPbAzlpLoo5xBXTTt9Pwhg3moo8gR9+8wEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1h8W7RH;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1B5606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 19:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1h8W7RH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797882326; x=1829418326;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EHbehqXrtwQKY6ddMZFhoCPoHx+nMBXbO6RZy2zmO8s=;
  b=c1h8W7RHvIh37FMPQNQWFmat1LwiLLu6H6C7ma4pZ7rmMA1lpHx0qj3X
   UYJSzpVda2tyb5mdBuWSNNvstsT4We3lk/7cuFmSNdfcaJ9T4ynSnC+Uu
   kAKvHacdEtqSLv2gqG3lieh+VJ+TIJdfXky2RNF0T80wkJv2Sl5rDOLuf
   0RrC+H7B2PlW7NGNWBCHhAPripu/LCYKBjfCuD1DiTBMORQTJZK+aYTo6
   WZxWDaooMCxSplTbYjosauhhPwt4gWPwkcEWNTdfxE5M2/2yp1ewPIla3
   kRCvpaUwkWtc2vZ6hawuxdungi7cJ3sOSdfICRK6eI+OkfrmgnRtDei4D
   g==;
X-CSE-ConnectionGUID: lswCvkRPSQOyFUI+OZuxJg==
X-CSE-MsgGUID: Rpl30pTYRFml1sZZPuj3Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="979812"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="979812"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:45:25 -0800
X-CSE-ConnectionGUID: heLxquNgSTOgs00jTbhhmg==
X-CSE-MsgGUID: hzSINcOcTcy6Tffob7tHXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18738076"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 11:45:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfjJx-000000000Uh-2Efk;
	Mon, 21 Dec 2026 19:45:21 +0000
Date: Mon, 21 Dec 2026 20:45:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261221204257.nPO8iBHS-lkp@intel.com>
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
In-Reply-To: <20261216135757.2179563-5-weihong.guan@gmail.com>
References: <20261216135757.2179563-5-weihong.guan@gmail.com>
TO: Weihong Guan <weihong.guan@gmail.com>
TO: Heiko Stuebner <heiko@sntech.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Marcel Holtmann <marcel@holtmann.org>
CC: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
CC: Linus Walleij <linusw@kernel.org>
CC: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
CC: Zhang Yinkui <yinkui.zhang@nanocode.cn>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
CC: linux-bluetooth@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Weihong Guan <weihong.guan@gmail.com>

Hi Weihong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b26739a0015c6bf48c488be6965c86b4ae0e95b9]

url:    https://github.com/intel-lab-lkp/linux/commits/Weihong-Guan/dt-bindings-vendor-prefixes-Add-YourLand/20261216-135754
base:   b26739a0015c6bf48c488be6965c86b4ae0e95b9
patch link:    https://lore.kernel.org/r/20261216135757.2179563-5-weihong.guan%40gmail.com
patch subject: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261221/20261221204257.nPO8iBHS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221204257.nPO8iBHS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221204257.nPO8iBHS-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
