Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900614;
	b=x/bf0cBt7jRMa3RQ+c0aeFeeFfeRTuh6tMHjifvSV9omR0nYgqe+dXXUcdrv2xMgZ5iU
	 PX1XQKswjm7VBAyqGV3y4JtIWC/g2Hbc78B1Gw7auok9XUczi+d3APjCcqzGweJ6XTEAF
	 IhZHNjT0ky0peaX8W6/oBhTI3Ksa10qtasRGzm4a0OxMRRY96uigdb5VlNd8UVuonqHwI
	 eWJ+FMqSGbemQkXyRpfPfAjDwDYYQ0nR8UIQSbsZNsVriIYxzbiYE7cbyZ28aUsTfftBV
	 a3UVZAyYH3LzZ9lHMvtrvQkS7OSRWPcn4U7S7TaHS9rXk5xFSoxVvzqvJgGGAo9IDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900614;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sTQbTHRJgy4xN2GqempZuUUGGuLcHQh/8OLxdkRYNnE=;
	b=N/5A0zizxs2o4htMexKhAttgOrsIG29P8mAAv+MfZndoHbuUp1T1ZMkwvQIQ7aRx00J0
	 Abuh3KJO17WxvmOx3bOEGnKPZDBydMHkF04JI/EU/TyEExfmmNpeDiNbjq8FDhLF6DHCk
	 +xhqIWdxUU84PI9x/XytH5fCu33FF8FvwW6sK5cPtw5vMCn27QS+wEQp9PNRwefxtlgHg
	 hi/FXoRCUHpPZP3wKXiEU0xL0QNNx3iyq7OrtOQMNtns9CnYSOnhShNkdZfrcW7Bl4B5W
	 vVKZvRg7d91gfHZCzZqnVQpbRvrq/kWadDCXfDdeA6qZ+m108Wgqnx9wbUR0vjaM/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XhBJNL/Z";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A9A606A321
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 21:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A9A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XhBJNL/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795900613; x=1827436613;
  h=date:from:to:cc:subject:message-id;
  bh=TQxPOOJRkB7gn1Mn98K4N1DYBx/t07NlyJBOTHxJ+mU=;
  b=XhBJNL/ZFfqEBVCBBdKAIGHIUX6RFkX82HO5dwW6IGvcHN4Nmknpd3o0
   LETJJ+PIecKeh6KrG2m2VWkYqMAOkgJOa4rCRx52NKdxkQ/ZnpMKHBzCb
   bRuSX/3IyNgN7teHl00uzgEA/4z8LYpNj4ASsereW5uHBJaH7cdSAwEtZ
   7hnKbisQsmib00sicYVNmmMyK0ZmJJsP93bi7wk58bMDzKhIDp5ab05Tu
   KF0RYcwKUDF0hrQUuOn+q2qgapMpdXG20IadCjOpsFHx1IxiqDFi4dvio
   R2I88/eL7EtOm4C1grWs6zs1VRR+YcgV6hFKMCzlYx4AAoS1qPD4zxNX3
   g==;
X-CSE-ConnectionGUID: tBMU5fduT0SrS0+skjAHpw==
X-CSE-MsgGUID: +rMlCZ7XSjKOSqP/WEHJuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4675837"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4675837"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 13:16:52 -0800
X-CSE-ConnectionGUID: 8EJaGR6GTPaga4L+FNA50Q==
X-CSE-MsgGUID: 7/WYF+7mToG0TuMkMJYrVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12610953"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 28 Nov 2026 13:16:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXPmr-000000000mY-1r8x;
	Sat, 28 Nov 2026 21:16:49 +0000
Date: Sat, 28 Nov 2026 22:16:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [groeck-staging:hwmon-next 233/233]
 drivers/hwmon/nct6683.c:1551 store_pwm_auto_channels_temp() error: buffer
 overflow 'data->temp_index' 32 <= 32 user_rl='1-32'
Message-ID: <20261128220744.qd2YctQx-lkp@intel.com>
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
CC: Guenter Roeck <linux@roeck-us.net>
TO: Tomasz Bojanowski <tomasz@bojanowski.me>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-next
head:   8d0f79f49fb10c9f07fee6720551113272a1812b
commit: 8d0f79f49fb10c9f07fee6720551113272a1812b [233/233] hwmon: (nct6683) Make pwmN_auto_channels_temp of NCT6687D-R writable
:::::: branch date: 4 hours ago
:::::: commit date: 4 hours ago
config: arm-randconfig-2200-20261128 (https://download.01.org/0day-ci/archive/20261128/20261128220744.qd2YctQx-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261128220744.qd2YctQx-lkp@intel.com/

New smatch warnings:
drivers/hwmon/nct6683.c:1551 store_pwm_auto_channels_temp() error: buffer overflow 'data->temp_index' 32 <= 32 user_rl='1-32'
drivers/hwmon/nct6683.c:1551 store_pwm_auto_channels_temp() error: buffer overflow 'data->temp_index' 32 <= 32 user_rl='1-32'

Old smatch warnings:
drivers/hwmon/nct6683.c:639 nct6683_pwm_reg() warn: signedness bug returning '(-2147483296)'
drivers/hwmon/nct6683.c:978 nct6683_cmd_reg() warn: signedness bug returning '(-2147481048)'
drivers/hwmon/nct6683.c:983 nct6687dr_curve_mode_reg() warn: signedness bug returning '(-2147481080)'

vim +1551 drivers/hwmon/nct6683.c

8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1528  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1529  /*
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1530   * Select the temperature used by a fan curve. The previous temperature
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1531   * source is restored if that fails while the EC responds.
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1532   */
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1533  static ssize_t
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1534  store_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1535  			     const char *buf, size_t count)
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1536  {
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1537  	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1538  	struct nct6683_data *data = dev_get_drvdata(dev);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1539  	int ch = sattr->index;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1540  	unsigned long val;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1541  	u32 old, src;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1542  	int err;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1543  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1544  	err = kstrtoul(buf, 10, &val);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1545  	if (err)
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1546  		return err;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1547  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1548  	/* Exactly one temperature which can be selected */
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1549  	if (!is_power_of_2(val) || __ffs(val) >= data->temp_num)
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1550  		return -EINVAL;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17 @1551  	src = BIT(data->temp_index[__ffs(val)]);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1552  	if (nct6687dr_src_temp(data, src) < 0)
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1553  		return -EINVAL;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1554  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1555  	mutex_lock(&data->update_lock);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1556  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1557  	/* Do not touch a source which could not be selected again */
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1558  	old = nct6687dr_src_read(data, ch);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1559  	if (nct6687dr_src_temp(data, old) < 0) {
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1560  		err = -EBUSY;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1561  		goto unlock;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1562  	}
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1563  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1564  	err = nct6687dr_src_apply(data, ch, src);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1565  	if (err) {
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1566  		/* The EC does not respond, so do not try the old source */
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1567  		if (err == -ETIMEDOUT)
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1568  			goto unlock;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1569  		if (nct6687dr_src_apply(data, ch, old))
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1570  			dev_err(dev, "Temperature source of pwm%d in unknown state\n",
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1571  				ch + 1);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1572  		goto unlock;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1573  	}
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1574  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1575  	data->src_set |= BIT(ch);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1576  	data->src[ch] = src;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1577  unlock:
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1578  	mutex_unlock(&data->update_lock);
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1579  
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1580  	return err ? err : count;
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1581  }
8d0f79f49fb10c Tomasz Bojanowski 2026-11-17  1582  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
