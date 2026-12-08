Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729681;
	b=qktSg9gkmKVVKOQIxnGLpmoqzxFgdkQgEQW+3XZPBpjQopsojCotQFBJIFBVUuTu4JcH
	 QbColoe6bqX53hGgcmZVDETseKumjzUiVVlhk6hBpt80CMbYqMwYihGPENEkd5ZKSVIbc
	 +E3tVZCJn25xCuX9d6pQBSzRFuTITGk0NVcjj+Jwhlk+NMYRliwDL0M6wQq5Orrj3upX/
	 YxLciDg3TMJU0mM2arrV3t5G2XokxmDfHe9TF3w9eH+Cxh/6bNFnL1ei/tPss4aJ2kzQO
	 OQ4+SP30kz06GX1iLY3oCPUPZbkzRUMGLV5hi1rWzfXHC5xOnfytCQ3PkuvfzLmkoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729681;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=aAoUq/UC0w97JujkH5DTRvSJA8URogThn+ady77ChLE=;
	b=x7OgINZ+mVouguq6hhzsUHj2z1YC1POc5fiv/n0T9AS+rmkxbhQTxHqUWZSMbajmI8C8
	 PO3IsY8IUF4omcxlGE0cRyo7fwKFMFT8Y+I/UMhxAb2x7BF8UDJLrw8+WsbbABHMIvipW
	 Ku3dPfzPJsQDa834NVEa9hSCjmL6HCjNQS04qWm5783KFy2jLW44qLXhmSqJP27rvK6wA
	 lnQpkCDpqblW3y4hiht1ztZVdxzfDZ7O3Q10/t1Ddr8PzfrE9fJQc24kRQEubjCBM+3gU
	 mtOJbgMADIedbYsGw/9RG3CBKsTDSY6SooL7w1C9dBWVna320EecueBnrTpG8Xcy1Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HUD059kq;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9D3606A32F
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 11:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HUD059kq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796729680; x=1828265680;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=aAoUq/UC0w97JujkH5DTRvSJA8URogThn+ady77ChLE=;
  b=HUD059kq4+sum0M2Twkx3jBac5An2zQVdLx6Gbevj02EeJIAs33Y8NTu
   5cWMD4cJGf8szryTUsZ0BUT/EBt5Cqp+zQT4TlejiHaXJynTohEr2Jlb+
   t6QFyg2pxs9eM/+1fKPe4zvYc27b3hkZ5eaiZvyyKVtRb9663VKVtOXQt
   90/KTlPK3tMtimGXDxiMLV8LUPwz+X9fBCIUrBh+/ZqcsLOvtqlH3FOII
   OV8cODJJjx3CweJ/cFUNzBa6IrMnLhmm0z7s8kiVjhKZM+5Rihj+Dkkkp
   tCNUu5XRJvflImMIcusQgvMJOVvJIep1auUIDJASulbRlNbT7bsRudZy4
   w==;
X-CSE-ConnectionGUID: U96DZNKnSlG5iK30ZOLpTg==
X-CSE-MsgGUID: MCe2ZMCuRI2MXBt6G3nPgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5715212"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5715212"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:32:40 -0800
X-CSE-ConnectionGUID: xOR7KLn/RO65FRdwXPRFdw==
X-CSE-MsgGUID: Rvn7uxcgT8e6mzolkUiZfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15077619"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 03:32:38 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xatQx-0000000002L-273y;
	Tue, 08 Dec 2026 11:32:35 +0000
Date: Tue, 8 Dec 2026 19:31:41 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
Message-ID: <20261208192647.M68nH65A-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
TO: Brian Masney <bmasney@redhat.com>
TO: Ulf Hansson <ulfh@kernel.org>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Georgi Djakov <djakov@kernel.org>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
TO: Russell King <linux@armlinux.org.uk>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
TO: Danilo Krummrich <dakr@kernel.org>
TO: Johan Hovold <johan@kernel.org>
TO: Bjorn Andersson <andersson@kernel.org>
TO: Abel Vesa <abelvesa@kernel.org>
TO: Frank Li <Frank.Li@nxp.com>
TO: Sascha Hauer <s.hauer@pengutronix.de>
TO: Pengutronix Kernel Team <kernel@pengutronix.de>
TO: Fabio Estevam <festevam@gmail.com>
TO: Matthias Brugger <matthias.bgg@gmail.com>
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
TO: Sylwester Nawrocki <s.nawrocki@samsung.com>
TO: "Artur Świgoń" <a.swigon@samsung.com>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Peter Griffin <peter.griffin@linaro.org>
TO: Alim Akhtar <alim.akhtar@samsung.com>
TO: Hans de Goede <johannes.goede@oss.qualcomm.com>
TO: Maxime Ripard <mripard@kernel.org>
TO: Saravana Kannan <saravanak@kernel.org>
CC: linux-pm@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-clk@vger.kernel.org
CC: driver-core@lists.linux.dev
CC: linux-arm-msm@vger.kernel.org

Hi Brian,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4]

url:    https://github.com/intel-lab-lkp/linux/commits/Brian-Masney/clk-implement-sync_state-support/20261206-204934
base:   6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
patch link:    https://lore.kernel.org/r/20261206-clk-sync-state-v4-4-5990a685ecc6%40redhat.com
patch subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
:::::: branch date: 34 hours ago
:::::: commit date: 34 hours ago
config: x86_64-buildonly-randconfig-1002-20261207 (https://download.01.org/0day-ci/archive/20261208/20261208192647.M68nH65A-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208192647.M68nH65A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208192647.M68nH65A-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: genpd_sync_state
   >>> referenced by core.c:3279 (drivers/base/core.c:3279)
   >>>               drivers/base/core.o:(dev_shared_sync_state) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
