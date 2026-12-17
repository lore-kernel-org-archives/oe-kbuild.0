Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490625;
	b=Dw3cBaVyl04HifMy/R7bjC/O20K3AqI1xCOjxhsO49+T/mIGuSn56ZLfJKuWrfrIGQWl
	 pJEE0s9A/v0zGfhi4KN8x/Hvpt1tcDFGiWoYMlcZW15AdYKV+I2BYF9EEmumMyMBVAhrs
	 oKe3Q3rsbNrLrUa5Pa1WSJbcyh3xuWI/Ctk4GVGgkVnB+nV5+NoHk72ppr8ndmk3tpgv4
	 F9d9PQcckUjE89X4LfDpZebRJHdwGcgTZ2SPufsSMdLulxX2yneSwpSPvRQAuTgPViQDt
	 eAaNEUVC8YWD3x8ZhCL+sHnGG64USCobnFItq5knJllZNzumbcPjir5kCN13LWCarzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490625;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7FOjYlpxw1bEGMq3pwq/k8fRiBuoyuGXERaqZnZO70U=;
	b=QxDLCvsvs0qPUHkJtQVWztMgc1plAOtQxmA9sacHyKhGZ4GU7M8Zvjzj4kPUhcgHdKLl
	 t+zeSnkjruMrkVPdRe9q+gDS65bHoBMyW8KeAA5qXN5qKRhS4z7Ol1xAFxZ+yMZqQKjw6
	 gdwoD5myKGjc+x5EgaorUNDU83J5WpeAH1whsjXovHA08rUgM5Fjy8EGKLh4i2qpC1gqV
	 SqxsYMnqLQ4f21Gv96B2sIjx9zmrjz6+Z94IKtxnEsLiac5TJNhS5qu+r+08V17ln/kuq
	 ZfA9b4vszPe9MuebCV7fxW95+Od6CSXxfn0E6FtMiweW/pRAx3PyZfSTSWXvGYZ3i0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WloIBcE9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CFD606A334
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 06:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WloIBcE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797490624; x=1829026624;
  h=date:from:to:cc:subject:message-id;
  bh=7FOjYlpxw1bEGMq3pwq/k8fRiBuoyuGXERaqZnZO70U=;
  b=WloIBcE9NlMwpwX0r7I5QqVpY8wuJVxelYRTg4tNeYhebvXDt4Yw8cAv
   sKkxKITY/yKXfoMAfclrLNVVzkWoegm+c4SS8xEuH3AgLfNfKsW3xZ9Oe
   AXsAP+GeZoIWiTfdzzQmyW7TLGAD298KnJb73VLyTmSjxlkWILotGpnGr
   c0gjUQvbR2JMJV92kHt/oj3WOPRsbFqsN/Q4IA2ZOYLR/qwJPU+GHHzuF
   ifYIMfOlF8rn5Nhc8LXdRmGW3aolmoUxJ+KLLH5PrNrMqPuID9SQFCORI
   dUJsxMJtjB99BKPiwALpzX1HrYUiNrGdRTQIf182/FarW47RBRdL5xHSj
   w==;
X-CSE-ConnectionGUID: GVXGJFd6TxqEE2/JrBFyzg==
X-CSE-MsgGUID: ySmsZc3sSGGTlhegPP2iIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6498247"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6498247"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:56:50 -0800
X-CSE-ConnectionGUID: xRhL5Az+SIqR6JRUQPweyA==
X-CSE-MsgGUID: Mga+wk8eSAWeJTlsqz/Zlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17535395"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 22:56:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5Py-0000000044T-3DUF;
	Thu, 17 Dec 2026 06:56:46 +0000
Date: Thu, 17 Dec 2026 07:56:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [soc:bmc/aspeed-dt 11/34]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261217075121.qABlaSWQ-lkp@intel.com>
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
CC: arm@kernel.org
TO: Dawid Glazik <dawid.glazik@linux.intel.com>
CC: Andrew Jeffery <andrew@codeconstruct.com.au>
CC: Andrew Lunn <andrew@lunn.ch>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git bmc/aspeed-dt
head:   5b5aef54019395591f2dd98b2fd60c947b8840b1
commit: ce5f31b375c1471070a046b8c90ed702da6aa2e0 [11/34] ARM: dts: aspeed: Add Intel JNCRP BMC
:::::: branch date: 7 days ago
:::::: commit date: 10 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261217/20261217075121.qABlaSWQ-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217075121.qABlaSWQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217075121.qABlaSWQ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
