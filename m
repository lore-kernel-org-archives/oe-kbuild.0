Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432361;
	b=qX3bIvexQUMoNigdIxh/wTY+6mZKze/x2wqiduEsrCRWbBteuJKSmfp5XJ2cmanRhSNn
	 41HiA/dtOYFNfQAQ8Kom6ixIBzIa/2iv49VkrgXz+qOy4EtkpjZB0jMwOXdY71DhuzpmL
	 qFKKDq4bYSvgBiYiK+ths1r8a7YN87nqShXhQb0IwL27+X/4HCBSrAPHXhOIH0nhAJWD+
	 9Gpf8f1KLG3gj9n4ezWdmDLdvjtFh+EK7bg7WbwLdmtdRshL1cjUwPTYgblhgBEsW3QZZ
	 H65OMPSTF4F+eGwiP1Peiz2nhJag9DPtGmxllLVp+jXc2g3Dcm9WfRu8/olZf7nVb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432361;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4QyAyBj6wq15UhX5gImSbKmsvH7bDUVX9hZzEB9nQIM=;
	b=0x3dw/CNQjQKaEuksp5XJwahCMRbfjuHUCsrxFuwYHQM7oIG6UoLKHWM+OwdhwkoHFIb
	 HG+vPBC6NP6U3iQo29NPXfYpIqDgTFVTW6PArnAIiDMsUH17zIaLsTY4HKgu+1LLRTtMc
	 whFOH3XaQN0UrAwq5dCYfDnmDc0V23WfMZcKcJuJwoSFciLk4Jw+YsdkEYFQsCU9dQxm5
	 am2igQRHhU+86beVC4hSSaXqUDww21KllJnSOkz90sYLlaNAgPTWl14RsIj53j4jNGcJv
	 0l/K1apGWkNAkpuh8P94TcjFBfbWOdsNOB9w5yWptMDju8l79JpkdUUkcxVvKF4Z1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n6fIOFcd;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6FE606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 14:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n6fIOFcd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797432361; x=1828968361;
  h=date:from:to:cc:subject:message-id;
  bh=4QyAyBj6wq15UhX5gImSbKmsvH7bDUVX9hZzEB9nQIM=;
  b=n6fIOFcdKUjG2BwS7UB1szrhcEkiZ+zqwfW5weTHxRWKUOw1xujn+E0n
   CuXYn0mTKy6IWC3r+bIsFxKoUNlfUgnWh5GOpuGlCLInl+JNj/0LwvjV7
   +MzzgulsLHjKg36H5Ptw1w+mHoOcwlSGjRjMj2KcGdlA5nS/xcKHrXMhY
   L/FTwa2/bkM0Ml4jtFJEvHEhflUE6i5xH/GS8gr3ddgVfo1lUgbSka8HP
   GD2+3rGwG6CDhX5VDAKGXfiMwavXLOnFC51qynMACT1YmJYXhfGIPkcfK
   YP3Y1ST7Q8BLzLP9FkCcb2DP9F44L5+kAnlHIpzQTigv30cr4kxadgK8q
   Q==;
X-CSE-ConnectionGUID: aypCb2IjSySvvQqNcP2RUw==
X-CSE-MsgGUID: 8YcU7k5rQd6qQCfYJ5gXyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6415869"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6415869"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:46:00 -0800
X-CSE-ConnectionGUID: p3HqcHJ2SA+708ctf22u3Q==
X-CSE-MsgGUID: oWgQGTr2SEKdA+woCFbLyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17317676"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 06:45:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdqGT-000000003mT-0IP2;
	Wed, 16 Dec 2026 14:45:57 +0000
Date: Wed, 16 Dec 2026 15:45:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 [geert-renesas-drivers:topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip
 148/177] arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000
 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
Message-ID: <20261216154441.Zpo6C9VI-lkp@intel.com>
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
TO: Wolfram Sang <wsa-dev@sang-engineering.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip
head:   6fbec4a57e53d8e0496078f78c2d3b260ae0b81c
commit: 97e98bfba40c8a36c41c72fd6499dbe02bea7412 [148/177] arm64: dts: renesas: r8a78000: Add I3C nodes
:::::: branch date: 23 hours ago
:::::: commit date: 23 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216154441.Zpo6C9VI-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216154441.Zpo6C9VI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216154441.Zpo6C9VI-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0788000 (renesas,r8a78000-i3c): interrupts: [[2, 4, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c0789000 (renesas,r8a78000-i3c): interrupts: [[2, 5, 8]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): clock-names: ['pclk', 'tclk'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): clocks: [[74, 26], [74, 31]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): interrupt-names: ['main'] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: i3c@c078a000 (renesas,r8a78000-i3c): interrupts: [[2, 6, 8]] is too short
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
