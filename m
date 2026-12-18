Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631989;
	b=SkAt7/ImNLKxfswc4x/FXPQB0nOftUJhzPG9HKDPDc7DWEqtYXKFt5R2aEdcBUkiWF1z
	 h04SWpWjjCxsJDUbF9XzAnm3a+Aqk+9U53TNGdxEJS5HiqA4N3ZTw3HYoxvJgkeGaV4pY
	 j0zuP5qaop0+HHfqQbbq4AN9dZx3seKIHdcNZ1fV/PZrAMFwBtfeXzMCWlLkrWpLGUkMt
	 81yqJnxFqMRoHVRPaZQ9SGTQqlmDzUyp7WLFLv2VA6KgarxeldyYYQfzKBRn0uVbA1H7G
	 79GmJdb24tY3qG+7DIHoQCXZoiAmECBcL8wvH2wQ2o4UZDd7O20vgwlmuvG55ltxqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631989;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=VM5xpowAaAM9U1+llylGHnPtSuNTqiFU8whj8WfzUkY=;
	b=Sp0x+lUA9r+sPbJR/bN8KHmXDK9jBuko3EfR6TzuoaEq+BNDHtzDTBHIUPs54xmJLalY
	 Ns9zMuA3t3wcbudcc5UlNw+weekWY9jFlJqtCxsVIeJmLmiqv2h3QcYAuRhbV7pp+gRsh
	 JUmDRE3jkSU3d3Q/1EPzR+ll9QN3FSGAgArKmXFIc5MXBanKJO0+XXpV56Yx8MUCrTIfP
	 2zjCeQks554zRsF9vCxgP7dG6ABZCL71J48LZpQPTNP9QiOIUdUkYrRV0v8zA+m+bQjC2
	 foCompfpZFKYocrYhKcg/ODOxtX1ISFwEtc+yWYqVX+FZfjSs97HyV9DsdNh8FZFsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MW1e3mCq;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34827606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 22:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34827606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MW1e3mCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797631990; x=1829167990;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=VM5xpowAaAM9U1+llylGHnPtSuNTqiFU8whj8WfzUkY=;
  b=MW1e3mCqMjWoJRwJ5dP9dyldiBQWNm/ucDp2Xfy7jt32dhmfYSHuICbi
   36C6kccJBhMM5r/TDWcXRNBlEY3r7pDYIMYMV53CoSkMaHWhZCxgmnOWe
   da4qXszNDHvPpd5Oa9J+h8JcUHsj2ldDQKF4GcwxAPREjDPU9lwvmNkwQ
   p3rel09kPa6oFE1+AIeWGvtGs0zXdzQF5daDGtgo1E1kpj+YyFAAnpJvE
   AtIf1IGSSeYPFGX1a87lmqh+HNTOHC/fz8RXNWu6NgWnGsVj7Jog6g57E
   5/Trzn9TEvUvUAFX3j+s0CokDQb3aD8SqZZ8qNfIHBpV6iceK9E7SJLlQ
   Q==;
X-CSE-ConnectionGUID: tzEYFzfTS0+7er8jNaTLXw==
X-CSE-MsgGUID: j5bWYDJdQKaDV3ywKfwtzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6687407"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6687407"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:13:09 -0800
X-CSE-ConnectionGUID: QBTaR1DiQ52P3sOgI/oO0Q==
X-CSE-MsgGUID: sg/X23f+Q0Se28PlyAMuLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18218126"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 14:13:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xegCH-000000004iP-22pu;
	Fri, 18 Dec 2026 22:13:05 +0000
Date: Fri, 18 Dec 2026 23:12:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/2] media: i2c: ov8856: implement get_selection pad op
Message-ID: <20261218230423.vWo988H2-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5@gmail.com>
References: <20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5@gmail.com>
TO: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
TO: Sakari Ailus <sakari.ailus@linux.intel.com>
TO: Arec Kao <arec.kao@intel.com>
TO: Mauro Carvalho Chehab <mchehab@kernel.org>
CC: linux-media@vger.kernel.org
TO: linux-kernel@vger.kernel.org
CC: Jialin Yang <zeshimengxin71453@gmail.com>

Hi Jialin,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa]

url:    https://github.com/intel-lab-lkp/linux/commits/Jialin-Yang-via-B4-Relay/media-i2c-ov13b10-implement-get_selection-pad-op/20261218-182121
base:   fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
patch link:    https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5%40gmail.com
patch subject: [PATCH v2 2/2] media: i2c: ov8856: implement get_selection pad op
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: openrisc-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218230423.vWo988H2-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218230423.vWo988H2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218230423.vWo988H2-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov8856.c:2333:26: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' [-Werror=incompatible-pointer-types]
    2333 |         .get_selection = ov8856_get_selection,
         |                          ^~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov8856.c:2333:26: note: (near initialization for 'ov8856_pad_ops.get_selection')
   cc1: some warnings being treated as errors


vim +2333 drivers/media/i2c/ov8856.c

879347f0c258cf Ben Kao     2019-01-15  2329  
879347f0c258cf Ben Kao     2019-01-15  2330  static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
879347f0c258cf Ben Kao     2019-01-15  2331  	.set_fmt = ov8856_set_format,
879347f0c258cf Ben Kao     2019-01-15  2332  	.get_fmt = ov8856_get_format,
d8da8199c476bd Jialin Yang 2026-12-18 @2333  	.get_selection = ov8856_get_selection,
879347f0c258cf Ben Kao     2019-01-15  2334  	.enum_mbus_code = ov8856_enum_mbus_code,
879347f0c258cf Ben Kao     2019-01-15  2335  	.enum_frame_size = ov8856_enum_frame_size,
879347f0c258cf Ben Kao     2019-01-15  2336  };
879347f0c258cf Ben Kao     2019-01-15  2337  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
