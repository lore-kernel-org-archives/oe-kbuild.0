Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860745;
	b=LuonlUejkBx35qKutOHA9kN7szpGMhTw+UBaSnlnDxD8HK6Qv1uPPyDCl5TZFVFNL4Sk
	 pcYbNdJo9LzBfi5SMniVuyb+wwOFhFjQB26+qPdFHRkyorQ9XVarzdEWLDUYXzq72vICl
	 hAxluMbpUpaWQoRuu61Rx+01bkgIy264AEyqI7P+aMetLQVJUedKd491wuz83EUYVCT1W
	 XBMnt466NWIPM/lSlCiEKyW3EOjPaByiOeEhD/YWu0r76XT+rgm0hgIy/gpAeRNWzisZX
	 KQcfbW+BGjkQPQO4pQvt8+Mi0HYvndrqqEnGrdXWJ+nlCA+od7Qzl5OSJ5mFkltPrWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=qE4pPSHDrjRDypJ8RknRPYhX0FzPiz6Wxw/o1Uc/mRU=;
	b=l0J9tgWj7Fvmc5OBcdqQ50N9BvRYupJjUPYbILV8d6w2C7X4OMWmnrpKghKmQPiTcTYG
	 W+5zTCm7RiowkE899VyxL+1TM866TzPGZAh9hJRJkMh9s+D9Y2jjJbPLOjhSvWb23GW5T
	 kaSN8EzJE1K3RjSopOvkpc/c5ovuEIftUoBjPMYCElhXHSs/6mI7VPtHIFpE5zdAJLE8N
	 CPDlUdVMR+yiptapDT7zDj+5kjci5dm249i7EmKzb5UDIGfevEyvPfl7VTUeLGVb05xq4
	 rgJ5F/Ft6sXaWX/GqkXPnmXGoeEwNziT27e7KavNWfpOoQDOMQJMrKpHPekqJ3g+2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="j6/pBTTI";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AA7606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 13:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6/pBTTI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797860745; x=1829396745;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=qE4pPSHDrjRDypJ8RknRPYhX0FzPiz6Wxw/o1Uc/mRU=;
  b=j6/pBTTIOCTSUFtBKHsjmC/y0ZIYEY/K+Cw2IcwjqIfuMWkxutHdtUic
   18siB2lG6yfvnhDncNkOh/Qot9m1tDZG3X7SeJtHWKR78YBMSvO6DoP93
   0d3K51IemrLTAiCclYAFeNQGmTfAVtDOdY4euTYKfu+xMlxIcxAxNt9EF
   eDK5mG/AaghEsmxE8rpABOy1M3UM3YWBdD2/bf/1BVVYEcAmBuuj7Zljz
   uq/vW2+VqiJmITEmQ9FoRw24vT1DqqO04R0wGMSw3+yz81J1Ykg4fJOzj
   tA8V5orbdEzT3+uCuaYHWaNavsQvJuNfvSCnmO3rhKLn21oRuSiKMgzsG
   g==;
X-CSE-ConnectionGUID: eYhwzPVYRy6Swu27oA8VIw==
X-CSE-MsgGUID: 1Xo9BbwJS767L9WTxyVDIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6809224"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6809224"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:45:44 -0800
X-CSE-ConnectionGUID: 4lCMji3QQ3CqBKuKcNchOg==
X-CSE-MsgGUID: 44wUNEpDQDOZ4QAvyFqLgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18829964"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 21 Dec 2026 05:45:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfdhs-000000000Pb-3Inh;
	Mon, 21 Dec 2026 13:45:40 +0000
Date: Mon, 21 Dec 2026 14:45:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
Message-ID: <20261221143620.suSoXmxN-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
TO: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
TO: Sebastian Reichel <sre@kernel.org>
CC: Hans de Goede <hansg@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Marek Szyprowski <m.szyprowski@samsung.com>
CC: Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>
CC: Purism Kernel Team <kernel@puri.sm>
CC: Rob Herring <robh@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: "André Draszik" <andre.draszik@linaro.org>
CC: linux-pm@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Erik Peterson <emcp@enser.io>

Hi Erik,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1c7085b7b1c1af7a491a7c8275f02acb853e4045]

url:    https://github.com/intel-lab-lkp/linux/commits/Erik-Peterson-via-B4-Relay/power-supply-max17042_battery-Treat-a-missing-platform-IRQ-as-no-IRQ/20261221-074825
base:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
patch link:    https://lore.kernel.org/r/20261221-b4-max17042-v1-5-90ae61a26cc5%40enser.io
patch subject: [PATCH 5/5] power: supply: max17042_battery: Read the temperature from an io-channel
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: arc-randconfig-2000-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221143620.suSoXmxN-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221143620.suSoXmxN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221143620.suSoXmxN-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: drivers/power/supply/max17042_battery.o: in function `max17042_get_temperature.isra.0':
>> max17042_battery.c:(.text+0xcda): undefined reference to `iio_read_channel_processed'
>> arc-linux-ld: max17042_battery.c:(.text+0xcda): undefined reference to `iio_read_channel_processed'
   arc-linux-ld: drivers/power/supply/max17042_battery.o: in function `max17042_probe':
>> max17042_battery.c:(.text+0x173e): undefined reference to `devm_iio_channel_get'
>> arc-linux-ld: max17042_battery.c:(.text+0x173e): undefined reference to `devm_iio_channel_get'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
