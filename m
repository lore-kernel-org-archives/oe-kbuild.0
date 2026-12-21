Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847279;
	b=Ep1DfKFmDN0Ihgpqe4yvzLXmfWALbUqRI1724J9VuPIcFPwMkOVkFzsuJxLIYp4lbxFF
	 CYO/ybMZmun6YMNH6zXkCNqMbKFrnNbXOaL0FOYMLbQorXJJ2u7neQ8Qc1uLzm6pcjnUw
	 biza5Fq4yGRCHjoq1tmetpmYVtxHU6VmkQK476R+jYovgr1TjEse/ZVrHoKN8SOdCfIfx
	 kKNijJQjbZ68iPE6qLJhoML8QLraMpM3Ttu5nmKyq0oSIjtPGCGx4QyjD/pKoAaN6LZ1G
	 olrYHfEieAX2ELdfI4DBTqIl+GVXJihpdcA55tCWbm23vm1ZyZD2d9sqa9l77ePmAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847279;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=m7/55KfJTe4PeYvuep7PhGafCTHSRpI03rxkzaRg3KU=;
	b=2zePJRH+ZYe0WNuMIJlEX5iWMNP+omrf6wgaLZ3byN6di2zHwhlZCvZb4X5macsKs+/h
	 nEClYlksu8DMOfpIXGLj6Vp5hQzCr7mpJs2eDvidy6VVemUf63cHcMNubt3lYYwB955j6
	 jDOqUikoCISA97RX0/HYz3G6OVRj0BpgNs+mkN8st97XLuZF1nppz/26hceJhwtujjjXQ
	 81fQahwxVuvkIVTPCVJvJZhQEtRiQ0SUhs0FmQO3ApJLX5QUgzvjYo+2DMNmsHP4k4q/X
	 fYAt0t7ah5FEtgVzg5TeGEbtCimAhRLMm0gkw63ccJcLzdA7VOwKaPhDYwqB6br269A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=baOhP9Bl;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12966606A339
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 10:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12966606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=baOhP9Bl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797847280; x=1829383280;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=m7/55KfJTe4PeYvuep7PhGafCTHSRpI03rxkzaRg3KU=;
  b=baOhP9BlA6B0OHu4QPwNi43hhJAPyuhfwAvgSZDNmENr36HsCwFYtuHs
   C5K/Vx5J9PMNXGfAuJh56CRrsLVJ6NpXDDtgo4A6JuEojGrjqI/thBPn+
   W1P9Smxz7ja7ZIiLg6YQ/wtz+Fa9Dr7wYk4T4AT9g2FZM3VWSqezCDwD4
   zyJZJpf14hF8PLubAzlRWZKuQeChediQ/FasBzc+ph2359eyYjSFsPEZJ
   YK6qOc0/6nykna/oxubz3UXWRdzLMS/DdJsmkHYZlRODdnGLkRxkwhNsD
   BQj5jA73RaWMg4N/DaiFCCG/WTqGzoIQjlfmKlUtBwOtMXXHAzl/atU0e
   A==;
X-CSE-ConnectionGUID: 0hEQIEzRScmgGd+TyaWOhA==
X-CSE-MsgGUID: xEDkUkd+R+WSdlrHbRTeBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932442"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932442"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:01:18 -0800
X-CSE-ConnectionGUID: 0AFRzku8QYC8e0tzrodVxA==
X-CSE-MsgGUID: ctRLzwaiRj2fAzOSYCaEKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19417515"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 21 Dec 2026 02:01:16 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfaCf-000000000NL-1KZP;
	Mon, 21 Dec 2026 10:01:13 +0000
Date: Mon, 21 Dec 2026 11:00:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v4 9/9] gpiolib: kunit: add tests for bank references and
 gpio_device_find_by_reference()
Message-ID: <20261221105704.D7YxsX8b-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261220101410.70485-10-cyan2254650260@gmail.com>
References: <20261220101410.70485-10-cyan2254650260@gmail.com>
TO: Pufan Jin <cyan2254650260@gmail.com>
TO: Bartosz Golaszewski <brgl@kernel.org>
TO: Linus Walleij <linusw@kernel.org>
TO: Philipp Zabel <p.zabel@pengutronix.de>
CC: Dmitry Torokhov <dmitry.torokhov@gmail.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: "Rafael J . Wysocki" <rafael@kernel.org>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
CC: Heikki Krogerus <heikki.krogerus@linux.intel.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Doug Berger <opendmb@gmail.com>
CC: Florian Fainelli <florian.fainelli@broadcom.com>
CC: Vladimir Zapolskiy <vz@mleia.com>
CC: Yixun Lan <dlan@kernel.org>
CC: Matthias Brugger <matthias.bgg@gmail.com>
CC: linux-gpio@vger.kernel.org
CC: driver-core@lists.linux.dev
CC: linux-kernel@vger.kernel.org

Hi Pufan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 7744d7b5ca3e2db8d51101af766cf5dcffb75028]

url:    https://github.com/intel-lab-lkp/linux/commits/Pufan-Jin/software-node-return-stored-argument-count-when-nargs-is-0/20261220-181402
base:   7744d7b5ca3e2db8d51101af766cf5dcffb75028
patch link:    https://lore.kernel.org/r/20261220101410.70485-10-cyan2254650260%40gmail.com
patch subject: [PATCH v4 9/9] gpiolib: kunit: add tests for bank references and gpio_device_find_by_reference()
:::::: branch date: 24 hours ago
:::::: commit date: 24 hours ago
config: arm-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221105704.D7YxsX8b-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221105704.D7YxsX8b-lkp@intel.com/

