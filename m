Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865828;
	b=NJq0CfJIKdXnHYuJ6iYSe6MA6ywSRKL1QXQIT450YQKfuDP7YZ16UJav2HfqJi4CoUXx
	 EjonyPyrvtUCoFW7yfbraUS0cAwaOI9giUO7ylYhf6OmETGssWg2uW/enQRuzfZsI02BH
	 89bgz7J4LvqNAe5BmnbD8qd8Yu7GUyRsAMJqX79q+0h7zDBMMgIqdlQSjN/KMihEFWD5E
	 N5+z1xzpxwyy8vgpdiAwYYYO5riZMyF+4zpM963iP73Y8WjsFa0/JD1hsm0MiuBzds6Hd
	 x1HqlzNqjrj7wPoHlRnNp374+tjFboIrh2I+xGfZN1L0um90btEHfgpWFkL/MFXBTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865828;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EYDLEVxZXcvOphwxv+jGFxnmyK8AddghXP5qhKEZ+uk=;
	b=U8Mw2Hz8nrLWoZgNb1lry3RY891YZT5cf/qS6/SQ6fnYBlznMVtoq8dgdYEgv/90X91I
	 9XjeBYp9Hp4qPtfn9qfA2DVGZaQbWklnrvHr6Y1Lnv41xFEe4fwo4FXrIfTHUOdtmvWYN
	 zfNwIktMsZBkgbrJ+i57z6n9kcnC4vjCJ34pN7Sxbi8wHTs8erKH2J5p28xHFuH+xsDNn
	 WxNnxnHnM5aMsErJFlCte2FKP9rvHohjuuxa+6BSd8O6cHv7D+zrsmxiWVYUn6Vthco34
	 MckVOYQ77Gq2kDo9NFWnWNNGAbY2FtCaJ/AmOwq8+smRTM9WWIBCHvIKcuRzu3ojTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bm2QlXVa;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CA5606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 04:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bm2QlXVa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798865826; x=1830401826;
  h=date:from:to:cc:subject:message-id;
  bh=EYDLEVxZXcvOphwxv+jGFxnmyK8AddghXP5qhKEZ+uk=;
  b=Bm2QlXVa8qr5Cc4joIejfbkd3WCTxfL8tdnH5QBp4zFDtQ6JP2Zk9ElG
   6mUXIqnV6snitr6rkjxihH9qKfMHoKegnMrAi8/6J8opw0YATwD8PIlmc
   Re8+weCB7KYw2peYvdJgCfr3xETLnd7v8lA2CGvFIkNYGbojXdOOeBmqd
   onx+PS7HDm4omQJYSYQGfNkCczsrHAxNaPlFusNjy2WpYewkADzNB55/l
   U6p/KeoW4jXsvmeEABnV8pcqy6fTEGjZOO3kMXSHM0N0jSsdBoJ5f1r9F
   Ql8WqRTHHFDTluRJeGm8/ZwhNmAatoGlc+h/cb7JnuPIAzv/yJ+eVqMat
   w==;
X-CSE-ConnectionGUID: j9lrOS3QQpOYCUFg+W3oAA==
X-CSE-MsgGUID: h4nyXO/FSQuRVvVv+hzkxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7699444"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7699444"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 20:57:05 -0800
X-CSE-ConnectionGUID: KGcv2LLdSIuhur8JG4bMrQ==
X-CSE-MsgGUID: YyDCmSCFQQ+71j+AB/JuWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21019743"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 20:57:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjrAq-00000000193-1kfQ;
	Sat, 02 Jan 2027 04:57:00 +0000
Date: Sat, 02 Jan 2027 05:56:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/misc/mei/main.c:482:1-7: preceding lock on line 466
Message-ID: <20270102055530.Jj3HQIq0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Simon Richter <Simon.Richter@hogyros.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 25f9b0d351552f63ac3f72e6c655bc8f9994f7d2 misc/mei: Allow building Intel ME interface on non-x86
date:   12 months ago
:::::: branch date: 30 hours ago
:::::: commit date: 12 months ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102055530.Jj3HQIq0-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 25f9b0d35155 ("misc/mei: Allow building Intel ME interface on non-x86")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102055530.Jj3HQIq0-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/misc/mei/main.c:482:1-7: preceding lock on line 466

vim +482 drivers/misc/mei/main.c

