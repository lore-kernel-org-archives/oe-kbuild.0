Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064909;
	b=vfFuy0wF5Ba9qFvBiHMj8K7ZzLSgg03Zcs7XMOJITA9xJ5dEAIL+xO2RjtR5bJM6LuaC
	 qccXd9WT5vTOFRKZIlkGsB5yI1VgEAbDFzdVrQAMjKu3bKfjdhfEnpVPEr6ySNDV2NZXV
	 9sXmLH0cC/5gUZ77/lPj1+QkYU+C6K02fsuIgzs2Y1Qg6khhBZs2rqQWsSRuurzzNFrjn
	 zHypVZ3tZUaYjaCbhF5EP0sBqB5v11o571cUEOlhIazPeR+KTeVCV9av4P8VbZ6FpEYcE
	 aISm6ELHI1DBVekoHa0Fx9jZUhlBWxhsHFI/S9nGTVXmM+vQlll8TQskingmtHK4+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jUBOBORdwM2obNgrIgkCuXHDBY75bNxhA4JmnsaikTM=;
	b=gZdP72ghcoyc14I0Mmw3AII2Z115w657FR1oL/UnT1rvkTME8i86SXTaitEE7vt2FiG7
	 WXwN+KUl2Vm4yfabjQUd810JqQ9mMTHH+0/8WELDI+JNPex9w9lRCrQ6m9Ezvc+EHRLmP
	 r1fglRkZOirvrorQBVmb+ayT5QKxOVr7a27G46ZPL90Ld5+BPTYP28GKmAENVGtKGwH/J
	 3mKCJyffP5gMx0ozjZdYSt3/iWqPOXs995eR9mVLAcleAiiB3l03jUu/uZimF/kUvlpXO
	 EQI6kfmSo+dr9wdVuxVBSn7IPlfTywxxWVbkP/cMH7+wMpYNIyiMf6Txr3CxkQyLflw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDxQngge;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318BF606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 18:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318BF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDxQngge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796064907; x=1827600907;
  h=date:from:to:cc:subject:message-id;
  bh=jUBOBORdwM2obNgrIgkCuXHDBY75bNxhA4JmnsaikTM=;
  b=UDxQngge0BvPbMHBRanwvmW2Ebcd9y67713uL+uuIGFlv79h0TNajaO2
   Q7Wp9zqnXDYIbLe2ioVxoIvPH71zCLf9GH7NBZhR68lBkLfMBUyRmEgV9
   rsf/GkuZpAw/8kwHzfoHTEwQ+kWh2Aa+W9FQw4vs+IJechqpEPScft9qz
   BM4VZU+s5qRJ62XIQMFcTci8asSlxFqDUyfZT7tgD6ObVLa/d19lxXTaH
   Gwiw1T38h+LTw/CMIZRjByxmijgNUwSrLJPFrDW8vP8Y/+rpGdg40np/t
   7yJhUYRj/8BTYGm4NfCpt5hwdtjC4mUZE/5SBNQUyx1YM/GocABxUtCZv
   w==;
X-CSE-ConnectionGUID: p4dgveVOQ9GwQAzZl0aM/g==
X-CSE-MsgGUID: rd5vCKrcRpGIxzmYPfiIug==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4917011"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4917011"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:54:18 -0800
X-CSE-ConnectionGUID: u9bmqRkiQYqWWj42raDUWg==
X-CSE-MsgGUID: 9NuL+xv6Szyj5yqoc+Qvfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12996531"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 30 Nov 2026 10:54:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY6Vz-000000001QM-1Bkb;
	Mon, 30 Nov 2026 18:54:15 +0000
Date: Mon, 30 Nov 2026 19:53:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 18/24]
 arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed
 to match any schema with compatible: ['st,stw4811-usb']
Message-ID: <20261130194815.G6QKwGKh-lkp@intel.com>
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
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130194815.G6QKwGKh-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130194815.G6QKwGKh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130194815.G6QKwGKh-lkp@intel.com/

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
