Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774656;
	b=u/twKi/kYs+YK2W1iVnyJ5ZLMWeZW3ZjHPnY8LzFS1O5cq33/qRr3MPaVeMSXyimkhRk
	 eExByqWIJWkhCKVibF5TN9yJcnZzGDaf7hInmrlopphgWhu5Z6PNGQKqtplGuCO8t7/IM
	 4rvpyYUySY/G+g3xWSMyhS2cLrOl24xmwvvCFARXADul8kOZ8gCKFV0jwzgb/fT5RKGvR
	 R5IcqI4EncNaCZNfUESin4I+GC+4HwMvsETN8fOXbLVZWnrSrDMLY17AH03zy98vmIbMo
	 rWlOI7PvONNq/L8AYYTFf0gn+wz6tNxhcRPwhCJ9/80LyjXeEF5Y6Hiv+rKRRX/31zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=rVsSA9zckXRV6mXaM1J1uJZ6e/F6/+PYawjOrvJEUSo=;
	b=v71FA8LHHOathLWhP2IY3SLpoyblu57pbOE3fhnSjpOgZe7X350i5KVwx4mE7jfkhz4M
	 y/3Hz/fZMj2bGQBshkRB1KDPgygTM1m8fLmggE5I8R8iuaw2dXSTpakztMmMlrmkLnERc
	 AStPu3TnpcmX5xR9IscaD9jaSBVp62Koi3BbYDrssOme+yiSVtXK4pL3I87SUyle3z87k
	 bhBAXAFsWh8gCAyTnXNze0E3SP9h7Wb85y4qtrDCH+I0MdOvu9njKUu8mQgEGqZ719kpK
	 Qd2AR6c1Rnm5h9bpAknVOmh84hxOT0AMZs7otesdXJKIK7Y1hQsCCrkSPHAly+VTa6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDn0dSGr;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EC2606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 03:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDn0dSGr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798774655; x=1830310655;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rVsSA9zckXRV6mXaM1J1uJZ6e/F6/+PYawjOrvJEUSo=;
  b=IDn0dSGrrxfKT39KHrkE2N2oKPnbH6zxoD1snGsQlOq4rGWiiigZKVmZ
   QYNph+omsfZgF6n7fH3eNdDahF9he/AP08bDH4Sgzb6lkBm7S2i+SJUcu
   sW+8BcI5jehlmQu+en6UVd+QMSEGdzTQPcG7gdc0Kgkf+yINTTKmz1vbB
   b8FLNSxFijdJUmJy/wdsJvEjEEmvJDtLiCBrdZbEZCa0MWnUfnkAjQN5O
   aEGgDpDi3ZAdqSMmQA3+1u+KaJqfw/mKJgf/Le5Lh+QRk50oqxc7RrRkd
   gDcBDfmQDQ6Gz2xCcrIFNQIEijkJX+cn5dJEFcCr260VFqd5hR7V92L9i
   A==;
X-CSE-ConnectionGUID: /+EyxSA4Teiaj9/rXoX9sQ==
X-CSE-MsgGUID: DSi96w+rTXKGz8gsvNicmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7685920"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7685920"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:37:34 -0800
X-CSE-ConnectionGUID: JK563+q4TLqf7uHJUP+/6A==
X-CSE-MsgGUID: cz8Ano1WR5+zgloO8Iyf6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21052938"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 19:37:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTSN-000000000mx-1lOP;
	Fri, 01 Jan 2027 03:37:31 +0000
Date: Fri, 1 Jan 2027 04:37:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 2/2] i2c: mux: Add NXP PCA9641 I2C bus master arbiter
 driver
Message-ID: <20270101043108.R9ZFfQgv-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231082253.1969712-3-shivprakash.gupta@nxp.com>
References: <20261231082253.1969712-3-shivprakash.gupta@nxp.com>
TO: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
TO: andi.shyti@kernel.org
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
TO: peda@lysator.liu.se
TO: linux-i2c@vger.kernel.org
TO: devicetree@vger.kernel.org
TO: linux-kernel@vger.kernel.org
CC: vikash.bansal@nxp.com
CC: priyanka.jain@nxp.com
CC: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

Hi Shiv,

kernel test robot noticed the following build warnings:

[auto build test WARNING on robh/for-next]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to andi-shyti/i2c/i2c-host]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shiv-Prakash-Gupta/dt-bindings-i2c-Add-NXP-PCA9641-I2C-bus-master-arbiter/20261231-135252
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261231082253.1969712-3-shivprakash.gupta%40nxp.com
patch subject: [PATCH v6 2/2] i2c: mux: Add NXP PCA9641 I2C bus master arbiter driver
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: hexagon-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101043108.R9ZFfQgv-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101043108.R9ZFfQgv-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/i2c/muxes/i2c-mux-pca9641.c:452:7-32: WARNING: Threaded IRQ with no primary handler requested without IRQF_ONESHOT (unless it is nested IRQ)

vim +452 drivers/i2c/muxes/i2c-mux-pca9641.c

62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  431  
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  432  static int pca9641_request_irq(struct pca9641 *data)
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  433  {
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  434  	struct i2c_client *client = data->client;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  435  	unsigned long flags = IRQF_ONESHOT;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  436  	unsigned int type;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  437  	int ret;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  438  
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  439  	if (client->irq <= 0)
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  440  		return 0;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  441  
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  442  	type = irq_get_trigger_type(client->irq);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  443  	if (type != IRQ_TYPE_LEVEL_LOW && type != IRQ_TYPE_EDGE_FALLING) {
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  444  		dev_warn(&client->dev, "Unsupported IRQ trigger, using polling\n");
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  445  		return 0;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  446  	}
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  447  
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  448  	data->irq_level = type == IRQ_TYPE_LEVEL_LOW;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  449  	if (data->irq_level)
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  450  		flags |= IRQF_NO_AUTOEN;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  451  	atomic_set(&data->irq_state, PCA9641_IDLE);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31 @452  	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  453  					pca9641_irq_thread, flags,
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  454  					dev_name(&client->dev), data);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  455  	if (ret) {
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  456  		atomic_set(&data->irq_state, PCA9641_POLL);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  457  		if (ret == -EPROBE_DEFER)
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  458  			return ret;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  459  		dev_warn(&client->dev, "Failed to request IRQ (%d), polling instead\n",
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  460  			 ret);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  461  	} else {
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  462  		data->irq_requested = true;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  463  		if (data->irq_level) {
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  464  			irq_set_status_flags(client->irq, IRQ_DISABLE_UNLAZY);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  465  			enable_irq(client->irq);
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  466  		}
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  467  	}
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  468  
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  469  	return 0;
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  470  }
62e876c9135dbd0 Shiv Prakash Gupta 2026-12-31  471  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
