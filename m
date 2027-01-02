Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877888;
	b=A7c792amvzc/r30g2u6/mR277Io89ds12S82wKhFvk5OF6VDZeNt/Qabswyf2eHqCC3e
	 1sfwpWC/qhu9jYpaMwmk/6avnmJhy8oE+4FEBf1T6X6GceVLzRMd9/DklePSS5jOXVgYG
	 L9lLeoMiDILhp1+1RpMsu5bXsKJXLAvgRwMs4KDdrFZWF4q6M8KpEFe1NAPyxouQUGSpV
	 Nd4bsiY5KiWs0lena43/95jkxjz4c70ImfZeFoFpQm24Aro1sSx5vMUmhdG2GFO9SHnJ3
	 YJPOP40x9CZJKecCsNp+KwFJoO6H7nD1Ngu/JJ1pBivLv9LENqy1K7NBWrFTQ0zpCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877888;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TZJXiryUnJxmJAr6ye4VrOXsE/d2R18Muo9vjxYVW38=;
	b=NTRbMU0oMOUsDJFaCUtvc1KOUpU4PAZSbyK+Jv9OkukYfoi/sjP7U8FXOFHRd7XAbeOn
	 HbceCOjIMrXqiZqxeWma9bhCAZ508DuLvkCkot9QA99nEKneShZZ4Gsip5FQxJc6SADAG
	 DCPd88yIXUf0UacWpPoQNNFbKj3X3Le7H99S1HL5ueiQuMm5MDcJQaBERpFaH2PGqo0el
	 JRaYa/EqveR8rKEHRp+7Aao0jwHF50d7hdgQQBuvGKHdg6zkMjjG+9MucRBlPDqjCom/B
	 1XPBtjZA6hPuQrsJiaXnOXp76BsAcz6dGl9/AA1xt67ny4AWYZu4aW2+mWoYWEptYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JKivzO7Z;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31261606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 08:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JKivzO7Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798877888; x=1830413888;
  h=date:from:to:cc:subject:message-id;
  bh=TZJXiryUnJxmJAr6ye4VrOXsE/d2R18Muo9vjxYVW38=;
  b=JKivzO7ZvJ7crvhgNzle1uQvkCQ7AYavVdMxGtXZVckMoRvKp5AArruy
   5YVekoEZk0UyWSoD6NPS1l07OvJL4QvimES6Snv3If2GX0DOcZBdEC2zJ
   OZLETVErBRJToLyFmnjv5z7bKQfzQGC5G7Z43TIaIPjLyD3TnxcOHQDs/
   qzafbf4za3ez14VfZo+0NMrIFQ7VcY2WQwMtHTcPebNGpSbxJC3TOHRZ9
   hlNwnDS9FIIHUynHzoiEv4UiO9kU1Zp0tzX4NGXAnTkvjnhQvNMO3OpiD
   /ksxXPpU0ImcZjxjdaEWf2eK7MrWsnpYWl7LHgoDSRwCcyBee+0agxCOX
   g==;
X-CSE-ConnectionGUID: mzPZoEKsQyq6SAPM7tFF/g==
X-CSE-MsgGUID: cI6JtXD+Q2yysYn2Lua39Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7577732"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7577732"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:18:08 -0800
X-CSE-ConnectionGUID: e0JRguG9ShqklvbjJDhgHQ==
X-CSE-MsgGUID: ccR8csDDQ3OA+cAJvrIGiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="20932482"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Jan 2027 00:18:07 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuJQ-000000001CJ-0R8O;
	Sat, 02 Jan 2027 08:18:04 +0000
Date: Sat, 02 Jan 2027 09:17:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 20/612]
 drivers/tty/serial/xilinx_uartps.c:1692 cdns_uart_probe() warn: missing error
 code 'rc'
Message-ID: <20270102091603.OoAeWn9e-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: fa2d71f28dd627853564a772c8718b72db10e006 [20/612] err.h: Convert error-pointer helpers to macros
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: hexagon-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102091603.OoAeWn9e-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102091603.OoAeWn9e-lkp@intel.com/

smatch warnings:
drivers/tty/serial/xilinx_uartps.c:1692 cdns_uart_probe() warn: missing error code 'rc'

vim +/rc +1692 drivers/tty/serial/xilinx_uartps.c

