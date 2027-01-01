Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847819;
	b=Eh7F1UaS3Az8I62h/seGycnTO3ovAfAA0YDhBYYsurP/JizJJ7Ni5jl1Ai2YC2hh4br6
	 3FCknrlb6jPU+Yr2xI2JrL8866HqsLek/8RjYyx11CLTElFILoshd9+wQME2+qEmUxzGP
	 ejbmFULqhtBclkgL48RjCJ11pvrJYb5Vut+iaSsPvpz0WVc9vI6N3fOtNSpMIuI0rJHHO
	 r3myY0dMCtHPi0w5xzFJUBqFu2W2PpnYX4JRH3HMW+azEX0Bw5yJH6KcECN9vDgwZbY5h
	 g7x57v9vAaRJ2UC974G/1hXjhegfhOrv1GiVb3myZFZpTz9u8hld7XUgSFT14Zog0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847819;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=+P4gzAT168QElh7P+hGlleV5NRa/CgzoDtbFKMHiH4c=;
	b=gdO+Ctsiz/X1frseSIo5OwWEcu+ehZRkgYYJBPjGAisfgpfrHZIohs15g7ueMuw+wcxn
	 1tpwhIMfuL2ThQxESl0v8zXA5zKDxWbqzcfPV0jPAoPgSkiHEN4GAg2WSj2o0IbkmXsoN
	 V8u0MmHxPSHP6koHmC4/pg6ys2Lae8e4uoppCGsVX7pU+KpIzMwDMJ8UaRKbupHfXsibe
	 E4T5ewxIuzRs5RnWFnQhmpw8Gj+1InHq3mBxuD7hUD8P4eoX6IxySBl15FiQdEublo9vi
	 fFuIviz254ZwL1mBo892SBVeOMMh+jkrmPPZzbeDmNajUkdfyNV83IJz1nJOLcZeC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRbZGDvs;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9287C606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9287C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRbZGDvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798847819; x=1830383819;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=+P4gzAT168QElh7P+hGlleV5NRa/CgzoDtbFKMHiH4c=;
  b=gRbZGDvsHvcEFjv+6MG2iY3PFjme+SnIEJM2YzYZZedFhVtnSo7Cth80
   Eu6TAzp8UXaLp5W2u1oI+qhO20rS1OudhLjzK+gK5Cikx5CTxl21NMpks
   d1nE/cGnvFT+/VganC5qi96Y7jjniNRWEf7zJLmPDor8E04G4OPDehD/r
   NCTVFXIBhA1/PgprN8wiYRiVkRH9xB1w74b9aYhrdMT0DcLJDdPQHk3aP
   yxN2lW5fmtrbjKpq4SNn+I7dGXTA0OXNr0DV8rvg1pWHp5rOo/Bm9KNap
   sH3X+sn2jtqLHgzvYu/v7L5YO1X7T2NBsrPqn6gboEZIHVWRo/4QVwrlq
   Q==;
X-CSE-ConnectionGUID: kWN7UY0QSS+U7hiE8lcgMw==
X-CSE-MsgGUID: mQA8fnJpTceeIdGhAcvPrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7693061"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7693061"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 15:56:58 -0800
X-CSE-ConnectionGUID: GykPGxecTT++O03DPTJWfg==
X-CSE-MsgGUID: IoVtp79pSiuVNb3HIJPn+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21184473"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 15:56:57 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjmUQ-0000000014t-2Bwe;
	Fri, 01 Jan 2027 23:56:54 +0000
Date: Sat, 2 Jan 2027 00:56:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <20270102005248.Yp8QVqUZ-lkp@intel.com>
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
In-Reply-To: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
TO: Peter Yin <peteryin.openbmc@gmail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Joel Stanley <joel@jms.id.au>
TO: Andrew Jeffery <andrew@codeconstruct.com.au>
TO: Ryan Chen <ryan_chen@aspeedtech.com>
TO: Billy Tsai <billy_tsai@aspeedtech.com>
TO: Tan Siewert <tan.siewert@9elements.com>
TO: Kees Cook <kees@kernel.org>
TO: Tony Luck <tony.luck@intel.com>
TO: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-aspeed@lists.ozlabs.org
CC: linux-kernel@vger.kernel.org
CC: Peter Yin <peteryin.openbmc@gmail.com>
CC: Andrew Lunn <andrew@lunn.ch>

Hi Peter,

kernel test robot noticed the following build warnings:

[auto build test WARNING on robh/for-next]
[also build test WARNING on krzk/for-next krzk-dt/for-next krzk-mem-ctrl/for-next linus/master v7.4 next-20261229]
[cannot apply to linux-review/Peter-Yin/dt-bindings-arm-aspeed-add-Facebook-Baliisland-BMC/20261211-182820]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Peter-Yin/dt-bindings-arm-aspeed-add-Facebook-Baliisland-BMC/20261231-221253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261231141254.3381544-3-peteryin.openbmc%40gmail.com
patch subject: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
:::::: branch date: 34 hours ago
:::::: commit date: 34 hours ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20270102/20270102005248.Yp8QVqUZ-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102005248.Yp8QVqUZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102005248.Yp8QVqUZ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
   arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
