Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351140;
	b=2eQDvDBfKyPKfavQnL/+/inRvBISiQrT/oJzpv8xvwKGwTROLTObgZdUtPnXrV3RH4yA
	 dhIHK568wdSvfmBqdGyILWCUiW/c3Y6HuUIN/muZ929XqbJDK7yYTtGcYsIeDyOQ1jQbe
	 0sCxvo5E2NLg/ZvSWMRFk7i1flVEDAlTNaLWZCXDUvMnhhwY8jyR6Zip3uexM1gf8qXBg
	 29G+IFWOzowlbciSm3sX9Hm3Z56kyG4rFf9mYDAalm0xtqyv9LEJcoX3aCWTU3+jaGI2I
	 f55WqF02TC0pYJrDXhAEWPqNMkOoafpwpa04I4XWQQVHz1qKzQyhtrYf9ExTUiugukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nF2mzDGHYQBMMuvQGlnB7WDJVxtk1fiUZ8S/INcf11Q=;
	b=U44n55isVSUz/zMiej6TXRbvLnXv04UWTGBgaeA0Mo2yXIZGduDc4WGeakMZXfBKZKTM
	 N01CTSsiFqAYvGf4Z98FoGhVclSEA2mhV1GCOrXyAmYJNeNK+0JsdJBw6X+lAtI/m1Y5A
	 8k36KbFqCfrG6zsV7nWVnkSl9zAybynaVtZH5MTP55mh48YLVVjOV1LJaVvtKFsVt8Ove
	 DTB+FLrjgrqixcrUw4jxMiQs13krL4KJuc/wtj4BKAqdu5clnZcMOp3dsdNfOKqeXufz7
	 3klPJO/rva7tWoujzWEj/6N0UViaf/O8ql/oa3T0CXkJClDHqGR4tVYB06BVHLGs6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhbbxeLp;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D5606A689
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510D5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhbbxeLp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796351140; x=1827887140;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=nF2mzDGHYQBMMuvQGlnB7WDJVxtk1fiUZ8S/INcf11Q=;
  b=RhbbxeLpHjX3iY7GZharx515FmPTAvr5pTFyNCC1TP/9Jm2dQitJlMZS
   o2DD6MwEC5vLkELmyButM54rOPJupJCkIPm/rogWbIQZ73IoaEp0Cnyqv
   AAOlMEtghVuYLkLSQTtHiLBSQ6wcQ1egBKOG/qMhRDvcACaQxmkCVIWG8
   F6y64b9MSVJ69ESLyhGO08Kfh/HA6LtHokZnGZRtQD98r45Ygmozri+Xq
   OYw/oMhbMY+zpTDS00pFiKXRHrwEZImM2N6F52SIRYM4l9VCpcpjXgzqe
   JHSVy9dByDhgU3VAuyuVxm1N3R7rvOwmAMO+cRfCEchths10dlR/dbtU/
   g==;
X-CSE-ConnectionGUID: LmqX2AV6SI6KqOub3Jnhzg==
X-CSE-MsgGUID: VXAfoWJdTB28nls3wrpUaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5324106"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5324106"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:25:37 -0800
X-CSE-ConnectionGUID: LXJ5vtphTvqOobj7Vx0URw==
X-CSE-MsgGUID: IxoP1yz2Q1O+ZCoL6P1N6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13780578"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 18:25:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIzO-0000000048Q-31yk;
	Fri, 04 Dec 2026 02:25:34 +0000
Date: Fri, 4 Dec 2026 03:25:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
Message-ID: <20261204032013.92FLM49T-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261124-b4-cs7542-trng-v2-2-0192937b44be@gmail.com>
References: <20261124-b4-cs7542-trng-v2-2-0192937b44be@gmail.com>
TO: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
TO: Olivia Mackall <olivia@selenic.com>
TO: Herbert Xu <herbert@gondor.apana.org.au>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: "Uwe Kleine-König" <u.kleine-koenig@baylibre.com>
CC: linux-crypto@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org

Hi Fil,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Fil-Dunsky-via-B4-Relay/dt-bindings-rng-Add-Cortina-Systems-CS7542-TRNG/20261124-112019
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261124-b4-cs7542-trng-v2-2-0192937b44be%40gmail.com
patch subject: [PATCH v2 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204032013.92FLM49T-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204032013.92FLM49T-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204032013.92FLM49T-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/char/hw_random/cs75xx-trng.c:172:9: sparse: sparse: Initializer entry defined twice
   drivers/char/hw_random/cs75xx-trng.c:173:9: sparse:   also defined here

vim +172 drivers/char/hw_random/cs75xx-trng.c

afad09adc9498c Fil Dunsky 2026-11-24  170  
afad09adc9498c Fil Dunsky 2026-11-24  171  static const struct of_device_id cs75xx_trng_of_match[] = {
afad09adc9498c Fil Dunsky 2026-11-24 @172  	{ .compatible = "cortina,cs7542-trng" },
afad09adc9498c Fil Dunsky 2026-11-24  173  	{ }
afad09adc9498c Fil Dunsky 2026-11-24  174  };
afad09adc9498c Fil Dunsky 2026-11-24  175  MODULE_DEVICE_TABLE(of, cs75xx_trng_of_match);
afad09adc9498c Fil Dunsky 2026-11-24  176  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
