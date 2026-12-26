Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317513;
	b=DVr3lhvCF0FteYk7H9TApQFC+NsqCG0AKqna+eeWXv9u1vhb3I2T5GIsWF9qjOL9vJYU
	 /RZXb7Kt93TdpXsda7+NlqhsPraJ9zMfhfgRMYeFwZBFSGO1Z3DK/6M0MKOypS/KdGcXC
	 alDesK8jnIWwRJw6MCwwyQTQOljXOjkVmdhg4wUJIdVshOL5AqH85M0YBOEIY/FZAbqUC
	 0J/75BmaglrwKcSdSGrYyDXNKoOUOKwYYgsQ7D88FOSzSdpiWwERTMLkvWccTZy6aaDlZ
	 1jchAcSPCCE/eXpUzJzE3H1i9CiYiSl6tKYne/1jI79yvEdHuyEQJ3j5aLG9JlJuYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=I+2a27PjOVmjFkHNlwnjTIEJl00n1LzdcP5M58QrWuI=;
	b=mKb3ef1art7HFJgmDKa66d0dX0AfkjSFH17BfPS4X+fDd0D0yszCTMVulKwq5+58u6mc
	 IR4+aUBlm0SdqAPKoD2oXvk8INgN3bM90f7DJU/onXaEn06WP4W/BHtjQRvNUcGT+V06H
	 8J5HTqM7cpaBk9ZZea5zWALAJ1KPUG8OG+N9BmqmfiMVCDgYtBzzuck5S1WwYysebkJnH
	 z7rmSBihh6BUYyRAbMRb/l78OOr6Q3TJJTQtc/KKhbkpuC+FVrE2KCsd/mCNPe732rfh3
	 MZlO0FTmL3uWX/A+ibnWCqQPDrzkg0DDLKa0QbMU0RSsGV4decxdn5PMxHXTVQjt4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z3KmuF99;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D1E606A321
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 20:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D1E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z3KmuF99
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798317511; x=1829853511;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=I+2a27PjOVmjFkHNlwnjTIEJl00n1LzdcP5M58QrWuI=;
  b=Z3KmuF99xPO3/b6jW20qMkbl3wFXDc2W4Ar0pyUgWzmFj55qz1z+Khfe
   FNEPKzhjPtjU2paT8Aniamaql3D2RVz4s+C0JpSTpGHUgb/c17/Q54ejC
   /w7IdwQ0aQ7+EFCgSk7JD/oyPydK2Bzuu+yN+xcMqx6dcmHrbTjj9jW2S
   td8FUrVnB67TOLLO9SiKKc2zNwHyBL9GU3N6vEBkIdxDRFY225RQ41VCM
   qt9XNEfcz75EYBqPRwq7RR9lp1sl8/Y4ZIgrsCGyGL/InY9Z0OgJzvQo/
   26yaml2x03G6IVsApgRrilDR8ESUUuGKrncq+EC1HS/FVmOmW+hn6XIpg
   Q==;
X-CSE-ConnectionGUID: TwFSYwhURrmkNzcbmMkOoQ==
X-CSE-MsgGUID: KrLbsaSDTQOXkMFJvCaA+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7358267"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7358267"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 12:38:30 -0800
X-CSE-ConnectionGUID: Lo0N4j/CSe6fNwK4pmnRvQ==
X-CSE-MsgGUID: fMzUb6bSQ561Ltw+8Zk7UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="20630848"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 26 Dec 2026 12:38:29 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhYX5-0000000034t-1Sj5;
	Sat, 26 Dec 2026 20:38:27 +0000
Date: Sat, 26 Dec 2026 21:38:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v5] platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN
 via hwmon
Message-ID: <20261226213414.cTX0w7YH-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261221-b4-tuxi-v5-1-ae4acc714825@tuxedocomputers.com>
References: <20261221-b4-tuxi-v5-1-ae4acc714825@tuxedocomputers.com>
TO: Aaron Erhardt <aer@tuxedocomputers.com>
TO: Werner Sembach <wse@tuxedocomputers.com>
TO: Hans de Goede <hansg@kernel.org>
TO: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
TO: Guenter Roeck <linux@roeck-us.net>
TO: Jonathan Corbet <corbet@lwn.net>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: Randy Dunlap <rdunlap@infradead.org>
TO: Aaron Erhardt <aer@tuxedocomputers.com>
CC: linux-kernel@vger.kernel.org
CC: platform-driver-x86@vger.kernel.org
CC: linux-hwmon@vger.kernel.org
CC: linux-doc@vger.kernel.org

