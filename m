Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893293;
	b=jMgkWJxzRDh9+HgPy5cHrin0V2WrcV9pBFwRGd7BObN/7W59dhgcmHIUGsv5qQBFbZLe
	 vX3y1wcVESG5DOl4EDYk+LKAhYDn+Vn5OjFxxieUQ03SibHYvxj0MfEF7yD2UehQHhRBg
	 MB7+WcrHAhRUF7RRmiSVcpebtm0pW70a0Ofn7JTMjpvuM5pA7levzWVdgOf512VKu6SrR
	 /XfN8rxDtsBXWcx9B52ulsxz/4VsVWba7MrVSB+3ToOLYBq5wjrQA+QVtsGdCzvZJHKi7
	 Gm1O2smHLjVI3Y7Jg6qV7fPCxsy2yjCXx6U5KZAo4Mb4kkFjub7+Qkzl72ZQSr6Wplw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WsIlT+xSQm6sB+AyFtuoiX5+l9/Sd0toGkRnf3x2liY=;
	b=x0KIX/3c/wL7yLrtS2idFgVvAfAsmnEPJGgDlMW4O4KwjRwUlmuW/RrhOSOuY71c2B0Y
	 bBPBu3f+cYWosxQ1J81OopoOkm92GFztianfXtK5/4x85EbY3Ei27qxLnxSj7L2CnZaOk
	 XDXJjDnzCyWw31TXsZUVvr4YB/iC7rEQYNRpeRdRVoZ0nOwSqIfA7WwZBTxoXHCEp39s7
	 ao02VYR/bNmggF0U1/RC8mhaCLT2Uq2paPhoKITvU4qp+GPvVrh01JHZE+aa55RIatRkA
	 n1fEABIhi5/ixMM0T9RctELIE9RQc7iS51ULTCsVnu5iHIT4n+pB4J0k8Ny7nv+ji5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RwVRFL8L;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E45F606A31C
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 19:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E45F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RwVRFL8L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795893293; x=1827429293;
  h=date:from:to:cc:subject:message-id;
  bh=D97dWusvc/ZRTyQynnUO6/NjJKs4lCesZI8qUUdswRM=;
  b=RwVRFL8L5fnM50f0ogDJX4TwbHz5GHmgbF0uh6Bav01QbZ2Mnd/jJPJk
   BZ5KHRDLtKbwKc5smIRmqG0Tn+1/R5rQ2NHWJSxpY3D9ScBChICNO8b4X
   2cHxGLnZLwGyaMApezAs3eXFhBCiEj3bFMrpX5+8N5RlpYn0r7MCsG8Xu
   25yjkcwQ88cMbGUniutiwAjEs7C/JgJ+dUZBaXgsq8FYxHgwQWfcwP9Lh
   pcFBdS+J+vc3/inUZbBiOhWWm+paI/SEGbA/0IFzp4RD8eT11KwShS8lr
   a/uLXdox8xta9zYjGxU6Bai+ACCiC3X6OYaMQK8Y5NqJRw+i7aWUuSV+C
   g==;
X-CSE-ConnectionGUID: f/k5T9kHRcWDDdCNNJXv6Q==
X-CSE-MsgGUID: lm5yqKUWQTWsoPZR3Rmd/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4657516"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4657516"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 11:14:52 -0800
X-CSE-ConnectionGUID: Fw7epEASTeqGtWlKmS9EcA==
X-CSE-MsgGUID: WDYv5GMITRmeUztui2+PEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12599581"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 28 Nov 2026 11:14:50 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXNsm-000000000li-05lO;
	Sat, 28 Nov 2026 19:14:48 +0000
Date: Sat, 28 Nov 2026 20:14:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 18/24]
 arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed
 to match any schema with compatible: ['st,stw4811-usb']
Message-ID: <20261128200911.Al6CKl6T-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261128/20261128200911.Al6CKl6T-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128200911.Al6CKl6T-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261128200911.Al6CKl6T-lkp@intel.com/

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
