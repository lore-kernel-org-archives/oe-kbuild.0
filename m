Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870595;
	b=r78LbbeEh6qRx4iKnEL03CO1CgJCRqyhxYz6PD+YCR8WAwzcUjJ2pzIgPTx2oRdrOYSr
	 4xnQiBhy70AtjX64CVW0QOgqPWtslgD5Uoa9LAxekmABEdg1Xp95/TePTW7iyZb7AYLvS
	 ayN3g9eBuEnSzKFHMQVjPqxwXRn0vSnyPe0D60ofM6WkJItSRHkddLmX7gDitznzDHw9m
	 5FzWkUbG1qpWcCwVzCNI2WLA4H083Mj+//X3G4sytpOZrSldjlrRcODDy/Y2ONrEaml93
	 Yuq4DWv/0Z7MBEn0v1xd7UdPk8PMODMDJ4n0d9gj0GoAH4jbZiacZ/F9MdWsLhu9L/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LG7zoZuBg+HbAsCfqW13ZmTCjRNeEtC7Wsxrf8P3zfY=;
	b=ugP9TnlS4SO2U2r2tMoSovvqL7EIo9uPbo+rqFFbpO6YLviThc6GjeI+IP3qLhQAmR6O
	 uwxXBmjUIA5m/QYR6nf8pOFTtkJwjl1VW1Kk2/c3j1rw0E8Uj2KjdH3TKGeU9gZH5Gaja
	 PQbUDM9JMB1g3RnVxWzVJwVAhotI93C6cYDGklGhhRNo+T6uN6GAyB9H7LMVw4L4DpQ0M
	 bedSujkNj6LPqfupPDFXOOEE6jg+5Ko/TiN7yG7/Y5yVjClndRZ1QVVjlI+zojBaKcxCz
	 unhdJoqaTTUT43szPRoJKUMYxDguo7Ejz1VGuklqVM+kVYi8n0qIEhLbVw7dOL0x3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k6XfHu1R;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46816606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 02:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46816606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k6XfHu1R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796870596; x=1828406596;
  h=date:from:to:cc:subject:message-id;
  bh=UPh/8XCSckaP88hVzI7encwYCljhOUgDlRS3nS7lcyk=;
  b=k6XfHu1RO/VH+m6cXWkxBsoMuCJejtyhTnCD8p+P0OAYzK9EyP6EFPq9
   TASKMvIqEw3drN4cUaB4aOyV5jh+iyzYFpihaMgOglt+tL2BUif5ZeENG
   8YAtQZSAJOdqh/Uqi522EIcSf9eKTSNyYwJTm0ciXTg3B51uGP/thdVyL
   SCzwGLWdvbO5VOLdPtnb/upO/9edxQYb8VSrCt9YikO8SR6gN/iQyJI7H
   Du1+vviu6LULI9rfnADpcDvgilLB1QKNEPQcuKxRQ/DLEPVX7JsslMPPN
   GbKWgTt9U9QTaozs4kQn7AKLgSWR3B/KR6D83ZlhUBwF6LK+GWr3czn5k
   g==;
X-CSE-ConnectionGUID: B/6+II6yRoGnzn3aUj8vUQ==
X-CSE-MsgGUID: Id9cBGNoQaCf90PkOsxb0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="618811"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="618811"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:43:15 -0800
X-CSE-ConnectionGUID: zND9KY+VQXqfH/GFznUwYw==
X-CSE-MsgGUID: Lqe94EanSIS+I4I+2cg+qA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17097864"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 09 Dec 2026 18:43:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbU7j-000000001Q7-177g;
	Thu, 10 Dec 2026 02:43:11 +0000
Date: Thu, 10 Dec 2026 03:42:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [andi-shyti:i2c/i2c-next 7/8]
 drivers/i2c/busses/i2c-davinci.c:202 i2c_davinci_calc_clk_dividers() warn:
 '(input_clock / (12 * 1000000)) - 1' 18446744073709551615 can't fit into
 65535 'psc'
