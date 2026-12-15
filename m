Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295585;
	b=GVWoVhOJaD44/S3DO7qEM/970aI/5RekRYWaIuzo2dm0Sdsgs188qj67zAoRS6vr56zB
	 CxTw0PMRB1MoTGmqLp+Pjm4CLe2GaLDdR5V7F9HRu01Asf1lS71bKkm0BgIaCHbhaetjm
	 Pkeig950fBPG6+7okhK98VQyulxP8U9d0GGWJgkHM7f4yAAkU55ynao5Rvacbx8dcq4vO
	 NEIZQLXS0s78HxXNazgkl5lQKU41xjupb8i2ApvT9hDzuYgL1skMDBqO9A75FsnhLmfai
	 vpOpx99wDLKVV1FaJowCnpjfvyuDR7oJ5qQlREY3LgKb9bwamU7XcXzIpnG7cUEus0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CuDdmwFudTyAU6F5Izdwpmfb73TY01UvRLA+ydvAdN4=;
	b=Q0u9IIXBdAS93v2MO3qJzGMWVzv0ygbX8+U3U4YrTX83iw7hjiatXADJbzuEP5LTtOgT
	 ViO3CpH1lFFVF7oZP4dmsBRUCGjJsEs08krliWnmt6s672x8Osxx0BV5MP0WneSA1RodV
	 tmkcBLayJ365+dRP+VKf667m6T3uyoreeShA3cmII0NNYpE+D+99Mvmbs0uENiEsmVOhx
	 htdDh7yx7Id9ZkexzRtaBYJ+cTpNpqGpfwXJgWKrWqWT+KwlAfbdwqYDBMDdLSrliyfOg
	 oBcQJELyvKfQb0hvOo3Y+lvtNRyzCsgbDoI7/Mtd3GlKz7eD3Ou1tWiqSCNxsqGq8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaW6pelZ;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E50606A33B
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 00:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E50606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaW6pelZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797295583; x=1828831583;
  h=date:from:to:cc:subject:message-id;
  bh=CuDdmwFudTyAU6F5Izdwpmfb73TY01UvRLA+ydvAdN4=;
  b=XaW6pelZ9YKzhf+c4CmpR1mJglhV4rYn9rCwtVddJ31q5RbQ6mE9x/fp
   deFpQPHZLOacgClPo0JBHA6lNcpCLygDIVk4NYNwgfOkcKGJJgB6+01a4
   8G4QPP70cuJ1Wsj1YDVDqvrQLAytI+wd4T6Ce8zRH/e7JXJ1UQYdoFcHV
   bkELK67xEQbgzz5L6eHsh/t4lsAMWsYZhPSA5nwBFRl82wY9SO9Zsobfa
   EMdOZ0yGL+dRbjQzjkub20GtaMvgFGKfu0TdS/aKvVefu+1QwO8evIWTo
   lPI1Qda2xwtEZTryZI3tbrWbRfjHf55K0qqvE17gUeTQ5HI96ORNTpTvm
   A==;
X-CSE-ConnectionGUID: 8An0qAgBRle90y0dqDS7jw==
X-CSE-MsgGUID: sXybGAToQ2m533lHWlmdVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6285865"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6285865"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:46:22 -0800
X-CSE-ConnectionGUID: hKsUarfIQh+8424mukmW6w==
X-CSE-MsgGUID: RS12eZYMRbWwbDGUaLnpBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16614460"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 16:46:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdGgN-0000000031x-070a;
	Tue, 15 Dec 2026 00:46:19 +0000
Date: Tue, 15 Dec 2026 01:45:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [hid:for-7.4/upstream-fixes 66/85]
 drivers/hid/hid-sensor-hub.c:397 sensor_hub_input_attr_get_raw_value() error:
 we previously assumed 'raw_data' could be null (see line 394)
Message-ID: <20261215013702.2bEBEbmu-lkp@intel.com>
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
CC: linux-input@vger.kernel.org
TO: Lee Jones <lee@kernel.org>
CC: Jiri Kosina <jikos@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git for-7.4/upstream-fixes
head:   ef8cb92017fa37aa882a1f02394b8b2e88a5ac4a
commit: 82092cef6d8bf82cf4038132a87dff931b13a151 [66/85] HID: sensor-hub: Serialise synchronous read teardown under data->lock
:::::: branch date: 3 hours ago
:::::: commit date: 4 hours ago
config: m68k-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261215/20261215013702.2bEBEbmu-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215013702.2bEBEbmu-lkp@intel.com/

smatch warnings:
drivers/hid/hid-sensor-hub.c:397 sensor_hub_input_attr_get_raw_value() error: we previously assumed 'raw_data' could be null (see line 394)

vim +/raw_data +397 drivers/hid/hid-sensor-hub.c

