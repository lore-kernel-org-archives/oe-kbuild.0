Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574288;
	b=4OBDtoJ9haS0mMJEznS2a3myvEQ5m1wGdwWudKVv80ap8zxhqCHWjJ7fDjg9NVnz5tLY
	 3LAKGDnm7vma9CYlp1CCKJAUgh1z/ZE1JwGjrpSpTMIzwf7fR62gzxj3CWpbreOy4ep9y
	 O3C2bL8IW6W5eCmnFUOIdyoIGQbvc5PruBDlw6uPLS4tWzWOjIaP+Qtr9vtwo6DdkNubY
	 Ne7ImOAcDKjJu7aQ376NIQt0WMKyZbPDnomwSkdV8MK6E645cYwoMXitd4YtN//fb9rew
	 5a2eyF7/RSgWXwPPxfbIvGQlBYSU321GwM7f/yxunMVxA4HrmLZCvvbtzqPZiZDfdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574288;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=D5vMIWqKio1AtAHjBDOX7SBG7YUrpnM8NqZslFbr6Ww=;
	b=W9oduckwPvlzvIHI+Kwuam7OvNQeQbErWS2W2K4fMHGzpvb9R3WQ/N9wTTFQ2dgT28kv
	 yxqDuEoA2QOrDhgTRVsWTbDljn3NeQOLbGo6wxv7trCU9aWKnMW/vgknziQAq+Whr7+n8
	 aUEKS6KFO02rjBQGrycTtat+D+NbLbY4T+JLq5NjAHkpTiDd4zG6BRSZz5PEjvS2bt5yo
	 TDxN+LQoLaKm/YEgMwctdD/qSKoxF5tETRfzDHaUS2/EGY6UnvKR7mXlIZEgXhobc+MAj
	 XIGtJLltCp+N+bMjhvUKH7RNvxnQWnYcKSXurdo+0jRsMQIm4n4r5q2KHgdwxFiO4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c/49FXiK";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24C3606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 19:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/49FXiK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798574288; x=1830110288;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=jJLfNx0pH1ZZSjQZD8EU6n8zduYQ3aDKm+LwPlxEvyc=;
  b=c/49FXiKQAwEvnPF4GqPQ5l/LaLnBnQG6kI92AsRNSvWOZLQN7O0yRKp
   f1hVBLxr6YZXUORAtTOy4h2samGbDWgSp23yrFSOJoi6LmFFHpF/bbBbg
   dZI0TByxzFpVhTfZqW1ldVoylDBZlDzVnSz8+NiYVr6pbSiNeFMbpPjts
   fHTBSSmb5bIREMojzAoLt5oLlwgrsKt/oMQPECkoyhiVj8IrMDAIzT3Ha
   JfA+n2sRjDX7SUVQJzO0tJ1KLZdkFyQCNxZANNE0MiQLjbanTsCgfs5zu
   ntSsxk2He0hP51yvfUFUJJNZoFYOW11Pm9QlOIYHCqY9wnIwWnIwBpDh3
   Q==;
X-CSE-ConnectionGUID: HERb4nZuSPGinkK2WRhmVg==
X-CSE-MsgGUID: j9jrz+YlTGCYrCpWhstIlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="397827"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="397827"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:58:07 -0800
X-CSE-ConnectionGUID: Zp8le86yT4SSQKmKFWHJfg==
X-CSE-MsgGUID: E2BGhWIBToKHb0jeqYtNLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17336839"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 11:58:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidKd-000000004KR-3E8Z;
	Tue, 29 Dec 2026 19:58:03 +0000
Date: Tue, 29 Dec 2026 20:57:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <20261229205036.ASqn0w8I-lkp@intel.com>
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
In-Reply-To: <20261229002024.733512-2-danilabutsuk@yandex.ru>
References: <20261229002024.733512-2-danilabutsuk@yandex.ru>
TO: Butsuk Danila <danilabutsuk@yandex.ru>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Rasmus Villemoes <linux@rasmusvillemoes.dk>
CC: linux-kernel@vger.kernel.org
CC: Butsuk Danila <vacuum.infinitum@gmail.com>

Hi Butsuk,

kernel test robot noticed the following build warnings:

