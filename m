Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162161;
	b=wjcjKKaxz4kSzh/SHAy31dpCH5XGoVvw8gfB0okzW61zUnErJgztMkF60BcTpLdPfpx0
	 629UMWtg3P6hmA3QT5TdFvmPMa4Osw+CdhzvhGS4wpm6NEUvCZHnQUaLYo3M7st1NGZZx
	 7LCH26atTTEkMJyE8sXVcAYDxSTamqoZGoDqjn/JbQrHo25eOP/J7vcj+oH2TfsHBCW+Y
	 XMdvBcGG8QVuL1F9Br0BIZQu1v8yoSUBnQKL0KUQe47KoquE34t0Dy1ZiHWBFoqs/AeEZ
	 Lc1Rjbs44EDFmcnSl1NvoaTyCjW34rorOzCkto5e/nXddXLpIQlk7lS07Cwsmrijmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=3XeHvW4HKyLw+BvgWAKFsjOJFniSCoSdjG5Qo/KAb5s=;
	b=n7GeoTSbNV39znjeEM+yXkBlHN/5JlULGAmZjn+Xwv+5mO82+iq1GX1rII0SP69VAbgE
	 d5URVn1Pixjlnp2uU8FtRVKSL9hR2R8L7VvF4lZSoJk6+y8K8Dfbm6qtnvfrW6ynHEopK
	 f6GBlSoHguiwoFMMx1TFRoSUrYk5gU81NKR3WGZGLRD87dNV5MCw2jaLdRnxEO8rKOIzN
	 a2W4rV8aHzLNE/YZXQQ7EXrSIlwIvleeF7syiixSu8vNtrr990gZCZ9H4FIqy5er8WJhW
	 BJ0SKX0GfOorfduopczmLqfzmkVSb/f+9ayCfu2oFfPe6YmiO1MGyMp19uP+mNKy5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReJbrzO4;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB7E606A323
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 21:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB7E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReJbrzO4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796162160; x=1827698160;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=3XeHvW4HKyLw+BvgWAKFsjOJFniSCoSdjG5Qo/KAb5s=;
  b=ReJbrzO4KrypZWr9hiyccWIs3Uo4OQkxLamjHlGwVWCBEwh69i43lSrY
   S0qKH3rUccgFkM4/I9TiCKoVkSSe950jngq9MahKpPinlI5AkSNbdyAg9
   OpVlWEWKr6buHTzDpd4Qnx/yrqaopOQ60eP/3F/7NYEoTFkcYPRznaJYc
   mkIeQTylL0romfXD70EmMDmL5g/FexnmfTgUQj+FIuL3cRCsHff8Ymii/
   zRPQ6E/YfaUfLY0kSo0mI/q1wq9qdCFYs+s1yMtQKQsg9Q2H1j8/8eE7N
   jVSrOkZ/Vmz4UOjEB2WU887cQofWuCVREfiMlTDQyHDpSAE8rroYK3dXF
   g==;
X-CSE-ConnectionGUID: Bj+ppHfnQ6eqmurPi28Icg==
X-CSE-MsgGUID: UHUlMl8iQ1CNp2yRnh0tnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5065726"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5065726"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:55:59 -0800
X-CSE-ConnectionGUID: by7IEI+dSgyHffPxMhva+g==
X-CSE-MsgGUID: AQdiAS7gRG+9DFpMbrTFuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13721948"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Dec 2026 13:55:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYVpM-000000002RK-333H;
	Tue, 01 Dec 2026 21:55:56 +0000