Hi Aaron,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 64d0b2eb8742862beb59c400a33fafcf924f1165]

url:    https://github.com/intel-lab-lkp/linux/commits/Aaron-Erhardt/platform-x86-tuxedo-Implement-TUXEDO-TUXI-ACPI-TFAN-via-hwmon/20261221-134441
base:   64d0b2eb8742862beb59c400a33fafcf924f1165
patch link:    https://lore.kernel.org/r/20261221-b4-tuxi-v5-1-ae4acc714825%40tuxedocomputers.com
patch subject: [PATCH v5] platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN via hwmon
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: x86_64-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226213414.cTX0w7YH-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261226213414.cTX0w7YH-lkp@intel.com/

smatch warnings:
drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c:659 tuxi_hwmon_init() error: buffer overflow 'tuxi_fan_type_labels' 3 <= 8

vim +/tuxi_fan_type_labels +659 drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c

b721b2af978613 Aaron Erhardt 2026-12-21  621  
b721b2af978613 Aaron Erhardt 2026-12-21  622  static int tuxi_hwmon_init(struct platform_device *pdev)
b721b2af978613 Aaron Erhardt 2026-12-21  623  {
b721b2af978613 Aaron Erhardt 2026-12-21  624  	struct tuxi_drv_data *data;
b721b2af978613 Aaron Erhardt 2026-12-21  625  	int i, ret;
b721b2af978613 Aaron Erhardt 2026-12-21  626  	long long retval;
b721b2af978613 Aaron Erhardt 2026-12-21  627  
b721b2af978613 Aaron Erhardt 2026-12-21  628  	data = platform_get_drvdata(pdev);
b721b2af978613 Aaron Erhardt 2026-12-21  629  
b721b2af978613 Aaron Erhardt 2026-12-21  630  	/*
b721b2af978613 Aaron Erhardt 2026-12-21  631  	 * The first version of TUXI TFAN didn't have the GTMP method
b721b2af978613 Aaron Erhardt 2026-12-21  632  	 * which is integral to this driver. So probe for existence and
b721b2af978613 Aaron Erhardt 2026-12-21  633  	 * abort otherwise.
b721b2af978613 Aaron Erhardt 2026-12-21  634  	 *
b721b2af978613 Aaron Erhardt 2026-12-21  635  	 * The GSPD method is also missing in that version, but both were
b721b2af978613 Aaron Erhardt 2026-12-21  636  	 * added in the same version so it doesn't have to be probed separately.
b721b2af978613 Aaron Erhardt 2026-12-21  637  	 */
b721b2af978613 Aaron Erhardt 2026-12-21  638  	if (!acpi_has_method(data->tfan_handle, TUXI_TFAN_METHOD_GET_FAN_TEMP))
b721b2af978613 Aaron Erhardt 2026-12-21  639  		return -ENODEV;
b721b2af978613 Aaron Erhardt 2026-12-21  640  
b721b2af978613 Aaron Erhardt 2026-12-21  641  	/* Check fan count. Quit if no or too many fans exist. */
b721b2af978613 Aaron Erhardt 2026-12-21  642  	ret = tuxi_eval_get(data, TUXI_TFAN_METHOD_GET_FAN_COUNT, &retval);
b721b2af978613 Aaron Erhardt 2026-12-21  643  	if (ret || retval <= 0 || retval > TUXI_MAX_FAN_COUNT)
b721b2af978613 Aaron Erhardt 2026-12-21  644  		return -ENODEV;
b721b2af978613 Aaron Erhardt 2026-12-21  645  
b721b2af978613 Aaron Erhardt 2026-12-21  646  	data->fan_count = retval;
b721b2af978613 Aaron Erhardt 2026-12-21  647  
b721b2af978613 Aaron Erhardt 2026-12-21  648  	/* Default to auto */
b721b2af978613 Aaron Erhardt 2026-12-21  649  	ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, TUXI_TFAN_FAN_MODE_AUTO);
b721b2af978613 Aaron Erhardt 2026-12-21  650  	if (ret)
b721b2af978613 Aaron Erhardt 2026-12-21  651  		return -ENODEV;
b721b2af978613 Aaron Erhardt 2026-12-21  652  
b721b2af978613 Aaron Erhardt 2026-12-21  653  	for (i = 0; i < data->fan_count; ++i) {
b721b2af978613 Aaron Erhardt 2026-12-21  654  		ret = tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TYPE, i, &retval);
b721b2af978613 Aaron Erhardt 2026-12-21  655  		if (ret)
b721b2af978613 Aaron Erhardt 2026-12-21  656  			return ret;
b721b2af978613 Aaron Erhardt 2026-12-21  657  		if (!in_range(retval, 0, ARRAY_SIZE(tuxi_fan_type_labels)))
b721b2af978613 Aaron Erhardt 2026-12-21  658  			return -ENODEV;
b721b2af978613 Aaron Erhardt 2026-12-21 @659  		data->fan_types[i] = tuxi_fan_type_labels[retval];
b721b2af978613 Aaron Erhardt 2026-12-21  660  	}
b721b2af978613 Aaron Erhardt 2026-12-21  661  
b721b2af978613 Aaron Erhardt 2026-12-21  662  	/*
b721b2af978613 Aaron Erhardt 2026-12-21  663  	 * Take care of serializing the shutdown order. This is particularly
b721b2af978613 Aaron Erhardt 2026-12-21  664  	 * difficult because of the dependencies during init and shutdown.
b721b2af978613 Aaron Erhardt 2026-12-21  665  	 * The shutdown order is:
b721b2af978613 Aaron Erhardt 2026-12-21  666  	 * 1. Set the atomic teardown_active flag and enable auto
b721b2af978613 Aaron Erhardt 2026-12-21  667  	 *    mode. This will prevent the safeguard and hwmon_writes from
b721b2af978613 Aaron Erhardt 2026-12-21  668  	 *    writing to the TUXI interface while the shutdown procedure is
b721b2af978613 Aaron Erhardt 2026-12-21  669  	 *    running.
b721b2af978613 Aaron Erhardt 2026-12-21  670  	 * 2. Set the device to auto mode.
b721b2af978613 Aaron Erhardt 2026-12-21  671  	 * 3. Cancel safeguard.
b721b2af978613 Aaron Erhardt 2026-12-21  672  	 * 4. Remove HWMON device.
b721b2af978613 Aaron Erhardt 2026-12-21  673  	 *
b721b2af978613 Aaron Erhardt 2026-12-21  674  	 * The teardown_active flag is needed so that hwmon doesn't re-enable
b721b2af978613 Aaron Erhardt 2026-12-21  675  	 * manual mode before being removed and for the safeguard to not
b721b2af978613 Aaron Erhardt 2026-12-21  676  	 * access a removed HWMON device.
b721b2af978613 Aaron Erhardt 2026-12-21  677  	 * Be careful adjusting this because it's easy to add rare race conditions.
b721b2af978613 Aaron Erhardt 2026-12-21  678  	 */
b721b2af978613 Aaron Erhardt 2026-12-21  679  	INIT_DELAYED_WORK(&data->sg_work, tuxi_sg_periodic_work);
b721b2af978613 Aaron Erhardt 2026-12-21  680  
b721b2af978613 Aaron Erhardt 2026-12-21  681  	data->hwm_dev = devm_hwmon_device_register_with_info(&pdev->dev, "tuxedo_nbxx_acpi_tuxi",
b721b2af978613 Aaron Erhardt 2026-12-21  682  							     data, &tuxi_hwminfo, NULL);
b721b2af978613 Aaron Erhardt 2026-12-21  683  
b721b2af978613 Aaron Erhardt 2026-12-21  684  	if (IS_ERR(data->hwm_dev))
b721b2af978613 Aaron Erhardt 2026-12-21  685  		return PTR_ERR(data->hwm_dev);
b721b2af978613 Aaron Erhardt 2026-12-21  686  
b721b2af978613 Aaron Erhardt 2026-12-21  687  	return devm_add_action_or_reset(&pdev->dev, tuxi_start_teardown, data);
b721b2af978613 Aaron Erhardt 2026-12-21  688  }
b721b2af978613 Aaron Erhardt 2026-12-21  689  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