401ca24fb34aee0 srinivas pandruvada 2012-09-05  355  
401ca24fb34aee0 srinivas pandruvada 2012-09-05  356  int sensor_hub_input_attr_get_raw_value(struct hid_sensor_hub_device *hsdev,
401ca24fb34aee0 srinivas pandruvada 2012-09-05  357  					u32 usage_id,
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  358  					u32 attr_usage_id, u32 report_id,
0145b50566e7de5 Hans de Goede       2018-10-31  359  					enum sensor_hub_read_flags flag,
0145b50566e7de5 Hans de Goede       2018-10-31  360  					bool is_signed)
401ca24fb34aee0 srinivas pandruvada 2012-09-05  361  {
401ca24fb34aee0 srinivas pandruvada 2012-09-05  362  	struct sensor_hub_data *data = hid_get_drvdata(hsdev->hdev);
401ca24fb34aee0 srinivas pandruvada 2012-09-05  363  	unsigned long flags;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  364  	struct hid_report *report;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  365  	int ret_val = 0;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  366  
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  367  	report = sensor_hub_report(report_id, hsdev->hdev,
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  368  				   HID_INPUT_REPORT);
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  369  	if (!report)
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  370  		return -EINVAL;
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  371  
2d94e5224e81c58 Srinivas Pandruvada 2015-05-07  372  	mutex_lock(hsdev->mutex_ptr);
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  373  	if (flag == SENSOR_HUB_SYNC) {
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  374  		memset(&hsdev->pending, 0, sizeof(hsdev->pending));
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  375  		init_completion(&hsdev->pending.ready);
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  376  		hsdev->pending.usage_id = usage_id;
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  377  		hsdev->pending.attr_usage_id = attr_usage_id;
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  378  		hsdev->pending.raw_size = 0;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  379  
401ca24fb34aee0 srinivas pandruvada 2012-09-05  380  		spin_lock_irqsave(&data->lock, flags);
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  381  		hsdev->pending.status = true;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  382  		spin_unlock_irqrestore(&data->lock, flags);
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  383  	}
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  384  	mutex_lock(&data->mutex);
d881427253da011 Benjamin Tissoires  2013-02-25  385  	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  386  	mutex_unlock(&data->mutex);
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  387  	if (flag == SENSOR_HUB_SYNC) {
82092cef6d8bf82 Lee Jones           2026-12-10  388  		u8 *raw_data;
82092cef6d8bf82 Lee Jones           2026-12-10  389  
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  390  		wait_for_completion_interruptible_timeout(
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  391  						&hsdev->pending.ready, HZ*5);
82092cef6d8bf82 Lee Jones           2026-12-10  392  		spin_lock_irqsave(&data->lock, flags);
82092cef6d8bf82 Lee Jones           2026-12-10  393  		raw_data = hsdev->pending.raw_data;
82092cef6d8bf82 Lee Jones           2026-12-10 @394  		switch (raw_data ? hsdev->pending.raw_size : 0) {
401ca24fb34aee0 srinivas pandruvada 2012-09-05  395  		case 1:
0145b50566e7de5 Hans de Goede       2018-10-31  396  			if (is_signed)
82092cef6d8bf82 Lee Jones           2026-12-10 @397  				ret_val = *(s8 *)raw_data;
0145b50566e7de5 Hans de Goede       2018-10-31  398  			else
82092cef6d8bf82 Lee Jones           2026-12-10  399  				ret_val = *(u8 *)raw_data;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  400  			break;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  401  		case 2:
0145b50566e7de5 Hans de Goede       2018-10-31  402  			if (is_signed)
82092cef6d8bf82 Lee Jones           2026-12-10  403  				ret_val = *(s16 *)raw_data;
0145b50566e7de5 Hans de Goede       2018-10-31  404  			else
82092cef6d8bf82 Lee Jones           2026-12-10  405  				ret_val = *(u16 *)raw_data;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  406  			break;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  407  		case 4:
82092cef6d8bf82 Lee Jones           2026-12-10  408  			ret_val = *(u32 *)raw_data;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  409  			break;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  410  		default:
401ca24fb34aee0 srinivas pandruvada 2012-09-05  411  			ret_val = 0;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  412  		}
82092cef6d8bf82 Lee Jones           2026-12-10  413  		hsdev->pending.raw_data = NULL;
82092cef6d8bf82 Lee Jones           2026-12-10  414  		hsdev->pending.raw_size = 0;
e651a1da442ae02 Srinivas Pandruvada 2015-02-19  415  		hsdev->pending.status = false;
82092cef6d8bf82 Lee Jones           2026-12-10  416  		spin_unlock_irqrestore(&data->lock, flags);
82092cef6d8bf82 Lee Jones           2026-12-10  417  		kfree(raw_data);
b3f4737d00de317 Srinivas Pandruvada 2015-02-19  418  	}
2d94e5224e81c58 Srinivas Pandruvada 2015-05-07  419  	mutex_unlock(hsdev->mutex_ptr);
401ca24fb34aee0 srinivas pandruvada 2012-09-05  420  
401ca24fb34aee0 srinivas pandruvada 2012-09-05  421  	return ret_val;
401ca24fb34aee0 srinivas pandruvada 2012-09-05  422  }
401ca24fb34aee0 srinivas pandruvada 2012-09-05  423  EXPORT_SYMBOL_GPL(sensor_hub_input_attr_get_raw_value);
401ca24fb34aee0 srinivas pandruvada 2012-09-05  424  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