Message-ID: <20261210033259.wrzu4AMo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
CC: Andi Shyti <andi.shyti@kernel.org>
CC: Alain Volmat <alain.volmat@foss.st.com>
CC: Heiko Stuebner <heiko@sntech.de>
CC: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git i2c/i2c-next
head:   0fcb3486086528c221f543373b3402f9ff54c75a
commit: 8ba659b8abe6dfcf54f650665b38b2631a796bb8 [7/8] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the drivers
:::::: branch date: 2 hours ago
:::::: commit date: 12 hours ago
config: s390-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210033259.wrzu4AMo-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210033259.wrzu4AMo-lkp@intel.com/

smatch warnings:
drivers/i2c/busses/i2c-davinci.c:202 i2c_davinci_calc_clk_dividers() warn: '(input_clock / (12 * 1000000)) - 1' 18446744073709551615 can't fit into 65535 'psc'

vim +202 drivers/i2c/busses/i2c-davinci.c

5ae5b1136e0c434b Chaithrika U S      2010-01-06  165  
5ae5b1136e0c434b Chaithrika U S      2010-01-06  166  static void i2c_davinci_calc_clk_dividers(struct davinci_i2c_dev *dev)
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  167  {
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  168  	u16 psc;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  169  	u32 clk;
cc99ff70c7ad36e0 Troy Kisky          2008-07-14  170  	u32 d;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  171  	u32 clkh;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  172  	u32 clkl;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  173  	u32 input_clock = clk_get_rate(dev->clk);
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  174  
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  175  	/* NOTE: I2C Clock divider programming info
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  176  	 * As per I2C specs the following formulas provide prescaler
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  177  	 * and low/high divider values
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  178  	 * input clk --> PSC Div -----------> ICCL/H Div --> output clock
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  179  	 *                       module clk
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  180  	 *
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  181  	 * output clk = module clk / (PSC + 1) [ (ICCL + d) + (ICCH + d) ]
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  182  	 *
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  183  	 * Thus,
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  184  	 * (ICCL + ICCH) = clk = (input clk / ((psc +1) * output clk)) - 2d;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  185  	 *
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  186  	 * where if PSC == 0, d = 7,
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  187  	 *       if PSC == 1, d = 6
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  188  	 *       if PSC > 1 , d = 5
35780e860f7d4a5f Alexander Sverdlin  2015-09-14  189  	 *
35780e860f7d4a5f Alexander Sverdlin  2015-09-14  190  	 * Note:
35780e860f7d4a5f Alexander Sverdlin  2015-09-14  191  	 * d is always 6 on Keystone I2C controller
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  192  	 */
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  193  
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  194  	/*
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  195  	 * Both Davinci and current Keystone User Guides recommend a value
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  196  	 * between 7MHz and 12MHz. In reality 7MHz module clock doesn't
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  197  	 * always produce enough margin between SDA and SCL transitions.
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  198  	 * Measurements show that the higher the module clock is, the
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  199  	 * bigger is the margin, providing more reliable communication.
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  200  	 * So we better target for 12MHz.
87cb5b425fa32094 Alexander Sverdlin  2015-11-30  201  	 */
8ba659b8abe6dfcf Andy Shevchenko     2026-12-07 @202  	psc = (input_clock / (12 * HZ_PER_MHZ)) - 1;
8ba659b8abe6dfcf Andy Shevchenko     2026-12-07  203  	if ((input_clock / (psc + 1)) > (12 * HZ_PER_MHZ))
cc99ff70c7ad36e0 Troy Kisky          2008-07-14  204  		psc++;	/* better to run under spec than over */
cc99ff70c7ad36e0 Troy Kisky          2008-07-14  205  	d = (psc >= 2) ? 5 : 7 - psc;
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  206  
8abbc711da605e53 Bartosz Golaszewski 2024-12-11  207  	if (device_is_compatible(dev->dev, "ti,keystone-i2c"))
35780e860f7d4a5f Alexander Sverdlin  2015-09-14  208  		d = 6;
35780e860f7d4a5f Alexander Sverdlin  2015-09-14  209  
8ba659b8abe6dfcf Andy Shevchenko     2026-12-07  210  	clk = ((input_clock / (psc + 1)) / (dev->bus_freq * HZ_PER_KHZ));
955fc950795d1c9f Alexander Sverdlin  2015-06-11  211  	/* Avoid driving the bus too fast because of rounding errors above */
8ba659b8abe6dfcf Andy Shevchenko     2026-12-07  212  	if (input_clock / (psc + 1) / clk > dev->bus_freq * HZ_PER_KHZ)
955fc950795d1c9f Alexander Sverdlin  2015-06-11  213  		clk++;
955fc950795d1c9f Alexander Sverdlin  2015-06-11  214  	/*
955fc950795d1c9f Alexander Sverdlin  2015-06-11  215  	 * According to I2C-BUS Spec 2.1, in FAST-MODE LOW period should be at
955fc950795d1c9f Alexander Sverdlin  2015-06-11  216  	 * least 1.3uS, which is not the case with 50% duty cycle. Driving HIGH
955fc950795d1c9f Alexander Sverdlin  2015-06-11  217  	 * to LOW ratio as 1 to 2 is more safe.
955fc950795d1c9f Alexander Sverdlin  2015-06-11  218  	 */
b04ce63859793e34 Bartosz Golaszewski 2024-12-11  219  	if (dev->bus_freq > 100)
955fc950795d1c9f Alexander Sverdlin  2015-06-11  220  		clkl = (clk << 1) / 3;
955fc950795d1c9f Alexander Sverdlin  2015-06-11  221  	else
955fc950795d1c9f Alexander Sverdlin  2015-06-11  222  		clkl = (clk >> 1);
955fc950795d1c9f Alexander Sverdlin  2015-06-11  223  	/*
955fc950795d1c9f Alexander Sverdlin  2015-06-11  224  	 * It's not always possible to have 1 to 2 ratio when d=7, so fall back
955fc950795d1c9f Alexander Sverdlin  2015-06-11  225  	 * to minimal possible clkh in this case.
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  226  	 *
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  227  	 * Note:
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  228  	 * CLKH is not allowed to be 0, in this case I2C clock is not generated
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  229  	 * at all
955fc950795d1c9f Alexander Sverdlin  2015-06-11  230  	 */
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  231  	if (clk > clkl + d) {
955fc950795d1c9f Alexander Sverdlin  2015-06-11  232  		clkh = clk - clkl - d;
955fc950795d1c9f Alexander Sverdlin  2015-06-11  233  		clkl -= d;
955fc950795d1c9f Alexander Sverdlin  2015-06-11  234  	} else {
cc8de9a68599b261 Alexander Sverdlin  2018-07-13  235  		clkh = 1;
955fc950795d1c9f Alexander Sverdlin  2015-06-11  236  		clkl = clk - (d << 1);
955fc950795d1c9f Alexander Sverdlin  2015-06-11  237  	}
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  238  
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  239  	davinci_i2c_write_reg(dev, DAVINCI_I2C_PSC_REG, psc);
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  240  	davinci_i2c_write_reg(dev, DAVINCI_I2C_CLKH_REG, clkh);
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  241  	davinci_i2c_write_reg(dev, DAVINCI_I2C_CLKL_REG, clkl);
95a7f10eadcd88cf Vladimir Barinov    2007-10-13  242  
5ae5b1136e0c434b Chaithrika U S      2010-01-06  243  	dev_dbg(dev->dev, "input_clock = %d, CLK = %d\n", input_clock, clk);
5ae5b1136e0c434b Chaithrika U S      2010-01-06  244  }
5ae5b1136e0c434b Chaithrika U S      2010-01-06  245  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
