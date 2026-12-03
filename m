Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319194;
	b=O5GRTygnENOuXksAShSumqjGhcCMMo4YjAfbLnyBKWSK+BLt/7n2rGxJhAFPOuo2jlbp
	 m3b06efK1FYrguCPmsDZiIGPq/hVLcUNhrcj9m3WWtGmE6/gw/IKTpiuEheE7NTUu4dj+
	 H10TvKpDErtVIkHZssZf+PMEi0HXgEOVNllbHLGqHFT90b4syFHBvyMSviPCarNMuKFE9
	 Aglr/rn+Cmovo9Fgq0+LwJ8V1eU8xLpjmoyg15g9MKX7z8GoQFvlHV9uZ5JN9kt5nC4Ah
	 pp2lUmkgf8Gh75OAHVfWsgdHUqchT+5Tw7YbuFby6NJLvaCjFqyLhLjxUirfPpPPxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=WkP08XetzKqspeNmlzXBjj+I+dtoRx+xfkzrR735+R8=;
	b=ryNHKx+34pplCym8xbv2t75aT4SeUAO+16uDF4hZXGpnwSItmK4j1/VQugEGFo6w2U9Q
	 FT7zLmwrvfFpHmbZpn4JW0uTwGK1e/m1pzYBty+odbTNpKO6tLvNVjqHEB0rrAMdbOJhL
	 xemcYf6PQ0J0AU76FoJb4oQetgOjkmPwO6HCJTmfUbYdl1RDDdUJ0Tqs/uCyAXzAIaWLH
	 Et2X00WCCNS1yUTt7actjU9VPxJVej4k0NMpAylfh48UM5Ft8HZsJipFX5FjxdW0Z9PaM
	 R2hlF4z8PIWbbkbdQxlbhQoMPidJEUV19reA6zuSMjcSFbCnlPT0ZWWckv2rZ2kHWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KwKIDCx0;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A9D606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A9D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KwKIDCx0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319193; x=1827855193;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=WkP08XetzKqspeNmlzXBjj+I+dtoRx+xfkzrR735+R8=;
  b=KwKIDCx016pZEoUYqJxkaBrDcwVrWxLYR1SKBkKi6+/329QF4whPrzZ7
   fB77K5xGa+O08yR/ybAcqKDH1wuLdtIpnIV8KTTatUkzIjXIo/VEr6HIt
   KdkFKdhdfngG/6i4iVh1ealwWpc8K1yvJNIWtYvmedgjNzJS1AJNyHU7e
   7VPhQRWIv9OOO7QhaJWk79Q4hHdaGp3TCnL5I0FSNcIkTWvA0itL+YR8E
   hDTPPcblXCF5LEXy+lyohk7b+7O/VWlSY7LoT9qlK82qIEoWSmQ82hivm
   ohfBLY+b0WC6xd28KgiGaiKRE3t3kxOpTD4/Rd9CPzVlAOoWZ59iW8/yA
   w==;
X-CSE-ConnectionGUID: /7i/7tNgRs6mAaxNwv9cZg==
X-CSE-MsgGUID: MwgxjwsoRN6VJXMn102Cmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5187600"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5187600"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:33:13 -0800
X-CSE-ConnectionGUID: B+NYreCTTu2UpWoKvJF5GA==
X-CSE-MsgGUID: lrh50lE3SNqxnO6V1sxngw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15830290"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 09:33:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAg9-000000003qY-31AQ;
	Thu, 03 Dec 2026 17:33:09 +0000
Date: Thu, 3 Dec 2026 18:33:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/4] pinctrl: sunxi: add support for the Allwinner
 V861 PIO
Message-ID: <20261203183058.lmminSyA-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261126-v861-pinctrl-v2-3-b1875a6a9bb8@iscas.ac.cn>
References: <20261126-v861-pinctrl-v2-3-b1875a6a9bb8@iscas.ac.cn>
TO: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
TO: Linus Walleij <linusw@kernel.org>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: "Chen-Yu Tsai" <wens@kernel.org>
TO: Jernej Skrabec <jernej.skrabec@gmail.com>
TO: Samuel Holland <samuel@sholland.org>
TO: Andre Przywara <andre.przywara@arm.com>
CC: linux-gpio@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-sunxi@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: Han Gao <rabenda.cn@gmail.com>

Hi Han,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Han-Gao-via-B4-Relay/dt-bindings-pinctrl-add-the-Allwinner-V861-pin-controllers/20261126-214109
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261126-v861-pinctrl-v2-3-b1875a6a9bb8%40iscas.ac.cn
patch subject: [PATCH v2 3/4] pinctrl: sunxi: add support for the Allwinner V861 PIO
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203183058.lmminSyA-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203183058.lmminSyA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203183058.lmminSyA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/sunxi/pinctrl-sun252i-v861.c:37:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/sunxi/pinctrl-sun252i-v861.c:38:9: sparse:   also defined here

vim +37 drivers/pinctrl/sunxi/pinctrl-sun252i-v861.c

4634bf9db31b04 Han Gao 2026-11-26  35  
4634bf9db31b04 Han Gao 2026-11-26  36  static const struct of_device_id v861_pinctrl_match[] = {
4634bf9db31b04 Han Gao 2026-11-26 @37  	{ .compatible = "allwinner,sun252i-v861-pinctrl" },
4634bf9db31b04 Han Gao 2026-11-26  38  	{ }
4634bf9db31b04 Han Gao 2026-11-26  39  };
4634bf9db31b04 Han Gao 2026-11-26  40  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
