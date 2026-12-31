Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739058;
	b=K5p/ob2KWgj5b+GNU0siPP3nQkXwU59xXGPOR/zejUx4SgBJH72dvUW68Wqz0asUubxS
	 IwzqKgWBXK3nDa6E9iYoroYA82XX86QNjDOS0sZxJyuMENpobjct2FDKkgVM3bRTNo7Zh
	 2wpHsk7D0coKHT1Yg5zquL/6Y+LrmYLu6RIJc3ZiZhptistQw6ohGvTh0xxUBfzJhOuJX
	 sIxxk2Dy1cFWVSFIKF36zHZHhw8UbvdGhPQOUUusAgdUm0ajAuezSCfwwLfD9BuQdEe3u
	 1tV8NBpszMy6KZfIdsdXL37qIfrBhiUb9u7JamPx2TzUJAtjqcPMC/atuuhlQOerccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739058;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=YI6wv43rl2+yxTJRY5dS0n64oJOpSdMgVY0hOuN/9Ew=;
	b=uLZMbUKjO3CmNwrRP6TeknIuAqlLqfChNxRyRH7wjRbZl8Bh8RDYAnYG9KUjQELMIsUO
	 elgE6istfZZWQaAAHNVu8Uwytf+UVlwSSQfb5maufyPv8W+GgdW5zuuA6eayHsMWlF7cY
	 mYTFuq9ZLv7OWcqHhBhV3WfcET+V3fdUvoueJTwIehy7g51W1/G9ci5qOPxW2NE68HuDb
	 GLSUBF2LsBXJb9za0/OhqSlaRfEpF1aom5hgJqkJ85rFa0EnHiTQfFmvfd/CtYjpS5apy
	 DsS6EsPrt9MzjDM/jRlKSj20rGzX3zxWFL00bcS/be+NejSJ4h0Od2dc5HmqoVMmDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D9boPWVI;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E9C606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 17:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D9boPWVI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798739059; x=1830275059;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YI6wv43rl2+yxTJRY5dS0n64oJOpSdMgVY0hOuN/9Ew=;
  b=D9boPWVItJptQzG8dnIUNqi8Yn6hACQYlY/nLxc0/edojbyhhmeCxaU7
   W/KxvNeO1ZXGDXxa1HI6voTRSlIMXKpplyQSdz6D8Swvfl9IsAUeCfeKp
   B//0wROiTRlyz+Jxh5ckqXRdlp7/dR7qCxHiaxn+Bc8puywifGVAagP3A
   RK3JK7X+K7jluHHhP5BB6bglOd/TVbhWf1ky6ax6UexUY+TOoofHsgd3X
   8oxU8dKdBd8YgyeDZ6PiBskeQzxP3YpJrUCiKIhqhp+HIozM9Vv05+rRR
   XC9av470sPCRPrubtY0RGvMYXTw+c3258bRsAyHJGKBhzH0u+Cb4Hnnkn
   w==;
X-CSE-ConnectionGUID: VBWjPZJUQeiCfDRcokm+sA==
X-CSE-MsgGUID: VrazmeFiRTK7QYFoWkrr0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7656550"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7656550"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:44:18 -0800
X-CSE-ConnectionGUID: Emp8mPjCSXmo86HvawmNnQ==
X-CSE-MsgGUID: BfiB13lrSeuZti/l3CrF9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21104797"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 31 Dec 2026 09:44:16 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjKCE-000000000Wt-0f24;
	Thu, 31 Dec 2026 17:44:14 +0000
Date: Thu, 31 Dec 2026 18:43:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Message-ID: <20261231183800.SaybmBfN-lkp@intel.com>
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
In-Reply-To: <20261229135107.209293-6-ag@ffroot.co.za>
References: <20261229135107.209293-6-ag@ffroot.co.za>
TO: Andrew Gaylard <ag@ffroot.co.za>
TO: Qin Jian <qinjian@cqplus1.com>
TO: soc@kernel.org
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: Russell King <linux@armlinux.org.uk>
CC: linux-arm-kernel@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: Andrew Gaylard <ag@ffroot.co.za>

Hi Andrew,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Andrew-Gaylard/dt-bindings-vendor-prefixes-Add-Tibbo/20261229-155102
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261229135107.209293-6-ag%40ffroot.co.za
patch subject: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231183800.SaybmBfN-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231183800.SaybmBfN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231183800.SaybmBfN-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dtb: otp@af00 (sunplus,sp7021-ocotp): Unevaluated properties are not allowed ('resets' was unexpected)
   	from schema $id: http://devicetree.org/schemas/nvmem/sunplus,sp7021-ocotp.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
