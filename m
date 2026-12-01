Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140699;
	b=YhA/mgHFmD1YuMSOx/0duaQUALH+gznc+NdgT2iAu6xXWD/tsNRQlRlsS26E3kmoC6+X
	 N6saplOsDNCkifcR4xNxG9o28zYYfD0cSg9EOyuYBmcaU9TIYCR4uzaLZBVKAo7GGd5yl
	 Y5Aaq6SgyspGwlzd4xEQqnoxOXSQNRFVCdo7wW7S+70YpQc8Q5a3Wlm9A+3+niib8mA2q
	 69qoHiTXMvuBuq/1vRTPDPMBzfvzfyoiI6UR+pJSC1gk7hEPp8b7+hZCLJn3B/uR07wS9
	 9ot+GVj2IkQkH8Xun5b9bxfFyJKLmx4ebs7PWaaL4dYGS2hdbR2EjnjsJonGeL6Z5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Rg6iVic5gVwb/BOoWnrLpTVKzvro2QPnZJZ3k+zGO18=;
	b=A5ppqKFLMfYUCcU7IhtbJnOT0lOvitEpQsJKGr69QDMov0QHSZbKPGJWun5+U5zB+b2/
	 pCrmZjuyuXPgT9RhDkDirfNSFCc165cBWy1TLnFW2TTsFcvkKOGZjkES6brzshmRdkMRu
	 XTyetcR2T3oXq7lOXO+B0Z3+1Ch2WNB/RL7tdH3QaRQ7o/B1n3OGmqSekvV2iWTxDgggu
	 iKvit9uyhMapWbJomRYL2fjK+RRmCZCHXKzhcvrGuDhP3QLhOHNKDfMUvB5sWy9B30InK
	 a2svxMN6AlJSoXiq8GUpW8Y2D5rJZVJs99pBpnc40qir4w0t0mbPLV2EkzSXvc/rV/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dO1mAlVJ;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6085606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 15:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6085606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dO1mAlVJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796140699; x=1827676699;
  h=date:from:to:cc:subject:message-id;
  bh=Rg6iVic5gVwb/BOoWnrLpTVKzvro2QPnZJZ3k+zGO18=;
  b=dO1mAlVJb2BHLkXeLbFXp/xW/PUPvqeaoWkQAtL9mdEyBEuGs8pFExsE
   T2/nZrHhkAJdzjA2HbsPihlkSQ6pAswRK1wteJf7e4Ptq+PX+SP7gXnq5
   ZJBJ/GQLC+0Jc0yl0SmRMaU0U8dHfNq4aHtDLHt9JIdMn6FttJADNAak8
   8rrTG/N9WjPzXikiw21xZMFcNke0gzts+y5S4kFXYixOPK16L/dU/o3yH
   QZ44E55bWaQ8DKH0aZoEvMHqWRkoPzrNSlBYx/nf0E462oLrjDB+HGBfj
   ZBrZb33WSP5yA6+aBZpYYqsslepmotCP8W9HLiwoxb1A6H6/YJpM6xoaE
   A==;
X-CSE-ConnectionGUID: RNOZ1nb+TbW1DjWS/YT6Og==
X-CSE-MsgGUID: /e1TCWBRQSWhrd7YJ4UBgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4989957"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4989957"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:58:19 -0800
X-CSE-ConnectionGUID: HO7kLAXTQu+8QpJvrnnznQ==
X-CSE-MsgGUID: tiSc3wKfRtKtmO3kcbSgRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13263653"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 01 Dec 2026 07:58:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYQFC-000000001yU-3cZo;
	Tue, 01 Dec 2026 15:58:14 +0000
Date: Tue, 01 Dec 2026 16:57:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 18/24]
 arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed
 to match any schema with compatible: ['st,stw4811-usb']
Message-ID: <20261201165018.ucyPquVI-lkp@intel.com>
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
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261201/20261201165018.ucyPquVI-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201165018.ucyPquVI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201165018.ucyPquVI-lkp@intel.com/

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
