Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304766;
	b=wqSNF5Vn5lFkYBzr8NF1TS+0d/Nh4tVjPgbQ5ld19PFV8CjvJh2ozNyhsyYe8Om+ErFh
	 +26wc+famcERhuqtkGbih0YP4jJs1ZOdOdf28Zw34GAA9lo/OeZlgd+UOrxWJcGB4u5Hh
	 Nu3fDIMclp5tyNs2lU0W2MjIMIyyoKL+J3DkGMhdfec/5hFHFr4RQSJFdhv4BIsxTtkkd
	 PI9HBuWLWM4Y5tZ9m3XmJidQX5BuFoXugzUUv9mSYgb0uzvMZgXKWsakl0uZ+3qOZVxU/
	 45FZtdpJ3I/RaWRvcDI1RdWHMT4STPSvzhjta7az9AkglGrhZjhkA0eRpXXEO0qaafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qacatO5fghcMH6z53PuuhHpiBNFz2qqhqCrjZnyjYPY=;
	b=lT6GUtiVcSd6aIJQ7etBdEz0ulgzi1mC8VWqTK8x9iz1Ef4hBg569oMvFOiHPoXYL5zh
	 QOPd87nTVMGwHS1089ynlo5cgf7meYpuv7q8ij/nwYP86tCATEQhUc8ZzyBCRprJte3LI
	 1z6oWXplSWSWCiSMQ31AbhlTatQ61w7nm42KYAKublOHJPJG5Dkphkmoja5WmGflb4CAh
	 cnxSOgugPbyZiNRjhdg8O2tigtMuB0StMpBdnC++NG/+kc+aXaEvZnHLKhhEt19tNsbgX
	 Ru56MARg3MaLOnmuILagHcQ987tgHUsCye2UbI64hfFX7A30b4cDcbYbjvYX/IOkhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5ydBe7N;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CF0606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 03:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5ydBe7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304767; x=1828840767;
  h=date:from:to:cc:subject:message-id;
  bh=qacatO5fghcMH6z53PuuhHpiBNFz2qqhqCrjZnyjYPY=;
  b=b5ydBe7NCV348h+ABhz6q8qm39vsvI+9JcR5wAA8e+S+r0AN4JgFOxf1
   28q4EIOiVPmj1Cz0mw9N3tdMu+rg8oxWwO+az0LNeECpLymXzSkwHcq5T
   Rd2XkYhh+3SZyLA2c3y9jwiLfkd+jRS8EK7EcZ2xAq1hdeCuBLFaoWdTY
   CnKUfBtvp23LJ4kbKh7JvH7QeZ4pDJEFYsTDeDTD6K6nkK6nMITWZchKx
   ba8qf8ey73Jw9zegrM5jyyVaxrSlVPnIU2DjuBWZrZEjk5JfJePH0S4Qk
   UWwrvuqTjjbKrsVLEYM8F8nL7WkTx59CiUrx2eju38hYTRv0AHG+qnFhX
   A==;
X-CSE-ConnectionGUID: 9sxfeQZlSpmmNN19A3rCEQ==
X-CSE-MsgGUID: l9ap76HdT42YvnGBnmkc0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6239242"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6239242"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:19:26 -0800
X-CSE-ConnectionGUID: zz9RdID9Treyuw8bcQNmmw==
X-CSE-MsgGUID: cCsKMAAvRZS3F09rLWmoUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16635839"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 14 Dec 2026 19:19:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdJ4U-0000000033R-263l;
	Tue, 15 Dec 2026 03:19:22 +0000
Date: Tue, 15 Dec 2026 04:19:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linuxppc:next-test 96/98]
 arch/powerpc/boot/dts/turris1x.dtb: ethernet@25000 (gianfar): fsl,pmc-handle:
 b'\x00\x00\x00\x0c' is not of type 'object', 'integer', 'array', 'boolean',
 'null'
Message-ID: <20261215041702.VebmpezL-lkp@intel.com>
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
TO: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: Madhavan Srinivasan <maddy@linux.ibm.com>
CC: Andrew Lunn <andrew@lunn.ch>

tree:   https://github.com/linuxppc/linux next-test
head:   4aafa512fabaa72fcdd4ad30a3b301778ace1591
commit: 4db0ccf57cab7e34694d26a346c5793a7586a1b1 [96/98] powerpc: dts: turris1x.dts: Describe switch PHYs on the MDIO bus
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: powerpc-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215041702.VebmpezL-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215041702.VebmpezL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215041702.VebmpezL-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	from schema $id: http://devicetree.org/schemas/usb/fsl,usb2.yaml
   arch/powerpc/boot/dts/turris1x.dtb: /soc@ffe00000/usb@22000: failed to match any schema with compatible: ['fsl-usb2-dr-v1.6', 'fsl-usb2-dr']
   arch/powerpc/boot/dts/turris1x.dtb: ethernet@24000 (gianfar): fsl,pmc-handle: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/powerpc/boot/dts/turris1x.dtb: ethernet@24000 (gianfar): Unevaluated properties are not allowed ('fsl,pmc-handle' was unexpected)
   	from schema $id: http://devicetree.org/schemas/net/fsl,gianfar.yaml
   arch/powerpc/boot/dts/turris1x.dtb: switch@10 (qca,qca8337): Unevaluated properties are not allowed ('interrupts' was unexpected)
   	from schema $id: http://devicetree.org/schemas/net/dsa/qca8k.yaml
   arch/powerpc/boot/dts/turris1x.dtb: ptp_clock@24e00 (fsl,etsec-ptp): interrupts: [[68, 2, 0, 0], [69, 2, 0, 0], [70, 2, 0, 0]] is too long
   	from schema $id: http://devicetree.org/schemas/ptp/fsl,ptp.yaml
>> arch/powerpc/boot/dts/turris1x.dtb: ethernet@25000 (gianfar): fsl,pmc-handle: b'\x00\x00\x00\x0c' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/powerpc/boot/dts/turris1x.dtb: ethernet@25000 (gianfar): Unevaluated properties are not allowed ('fsl,pmc-handle' was unexpected)
   	from schema $id: http://devicetree.org/schemas/net/fsl,gianfar.yaml
>> arch/powerpc/boot/dts/turris1x.dtb: ethernet@26000 (gianfar): fsl,pmc-handle: b'\x00\x00\x00\x0e' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/powerpc/boot/dts/turris1x.dtb: ethernet@26000 (gianfar): Unevaluated properties are not allowed ('fsl,pmc-handle' was unexpected)
   	from schema $id: http://devicetree.org/schemas/net/fsl,gianfar.yaml
   arch/powerpc/boot/dts/turris1x.dtb: sdhc@2e000 (fsl,p2020-esdhc): $nodename:0: 'sdhc@2e000' does not match '^mmc(@.*)?$'
   	from schema $id: http://devicetree.org/schemas/mmc/fsl,esdhc.yaml
   arch/powerpc/boot/dts/turris1x.dtb: /soc@ffe00000/ecm-law@0: failed to match any schema with compatible: ['fsl,ecm-law']
   arch/powerpc/boot/dts/turris1x.dtb: ecm-law@0 (fsl,ecm-law): fsl,num-laws: b'\x00\x00\x00\x0c' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/powerpc/boot/dts/turris1x.dtb: /soc@ffe00000/ecm@1000: failed to match any schema with compatible: ['fsl,p2020-ecm', 'fsl,ecm']
   arch/powerpc/boot/dts/turris1x.dtb: /soc@ffe00000/ecm@1000: failed to match any schema with compatible: ['fsl,p2020-ecm', 'fsl,ecm']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
