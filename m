Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888453;
	b=UTe+Q+znDdLQA3F4qXpUAAaIUbO3oXWL3R6Imk9/VoAH83ZMHOuqPY9VuXfPpOq3kZ5N
	 8qk+nr0QDxs1R/hKtWdDprXzzcF9PKawEwW3Y3+GmeSOBD+BswSBb4VnJJQWeyy7wyGU8
	 Dy2LGQMdfEu0IU6+M/b9IeHEu6ZwdLV1AR2FPfc4wcAvqPnzhV+0c2L5sYf8+URtLRlnM
	 t+2Vskm/rJ9RqOZXhDaH5RDJitFfF+G2XfppvMb9WhAsn4lT0WPAWwcpA07GVKrEkDSck
	 W6PRuwOOk+/suqAeCwHIOCRO8sS2L4tg4y0bZeMao3E5Zt4PfogN6Yrd5yzMidBEWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888453;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7eXZjJstYTynt6NRTE+kITxMGwUAvUYQQ+aFEuyRdqE=;
	b=Vhj1VCfqp9AGPtJnh5AamAeBT13ngM+L/oejOZmrqpYGYgdghdnEl2XBeSYdyFUZrLdq
	 /bYyJ5NGFlFpYit/h1yoKqVWm8/cVI0Eu1vLi87GQ0tgjuQA4kzmKo5WV+jAeTAdpxDyX
	 2hRX6FY8zyVVYjRAAeAlKgC4nvu6QfInM2HTwz0CfnsTzmF65jynF1fKsu4PX125Llzyc
	 kWOvp6r5HUyJ8O6WFju3BOHvZUXP9DoCzjJOkDYozs1SCL9eGW8yg9UJUNnFXJ74GEBX5
	 lhbMYGEQpO7US4B5k7HlILZvKoONig0iz3XBAQjNIW/nAq+dZrO0qUPbL5Q7QOLKxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cDyBQo26;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EDF606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 21:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cDyBQo26
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797888452; x=1829424452;
  h=date:from:to:cc:subject:message-id;
  bh=7eXZjJstYTynt6NRTE+kITxMGwUAvUYQQ+aFEuyRdqE=;
  b=cDyBQo26996OsGMctW0MshF+iybM0VCRRVq6KefeKPiUY9XxwigTKFWd
   //E9j0tGUyL0rMcF3eeZ7LN9wJITgiVC2GukPfbO+uli2DQIES8sS8PEn
   c1yxmVhSXCJQDC0FwAHBDZBpBbgFeA5HiGnnB0MRLuh78FxuAfvd2BCYf
   y1QU0PzqBE40KfoIUbd0gJgMiLrjOyOpIWrfBStTlNIsJ4lxVcFngRbH4
   AjbXHsEQOdNXyo3os4FPxP3APJ9lPhpKNbosdeEOjiQKe24KdvmpS2oZp
   2fWkppueiDF9i9DfiG10oyEWeLUrfzSu3ZCKg+6gW0QjeS7pNvMmq5Sj7
   w==;
X-CSE-ConnectionGUID: 2BLeFhaTQRa8u+vRlO9UmQ==
X-CSE-MsgGUID: 3nZgpZwyRz+l2JfYy1GzSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6922613"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6922613"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:27:32 -0800
X-CSE-ConnectionGUID: KtRwf8xjRHWknmvFhyhWRw==
X-CSE-MsgGUID: PYEOpFH0Q3aQMB9Db4pqEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18759646"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 13:27:31 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfkun-000000000Vr-0i1o;
	Mon, 21 Dec 2026 21:27:29 +0000
Date: Mon, 21 Dec 2026 22:27:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [geert-renesas-devel:renesas-dts-for-v7.6 35/35]
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000
 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp',
 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo',
 'wu'] is too short
Message-ID: <20261221222129.cV4V7ayV-lkp@intel.com>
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
CC: linux-renesas-soc@vger.kernel.org
TO: Diogo Ivo <diogo.ivo.sx@renesas.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>
CC: Wolfram Sang <wsa-dev@sang-engineering.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git renesas-dts-for-v7.6
head:   aaa42fd0ac57d49dc468bebc41b5db30fad3b20c
commit: aaa42fd0ac57d49dc468bebc41b5db30fad3b20c [35/35] arm64: dts: renesas: r9a08g046: Add I3C support
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261221/20261221222129.cV4V7ayV-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221222129.cV4V7ayV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221222129.cV4V7ayV-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
   	['renesas,r9a08g046-i3c', 'renesas,r9a08g045-i3c'] is too long
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a08g045-i3c', 'renesas,r9a09g047-i3c']
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a09g056-i3c', 'renesas,r9a09g057-i3c']
   	'renesas,r9a09g047-i3c' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
   	['renesas,r9a08g046-i3c', 'renesas,r9a08g045-i3c'] is too long
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a08g045-i3c', 'renesas,r9a09g047-i3c']
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a09g056-i3c', 'renesas,r9a09g057-i3c']
   	'renesas,r9a09g047-i3c' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupt-names: ['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): interrupts: [[0, 354, 4], [0, 355, 4], [0, 358, 4], [0, 359, 1], [0, 360, 1], [0, 361, 1], [0, 362, 1], [0, 363, 1], [0, 364, 1], [0, 369, 4], [0, 370, 4], [0, 372, 4], [0, 373, 4], [0, 374, 4], [0, 375, 4], [0, 376, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-ite6263.dtb: i3c@100e0000 (renesas,r9a08g046-i3c): compatible: 'oneOf' conditional failed, one must be fixed:
   	['renesas,r9a08g046-i3c', 'renesas,r9a08g045-i3c'] is too long
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a08g045-i3c', 'renesas,r9a09g047-i3c']
   	'renesas,r9a08g046-i3c' is not one of ['renesas,r9a09g056-i3c', 'renesas,r9a09g057-i3c']
   	'renesas,r9a09g047-i3c' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