10a5315b47b09ea Michal Simek         2018-09-03  1674  
18cc7ac8a28e28c Michal Simek         2020-04-03  1675  		rc = uart_register_driver(&cdns_uart_uart_driver);
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1676  		if (rc < 0) {
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1677  			dev_err(&pdev->dev, "Failed to register driver\n");
72d68197281e2ad Michal Simek         2020-04-03  1678  			return rc;
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1679  		}
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1680  	}
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1681  
3816b2f886d0918 Nava kishore Manne   2016-09-15  1682  	match = of_match_node(cdns_uart_of_match, pdev->dev.of_node);
3816b2f886d0918 Nava kishore Manne   2016-09-15  1683  	if (match && match->data) {
3816b2f886d0918 Nava kishore Manne   2016-09-15  1684  		const struct cdns_platform_data *data = match->data;
3816b2f886d0918 Nava kishore Manne   2016-09-15  1685  
3816b2f886d0918 Nava kishore Manne   2016-09-15  1686  		cdns_uart_data->quirks = data->quirks;
3816b2f886d0918 Nava kishore Manne   2016-09-15  1687  	}
3816b2f886d0918 Nava kishore Manne   2016-09-15  1688  
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1689  	cdns_uart_data->pclk = devm_clk_get(&pdev->dev, "pclk");
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1690  	if (PTR_ERR(cdns_uart_data->pclk) == -EPROBE_DEFER) {
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1691  		rc = PTR_ERR(cdns_uart_data->pclk);
f694936c3b5a4c1 Rajan Vaja           2019-03-01 @1692  		goto err_out_unregister_driver;
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1693  	}
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1694  
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1695  	if (IS_ERR(cdns_uart_data->pclk)) {
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1696  		cdns_uart_data->pclk = devm_clk_get(&pdev->dev, "aper_clk");
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1697  		if (IS_ERR(cdns_uart_data->pclk)) {
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1698  			rc = PTR_ERR(cdns_uart_data->pclk);
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1699  			goto err_out_unregister_driver;
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1700  		}
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1701  		dev_err(&pdev->dev, "clock name 'aper_clk' is deprecated.\n");
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1702  	}
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1703  
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1704  	cdns_uart_data->uartclk = devm_clk_get(&pdev->dev, "uart_clk");
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1705  	if (PTR_ERR(cdns_uart_data->uartclk) == -EPROBE_DEFER) {
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1706  		rc = PTR_ERR(cdns_uart_data->uartclk);
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1707  		goto err_out_unregister_driver;
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1708  	}
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1709  
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1710  	if (IS_ERR(cdns_uart_data->uartclk)) {
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1711  		cdns_uart_data->uartclk = devm_clk_get(&pdev->dev, "ref_clk");
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1712  		if (IS_ERR(cdns_uart_data->uartclk)) {
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1713  			rc = PTR_ERR(cdns_uart_data->uartclk);
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1714  			goto err_out_unregister_driver;
82ca0d5487d4e14 Greg Kroah-Hartman   2018-12-06  1715  		}
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1716  		dev_err(&pdev->dev, "clock name 'ref_clk' is deprecated.\n");
f694936c3b5a4c1 Rajan Vaja           2019-03-01  1717  	}
2326669ccbd901d Josh Cartwright      2013-01-21  1718  
e3896be240780cc Manikanta Guntupalli 2024-04-25  1719  	cdns_uart_data->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
e3896be240780cc Manikanta Guntupalli 2024-04-25  1720  	if (IS_ERR(cdns_uart_data->rstc)) {
e3896be240780cc Manikanta Guntupalli 2024-04-25  1721  		rc = PTR_ERR(cdns_uart_data->rstc);
e3896be240780cc Manikanta Guntupalli 2024-04-25  1722  		dev_err_probe(&pdev->dev, rc, "Cannot get UART reset\n");
e3896be240780cc Manikanta Guntupalli 2024-04-25  1723  		goto err_out_unregister_driver;
e3896be240780cc Manikanta Guntupalli 2024-04-25  1724  	}
e3896be240780cc Manikanta Guntupalli 2024-04-25  1725  
ecfc5771ef0617d Shubhrajyoti Datta   2017-04-06  1726  	rc = clk_prepare_enable(cdns_uart_data->pclk);
30e1e28598c2674 Soren Brinkmann      2013-05-13  1727  	if (rc) {
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1728  		dev_err(&pdev->dev, "Unable to enable pclk clock.\n");
e4bbb5194ea3bc7 Michal Simek         2018-09-03  1729  		goto err_out_unregister_driver;
30e1e28598c2674 Soren Brinkmann      2013-05-13  1730  	}
ecfc5771ef0617d Shubhrajyoti Datta   2017-04-06  1731  	rc = clk_prepare_enable(cdns_uart_data->uartclk);
2326669ccbd901d Josh Cartwright      2013-01-21  1732  	if (rc) {
30e1e28598c2674 Soren Brinkmann      2013-05-13  1733  		dev_err(&pdev->dev, "Unable to enable device clock.\n");
d9bb3fb12685209 Soren Brinkmann      2014-04-04  1734  		goto err_out_clk_dis_pclk;
61ec9016988f5c0 John Linn            2011-04-30  1735  	}
61ec9016988f5c0 John Linn            2011-04-30  1736  
61ec9016988f5c0 John Linn            2011-04-30  1737  	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
30e1e28598c2674 Soren Brinkmann      2013-05-13  1738  	if (!res) {
30e1e28598c2674 Soren Brinkmann      2013-05-13  1739  		rc = -ENODEV;
30e1e28598c2674 Soren Brinkmann      2013-05-13  1740  		goto err_out_clk_disable;
30e1e28598c2674 Soren Brinkmann      2013-05-13  1741  	}
61ec9016988f5c0 John Linn            2011-04-30  1742  
5c90c07b98c0219 Michal Simek         2015-04-13  1743  	irq = platform_get_irq(pdev, 0);
2c2d01a9f724a88 Ruan Jinjie          2023-08-03  1744  	if (irq < 0) {
2c2d01a9f724a88 Ruan Jinjie          2023-08-03  1745  		rc = irq;
30e1e28598c2674 Soren Brinkmann      2013-05-13  1746  		goto err_out_clk_disable;
30e1e28598c2674 Soren Brinkmann      2013-05-13  1747  	}
61ec9016988f5c0 John Linn            2011-04-30  1748  

:::::: The code at line 1692 was first introduced by commit
:::::: f694936c3b5a4c140ded5b673555d95aedc866b9 tty: xilinx_uartps: Correct return value in probe

:::::: TO: Rajan Vaja <rajan.vaja@xilinx.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