Date: Tue, 1 Dec 2026 22:55:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 03/10] platform: dell: Move out of x86 directory
Message-ID: <20261201224652.xhjS78WD-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "low confidence static check warning: drivers/platform/dell/dell-smbios-base.c:411:25: sparse: warning: Initializer entry defined twice"
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261123230905.13899-4-bmak@nvidia.com>
References: <20261123230905.13899-4-bmak@nvidia.com>
TO: Brian Mak <bmak@nvidia.com>
TO: Hans de Goede <hansg@kernel.org>
TO: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
CC: David Cemin <dcemin@nvidia.com>
CC: Lucas De Marchi <ldemarchi@nvidia.com>
CC: Kurt Borja <kuurtb@gmail.com>
CC: Stuart Hayes <stuart.w.hayes@gmail.com>
CC: Matthew Garrett <mjg59@srcf.ucam.org>
CC: "Pali Rohár" <pali@kernel.org>
CC: Lyndon Sanche <lsanche@lyndeno.ca>
CC: Armin Wolf <W_Armin@gmx.de>
CC: Prasanth Ksr <prasanth.ksr@dell.com>
CC: Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>
CC: Randy Dunlap <rdunlap@infradead.org>
CC: platform-driver-x86@vger.kernel.org
CC: Dell.Client.Kernel@dell.com
CC: linux-doc@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Brian Mak <bmak@nvidia.com>

Hi Brian,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Brian-Mak/platform-x86-dell-Make-uart-backlight-x86-only/20261123-150852
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261123230905.13899-4-bmak%40nvidia.com
patch subject: [PATCH v2 03/10] platform: dell: Move out of x86 directory
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: i386-randconfig-2300-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201224652.xhjS78WD-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201224652.xhjS78WD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201224652.xhjS78WD-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/dell/dell-smbios-base.c:411:25: sparse: warning: Initializer entry defined twice
   drivers/platform/dell/dell-smbios-base.c:411:25: sparse:   also defined here
   drivers/platform/dell/dell-smbios-base.c:498:25: sparse: warning: Initializer entry defined twice
   drivers/platform/dell/dell-smbios-base.c:498:25: sparse:   also defined here
   drivers/platform/dell/dell-smbios-base.c:503:23: sparse: warning: Initializer entry defined twice
   drivers/platform/dell/dell-smbios-base.c:503:23: sparse:   also defined here
--
>> drivers/platform/dell/dell-lis3lv02d.c:59:9: sparse: warning: Initializer entry defined twice
   drivers/platform/dell/dell-lis3lv02d.c:60:9: sparse:   also defined here

vim +411 drivers/platform/dell/dell-smbios-base.c

586d7e4b240ab3 drivers/platform/x86/dell/dell-smbios-base.c Lyndon Sanche     2024-05-29  392  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  393  static void __init parse_da_table(const struct dmi_header *dm)
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  394  {
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  395  	/* Final token is a terminator, so we don't want to copy it */
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  396  	int tokens = (dm->length-11)/sizeof(struct calling_interface_token)-1;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  397  	struct calling_interface_token *new_da_tokens;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  398  	struct calling_interface_structure *table =
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  399  		container_of(dm, struct calling_interface_structure, header);
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  400  
98c76a3904261a drivers/platform/x86/dell-smbios.c           Mario Limonciello 2018-02-27  401  	/*
98c76a3904261a drivers/platform/x86/dell-smbios.c           Mario Limonciello 2018-02-27  402  	 * 4 bytes of table header, plus 7 bytes of Dell header
98c76a3904261a drivers/platform/x86/dell-smbios.c           Mario Limonciello 2018-02-27  403  	 * plus at least 6 bytes of entry
98c76a3904261a drivers/platform/x86/dell-smbios.c           Mario Limonciello 2018-02-27  404  	 */
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  405  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  406  	if (dm->length < 17)
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  407  		return;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  408  
1f8543a5d602b8 drivers/platform/x86/dell-smbios.c           Mario Limonciello 2017-11-01  409  	da_supported_commands = table->supportedCmds;
1f8543a5d602b8 drivers/platform/x86/dell-smbios.c           Mario Limonciello 2017-11-01  410  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22 @411  	new_da_tokens = krealloc(da_tokens, (da_num_tokens + tokens) *
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  412  				 sizeof(struct calling_interface_token),
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  413  				 GFP_KERNEL);
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  414  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  415  	if (!new_da_tokens)
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  416  		return;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  417  	da_tokens = new_da_tokens;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  418  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  419  	memcpy(da_tokens+da_num_tokens, table->tokens,
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  420  	       sizeof(struct calling_interface_token) * tokens);
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  421  
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  422  	da_num_tokens += tokens;
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  423  }
2f9f26bd861474 drivers/platform/x86/dell-smbios.c           Michał Kępień     2016-01-22  424  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