ab841160d907bf drivers/staging/mei/main.c Oren Weil         2011-05-15  398  
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  399  /**
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  400   * mei_ioctl_connect_client - the connect to fw client IOCTL function
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  401   *
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  402   * @file: private data of the file object
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  403   * @in_client_uuid: requested UUID for connection
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  404   * @client: IOCTL connect data, output parameters
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  405   *
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  406   * Locking: called under "dev->device_lock" lock
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  407   *
a8605ea2c20c2b drivers/misc/mei/main.c    Alexander Usyskin 2014-09-29  408   * Return: 0 on success, <0 on failure.
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  409   */
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  410  static int mei_ioctl_connect_client(struct file *file,
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  411  				    const uuid_le *in_client_uuid,
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  412  				    struct mei_client *client)
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  413  {
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  414  	struct mei_device *dev;
d320832f646660 drivers/misc/mei/main.c    Tomas Winkler     2014-08-24  415  	struct mei_me_client *me_cl;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  416  	struct mei_cl *cl;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  417  	int rets;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  418  
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  419  	cl = file->private_data;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  420  	dev = cl->dev;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  421  
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  422  	if (cl->state != MEI_FILE_INITIALIZING &&
79563db9ddd379 drivers/misc/mei/main.c    Tomas Winkler     2015-01-11  423  	    cl->state != MEI_FILE_DISCONNECTED)
79563db9ddd379 drivers/misc/mei/main.c    Tomas Winkler     2015-01-11  424  		return  -EBUSY;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  425  
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  426  retry:
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  427  	/* find ME client we're trying to connect to */
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  428  	me_cl = mei_me_cl_by_uuid(dev, in_client_uuid);
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  429  	if (!me_cl) {
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  430  		cl_dbg(dev, cl, "Cannot connect to FW Client UUID = %pUl\n",
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  431  			in_client_uuid);
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  432  		rets = -ENOTTY;
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  433  		goto end;
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  434  	}
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  435  
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  436  	if (me_cl->props.fixed_address) {
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  437  		bool forbidden = dev->override_fixed_address ?
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  438  			 !dev->allow_fixed_address : !dev->hbm_f_fa_supported;
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  439  		if (forbidden) {
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  440  			cl_dbg(dev, cl, "Connection forbidden to FW Client UUID = %pUl\n",
aa207a05f95abc drivers/misc/mei/main.c    Alexander Usyskin 2020-08-18  441  				in_client_uuid);
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  442  			rets = -ENOTTY;
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  443  			goto end;
f4e06246183f18 drivers/misc/mei/main.c    Alexander Usyskin 2016-02-07  444  		}
80fe6361540fd7 drivers/misc/mei/main.c    Tomas Winkler     2013-05-07  445  	}
80fe6361540fd7 drivers/misc/mei/main.c    Tomas Winkler     2013-05-07  446  
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  447  	cl_dbg(dev, cl, "Connect to FW Client ID = %d\n", me_cl->client_id);
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  448  	cl_dbg(dev, cl, "FW Client - Protocol Version = %d\n", me_cl->props.protocol_version);
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  449  	cl_dbg(dev, cl, "FW Client - Max Msg Len = %d\n", me_cl->props.max_msg_length);
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  450  
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  451  	/* prepare the output buffer */
d320832f646660 drivers/misc/mei/main.c    Tomas Winkler     2014-08-24  452  	client->max_msg_length = me_cl->props.max_msg_length;
d320832f646660 drivers/misc/mei/main.c    Tomas Winkler     2014-08-24  453  	client->protocol_version = me_cl->props.protocol_version;
631ae0c01010ba drivers/misc/mei/main.c    Alexander Usyskin 2025-07-17  454  	cl_dbg(dev, cl, "Can connect?\n");
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  455  
d49ed64a6e3f73 drivers/misc/mei/main.c    Alexander Usyskin 2015-05-04  456  	rets = mei_cl_connect(cl, me_cl, file);
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  457  
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  458  	if (rets && cl->status == -EFAULT &&
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  459  	    (dev->dev_state == MEI_DEV_RESETTING ||
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  460  	     dev->dev_state == MEI_DEV_INIT_CLIENTS)) {
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  461  		/* in link reset, wait for it completion */
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  462  		mutex_unlock(&dev->device_lock);
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  463  		rets = wait_event_interruptible_timeout(dev->wait_dev_state,
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  464  							dev->dev_state == MEI_DEV_ENABLED,
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  465  							dev->timeouts.link_reset_wait);
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18 @466  		mutex_lock(&dev->device_lock);
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  467  		if (rets < 0) {
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  468  			if (signal_pending(current))
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  469  				rets = -EINTR;
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  470  			goto end;
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  471  		}
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  472  		if (dev->dev_state != MEI_DEV_ENABLED) {
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  473  			rets = -ETIME;
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  474  			goto end;
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  475  		}
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  476  		mei_me_cl_put(me_cl);
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  477  		goto retry;
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  478  	}
2b5c4cb2c008f0 drivers/misc/mei/main.c    Alexander Usyskin 2025-09-18  479  
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  480  end:
79563db9ddd379 drivers/misc/mei/main.c    Tomas Winkler     2015-01-11  481  	mei_me_cl_put(me_cl);
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08 @482  	return rets;
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  483  }
9f81abdac36296 drivers/misc/mei/main.c    Tomas Winkler     2013-01-08  484  

:::::: The code at line 482 was first introduced by commit
:::::: 9f81abdac3629629a246fdc9e2a7c01ffd52ce8a mei: implement mei_cl_connect function

:::::: TO: Tomas Winkler <tomas.winkler@intel.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