New smatch warnings:
drivers/gpio/gpiolib-kunit.c:397 gpio_swnode_lookup_bank_defer() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1340 gpio_find_by_reference_primary_defer_with_secondary() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1357 gpio_find_by_reference_invalid_args() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1377 gpio_find_by_reference_missing_property() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1399 gpio_find_by_reference_unregistered_provider() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1430 gpio_find_by_reference_offset_out_of_range() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1450 gpio_find_by_reference_invalid_nargs() warn: passing zero to 'PTR_ERR'

Old smatch warnings:
drivers/gpio/gpiolib-kunit.c:1362 gpio_find_by_reference_invalid_args() warn: passing zero to 'PTR_ERR'
drivers/gpio/gpiolib-kunit.c:1408 gpio_find_by_reference_unregistered_provider() warn: passing zero to 'PTR_ERR'

vim +/PTR_ERR +397 drivers/gpio/gpiolib-kunit.c

97d48742536b59 Pufan Jin 2026-12-20  366  
97d48742536b59 Pufan Jin 2026-12-20  367  static void gpio_swnode_lookup_bank_defer(struct kunit *test)
97d48742536b59 Pufan Jin 2026-12-20  368  {
97d48742536b59 Pufan Jin 2026-12-20  369  	struct property_entry properties[2] = { };
97d48742536b59 Pufan Jin 2026-12-20  370  	struct platform_device_info pdevinfo;
97d48742536b59 Pufan Jin 2026-12-20  371  	struct platform_device *cons;
97d48742536b59 Pufan Jin 2026-12-20  372  	struct fwnode_handle *prov_fwnode;
97d48742536b59 Pufan Jin 2026-12-20  373  	struct gpio_device *gdev1;
97d48742536b59 Pufan Jin 2026-12-20  374  	struct gpio_desc *desc;
97d48742536b59 Pufan Jin 2026-12-20  375  	int ret;
97d48742536b59 Pufan Jin 2026-12-20  376  
97d48742536b59 Pufan Jin 2026-12-20  377  	prov_fwnode = kunit_software_node_register(test, &gpio_test_provider_swnode);
97d48742536b59 Pufan Jin 2026-12-20  378  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
97d48742536b59 Pufan Jin 2026-12-20  379  
97d48742536b59 Pufan Jin 2026-12-20  380  	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank0", 0);
97d48742536b59 Pufan Jin 2026-12-20  381  
97d48742536b59 Pufan Jin 2026-12-20  382  	properties[0] = PROPERTY_ENTRY_GPIO_BANK("foo-gpios",
97d48742536b59 Pufan Jin 2026-12-20  383  						 &gpio_test_provider_swnode,
97d48742536b59 Pufan Jin 2026-12-20  384  						 1, 0, GPIO_ACTIVE_HIGH);
97d48742536b59 Pufan Jin 2026-12-20  385  
97d48742536b59 Pufan Jin 2026-12-20  386  	pdevinfo = (struct platform_device_info){
97d48742536b59 Pufan Jin 2026-12-20  387  		.name = "gpio-test-bank-defer-consumer",
97d48742536b59 Pufan Jin 2026-12-20  388  		.id = PLATFORM_DEVID_NONE,
97d48742536b59 Pufan Jin 2026-12-20  389  		.properties = properties,
97d48742536b59 Pufan Jin 2026-12-20  390  	};
97d48742536b59 Pufan Jin 2026-12-20  391  
97d48742536b59 Pufan Jin 2026-12-20  392  	cons = kunit_platform_device_register_full(test, &pdevinfo);
97d48742536b59 Pufan Jin 2026-12-20  393  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons);
97d48742536b59 Pufan Jin 2026-12-20  394  
97d48742536b59 Pufan Jin 2026-12-20  395  	desc = gpiod_get(&cons->dev, "foo", GPIOD_ASIS);
97d48742536b59 Pufan Jin 2026-12-20  396  	KUNIT_EXPECT_TRUE(test, IS_ERR(desc));
97d48742536b59 Pufan Jin 2026-12-20 @397  	KUNIT_EXPECT_EQ(test, PTR_ERR(desc), -EPROBE_DEFER);
97d48742536b59 Pufan Jin 2026-12-20  398  
97d48742536b59 Pufan Jin 2026-12-20  399  	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank1", 1);
97d48742536b59 Pufan Jin 2026-12-20  400  
97d48742536b59 Pufan Jin 2026-12-20  401  	gdev1 = gpio_device_find_by_label("gpio-test-bank1");
97d48742536b59 Pufan Jin 2026-12-20  402  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev1);
97d48742536b59 Pufan Jin 2026-12-20  403  	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev1);
97d48742536b59 Pufan Jin 2026-12-20  404  	KUNIT_ASSERT_EQ(test, ret, 0);
97d48742536b59 Pufan Jin 2026-12-20  405  
97d48742536b59 Pufan Jin 2026-12-20  406  	desc = gpiod_get(&cons->dev, "foo", GPIOD_ASIS);
97d48742536b59 Pufan Jin 2026-12-20  407  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, desc);
97d48742536b59 Pufan Jin 2026-12-20  408  	KUNIT_EXPECT_PTR_EQ(test, gpiod_to_gpio_device(desc), gdev1);
97d48742536b59 Pufan Jin 2026-12-20  409  	gpiod_put(desc);
97d48742536b59 Pufan Jin 2026-12-20  410  }
97d48742536b59 Pufan Jin 2026-12-20  411  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