[auto build test WARNING on akpm-mm/mm-everything]
[also build test WARNING on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Butsuk-Danila/container_of-expand-ptr-once-and-preserve-const-in-container_of_const/20261229-072023
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261229002024.733512-2-danilabutsuk%40yandex.ru
patch subject: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: arc-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229205036.ASqn0w8I-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229205036.ASqn0w8I-lkp@intel.com/

smatch warnings:
drivers/net/phy/phy_device.c:296 mdio_bus_phy_may_suspend() warn: variable dereferenced before check 'drv' (see line 293)

vim +/drv +296 drivers/net/phy/phy_device.c

fc75ea20ffb4526 Vladimir Oltean       2025-04-07  289  
bc87922ff59d364 Andrew Lunn           2016-01-06  290  static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
bc87922ff59d364 Andrew Lunn           2016-01-06  291  {
301de697d869be6 Vladimir Oltean       2021-09-14  292  	struct device_driver *drv = phydev->mdio.dev.driver;
301de697d869be6 Vladimir Oltean       2021-09-14 @293  	struct phy_driver *phydrv = to_phy_driver(drv);
bc87922ff59d364 Andrew Lunn           2016-01-06  294  	struct net_device *netdev = phydev->attached_dev;
bc87922ff59d364 Andrew Lunn           2016-01-06  295  
301de697d869be6 Vladimir Oltean       2021-09-14 @296  	if (!drv || !phydrv->suspend)
bc87922ff59d364 Andrew Lunn           2016-01-06  297  		return false;
bc87922ff59d364 Andrew Lunn           2016-01-06  298  
4f534b7f0c8d2a9 Youwan Wang           2024-07-31  299  	/* If the PHY on the mido bus is not attached but has WOL enabled
4f534b7f0c8d2a9 Youwan Wang           2024-07-31  300  	 * we cannot suspend the PHY.
4f534b7f0c8d2a9 Youwan Wang           2024-07-31  301  	 */
b344bfacf1de2dd Russell King (Oracle  2025-10-23  302) 	if (!netdev && phy_may_wakeup(phydev))
4f534b7f0c8d2a9 Youwan Wang           2024-07-31  303  		return false;
4f534b7f0c8d2a9 Youwan Wang           2024-07-31  304  
bc87922ff59d364 Andrew Lunn           2016-01-06  305  	/* PHY not attached? May suspend if the PHY has not already been
bc87922ff59d364 Andrew Lunn           2016-01-06  306  	 * suspended as part of a prior call to phy_disconnect() ->
bc87922ff59d364 Andrew Lunn           2016-01-06  307  	 * phy_detach() -> phy_suspend() because the parent netdev might be the
bc87922ff59d364 Andrew Lunn           2016-01-06  308  	 * MDIO bus driver and clock gated at this point.
bc87922ff59d364 Andrew Lunn           2016-01-06  309  	 */
bc87922ff59d364 Andrew Lunn           2016-01-06  310  	if (!netdev)
503ba7c6961034f Florian Fainelli      2020-02-20  311  		goto out;
bc87922ff59d364 Andrew Lunn           2016-01-06  312  
3ebbd9f6de7ec6d Edward Cree           2024-06-27  313  	if (netdev->ethtool->wol_enabled)
93f41e67dc8ff0f Heiner Kallweit       2018-09-24  314  		return false;
93f41e67dc8ff0f Heiner Kallweit       2018-09-24  315  
93f41e67dc8ff0f Heiner Kallweit       2018-09-24  316  	/* As long as not all affected network drivers support the
93f41e67dc8ff0f Heiner Kallweit       2018-09-24  317  	 * wol_enabled flag, let's check for hints that WoL is enabled.
93f41e67dc8ff0f Heiner Kallweit       2018-09-24  318  	 * Don't suspend PHY if the attached netdev parent may wake up.
bc87922ff59d364 Andrew Lunn           2016-01-06  319  	 * The parent may point to a PCI device, as in tg3 driver.
bc87922ff59d364 Andrew Lunn           2016-01-06  320  	 */
bc87922ff59d364 Andrew Lunn           2016-01-06  321  	if (netdev->dev.parent && device_may_wakeup(netdev->dev.parent))
bc87922ff59d364 Andrew Lunn           2016-01-06  322  		return false;
bc87922ff59d364 Andrew Lunn           2016-01-06  323  
bc87922ff59d364 Andrew Lunn           2016-01-06  324  	/* Also don't suspend PHY if the netdev itself may wakeup. This
bc87922ff59d364 Andrew Lunn           2016-01-06  325  	 * is the case for devices w/o underlaying pwr. mgmt. aware bus,
bc87922ff59d364 Andrew Lunn           2016-01-06  326  	 * e.g. SoC devices.
bc87922ff59d364 Andrew Lunn           2016-01-06  327  	 */
bc87922ff59d364 Andrew Lunn           2016-01-06  328  	if (device_may_wakeup(&netdev->dev))
bc87922ff59d364 Andrew Lunn           2016-01-06  329  		return false;
bc87922ff59d364 Andrew Lunn           2016-01-06  330  
503ba7c6961034f Florian Fainelli      2020-02-20  331  out:
503ba7c6961034f Florian Fainelli      2020-02-20  332  	return !phydev->suspended;
bc87922ff59d364 Andrew Lunn           2016-01-06  333  }
bc87922ff59d364 Andrew Lunn           2016-01-06  334  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
