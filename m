Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464501;
	b=gBh/zdI3J7glyga3ySm8Z37WDgK8BvGZrshr7hz70L9T+yq1t4BdBlVRnoONKaxsbCbx
	 +cs1UmvyLUZp6dn6AWUvH+Z/BkwJJ0Nzxi8N0qEDqLY5NyM1bLzK/5G0bEeF5AfZAKP9s
	 8EIw3RVLMAWG4G5373XKxrLVIVkMXNMgXFVgiTntg6/nwe7vgJ0K0pFcenWjx1ogsjhnv
	 3oXJlWSkGUXqLRZ0WlFes/x1L0ZP4wWx0ijlxUoYsv0nXQGmyA+t/DYzKeV015arfN+Mk
	 GMOe8GM4aQdobeW7C4Ygk+wN7jIA235GBBOL8Z04xamMnsoc/SHj9Qqd3plpOfPdlEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=pXYN0FxV5xvAv4lPsZp/2GoPsr3FglJUrLT4ah2CX4g=;
	b=DpcPnMnajpJtHdv7QPY3aODV27SveKthK53n+dyYlZ9Q/M8oug9Ic58lhBZ/zHQd2E2W
	 EEU2RrOJLOz+pjThAixFsNKzyFhQcRLScQjGPDvIwpHGIEFRum/3FG2twVyjYrzhFhMfE
	 DHYm7mQfx8X03jNtqHSpocHFV+Cd4lWSijXdOiWwcWJaZ/IXJ4DFsWA5K+YBI/hPHevgV
	 cadXdrub/fl6Ql18mIweAp9pBSE9ykjmIvRSABvvyc/VnjrZmwtxmzEm5KxBJvMfTKM6R
	 Ps5/J41kGOLrWHjvBhRzGwNtDjWoqbBP3tB0YEBdVoMqfyXxO+kY4qTXWN3/p8HFNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8AQFIJm;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E627606A32F
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E627606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8AQFIJm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464501; x=1828000501;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=pXYN0FxV5xvAv4lPsZp/2GoPsr3FglJUrLT4ah2CX4g=;
  b=c8AQFIJmyhaNP+P1UaOWI6cKB25LSFRwA/7qLqjkTDBdc28Bl1+EUwZp
   zbxFQjooEWrbF7f0foYzMHtH/pOPW81ANr/87ZSRC7XwxPBnW/1AW/nmc
   479v6PAe1+j6UBr2suf5GJrjwyIxqWKc556/vdecBWQQXu+Ul5NmdR1s/
   A1NZRjNP8rkR/cGXVrIA7Lld+jRj6f77/011dJqkhMCwF/u9JxAS7vHfx
   OuvjqZZIurQNfrY1p3pwoHhtRRBxFI7fhKR2rXWWxSVcx1QYfuqPxPz/O
   2iY3u3YixNRsI07iJSz01s8FoZBGobsmlEGM34CcF91Nd9nWYxzXsW4Qb
   A==;
X-CSE-ConnectionGUID: ww46iMuCRNeAeCpzAz+TzQ==
X-CSE-MsgGUID: 6GNYtGiIRJCBOOFHheJ1PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5378789"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378789"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: yEsGETJpQ3S+EwbsI3GFsg==
X-CSE-MsgGUID: dzFOe+EBQNGAQ4qQvqwSUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14700266"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m11-2c3c;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:53 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261204175104.FmIRQ3T0-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
TO: Ahmed Tiba <ahmed.tiba@arm.com>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Tony Luck <tony.luck@intel.com>
TO: Borislav Petkov <bp@alien8.de>
TO: Hanjun Guo <guohanjun@huawei.com>
TO: Mauro Carvalho Chehab <mchehab@kernel.org>
CC: linux-media@vger.kernel.org
TO: Shuai Xue <xueshuai@linux.alibaba.com>
TO: Len Brown <lenb@kernel.org>
TO: Saket Dumbre <saket.dumbre@intel.com>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Jonathan Cameron <jic23@kernel.org>
TO: Dave Jiang <dave.jiang@intel.com>
TO: Alison Schofield <alison.schofield@intel.com>
TO: Vishal Verma <vishal.l.verma@intel.com>
TO: Ira Weiny <iweiny@kernel.org>
TO: Li Ming <ming.li@zohomail.com>
TO: Mahesh J Salgaonkar <mahesh@linux.ibm.com>
TO: "Oliver O'Halloran" <oohall@gmail.com>
TO: Bjorn Helgaas <helgaas@kernel.org>
TO: Ahmed Tiba <ahmed.tiba@arm.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Jonathan Corbet <corbet@lwn.net>
TO: Shuah Khan <skhan@linuxfoundation.org>
CC: linux-kernel@vger.kernel.org
CC: linux-acpi@vger.kernel.org
CC: acpica-devel@lists.linux.dev
CC: linux-cxl@vger.kernel.org

Hi Ahmed,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Ahmed-Tiba/ACPI-APEI-GHES-wait-for-RCU-readers-before-unmapping/20261203-134006
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b%40arm.com
patch subject: [PATCH v8 22/22] RAS: add firmware-first CPER provider
:::::: branch date: 20 hours ago
:::::: commit date: 20 hours ago
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204175104.FmIRQ3T0-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204175104.FmIRQ3T0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204175104.FmIRQ3T0-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'
   sh4-linux-ld: drivers/ras/cper-esource.o: in function `cper_esource_get_estatus_len':
>> cper-esource.c:(.text+0x260): undefined reference to `cper_estatus_check_header'
   sh4-linux-ld: drivers/ras/cper-esource.o: in function `cper_esource_process':
>> cper-esource.c:(.text+0x468): undefined reference to `cper_estatus_check'
>> sh4-linux-ld: cper-esource.c:(.text+0x46c): undefined reference to `ghes_severity'
>> sh4-linux-ld: cper-esource.c:(.text+0x470): undefined reference to `__ghes_print_estatus'
>> sh4-linux-ld: cper-esource.c:(.text+0x484): undefined reference to `ghes_estatus_cached'
>> sh4-linux-ld: cper-esource.c:(.text+0x488): undefined reference to `ghes_print_estatus'
>> sh4-linux-ld: cper-esource.c:(.text+0x48c): undefined reference to `ghes_estatus_cache_add'
>> sh4-linux-ld: cper-esource.c:(.text+0x490): undefined reference to `ghes_cper_handle_status'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
