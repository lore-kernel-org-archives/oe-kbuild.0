Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556476;
	b=eyaiV3BcymrO9BgRfLOlHGWw4XDf2Ewjy1vss0E7AsxuGcMf7D7/Qq5zBmac2RspZEUM
	 t2QC1ftAYBBIQAZ2FTl3zwZ+HVENgFt1pYUS2oTvkzNaUa9q/bennm0aojGzXNExSFO72
	 GJ11JHzwJXeb3/dZtZ9Y4/XdCMSQk7UD4qSItGvhj6s5vTN1K+GB/57vAxy6aSLiiI4yD
	 /9YLqLVQQzsR+61RY89kHMX8Z0AwEIqk/230YQTkkBLRRkSmJNc+IyN9BHTV4vrt93Zay
	 iOaMBOYN3r6vh9MbI2Nu2E/2PWfsm3mtY0oE13wAX51Kz7CFcqouUGOTM2VXJdOJE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wWczhzyFohl8nOQx5eCnuQxLK2loRJm7PkuKzpQ8Rww=;
	b=SNfSBBcTfF5iyiv8tyP8AQYA1Wz+/I36Cc810dOkmQMIyIxPR7Xa95MZwGSM2IzeGbby
	 8PFzSySNZS4kkdZ4tqosuKK0UuTJGxUU3EHbDyLPd2oPTUJ899fkoZ7SGjprydzentqcf
	 NUChsFUhnrm5XKc9IkUFE/xRu47LyeVG9JfO83sfym562X2IOr1abEl59GIA8hQbU4jYU
	 9IJvnDPd+xVkKGAWtBP/9iKlmW0boydMaK0lhG0ujey3jLbvGHzazfA4fqlfvhYbnPql5
	 BNgaxcjDwEq5O/bib9JI68G2yMze4EGNVQfW3iI6fnQLj9fSQS3ByAWu40We5GJAx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WzAqSuMt;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB82C606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB82C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WzAqSuMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=wWczhzyFohl8nOQx5eCnuQxLK2loRJm7PkuKzpQ8Rww=;
  b=WzAqSuMtIwWixTQLJlUr6TUxYvhxlpu/gahPO4iDiQZv/bBHJ8wacnBK
   VeZki/OfFlAAkXdahQ98shWrZLwbTGHh24lcSYgQfSrHto7Se1dNPPmvh
   zMI7muhKBs1jxLc1Bm59351tClw2aQZwJj1sDgcJ8Gprau9JMiyHbaD5w
   HNcR1qFh5W4f2W0Jvte9QjxQcdAbRn4jMUoxWKe75oFDeuD8VAlVELTgT
   CqEwDe+ZqpMmasRLxwz1hDu+t1JhomxVfC647qPYTk4fIgvn6iimNkJ7v
   PccgZtHx0HCv2hoDewUuqSX5ZyCcInofMhbOveL0d1IFJXbpm0ZOJY4Ra
   Q==;
X-CSE-ConnectionGUID: N181BWNzQGOipkHYNQeXoA==
X-CSE-MsgGUID: 31M9XydNRwOzizNfx6NMTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498627"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498627"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: eIfKYtQUR0yjnn/d4T8t/A==
X-CSE-MsgGUID: N6CM8nyZRrKVQ53oGPCawg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803989"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tI-2bhY;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 18/24]
 arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed
 to match any schema with compatible: ['st,stw4811-usb']
Message-ID: <20261204082244.GVCV0kKs-lkp@intel.com>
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
CC: linux-arm-kernel@lists.infradead.org
TO: Linus Walleij <linusw@kernel.org>

Hi Linus,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git b4/ux500-dts-after-powerdomains
head:   5a05110fbed1b17b1a48949b8b1c3b0cbb354e06
commit: 6284fce8cb5d927d9635f9bac896809a35d985d9 [18/24] ARM: dts: ux500: Use valid I2C bus node names
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204082244.GVCV0kKs-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204082244.GVCV0kKs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204082244.GVCV0kKs-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: usbmclk@48M (st,nomadik-src-clock): clock-id: b'\x00\x00\x00>' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /src@101e0000/rngcclk@48M: failed to match any schema with compatible: ['st,nomadik-src-clock']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: rngcclk@48M (st,nomadik-src-clock): clock-id: b'\x00\x00\x00?' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /flash@40000000: failed to match any schema with compatible: ['stericsson,fsmc-nand']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-0/stw4811@2d: failed to match any schema with compatible: ['st,stw4811']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-0/stw4811@2d/vmmc: failed to match any schema with compatible: ['st,stw481x-vmmc']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-1/camera@2d: failed to match any schema with compatible: ['st,camera']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-1/stw5095@1a: failed to match any schema with compatible: ['st,stw5095']
>> arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed to match any schema with compatible: ['st,stw4811-usb']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
