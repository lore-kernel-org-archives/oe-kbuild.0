Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833654;
	b=4aFe8REzy/XUe+t7Z4UtjutOWg77r9kwDm3+ADY5Vehj3ZQ0Q7gE3rs3lLQac4bgUun0
	 ygNeJNtAr2yQ9CCTzA3cugctw1ZIDzGQqJARS9QX00jU5f5HdPqKN5NrWtxrFqx1R9L7a
	 rKyg3k7G8Ckh7JU4skTlQDO1QEcKDAbNGVlz1xDtULlxKWgQNhS28iymIRiWWT2bwVtdu
	 8CvkeX4BbhrNBI0fkGW3ym1YYrW3+YyvyK3Z71AnXmS+U1Tnbm7vJrdCCjsYq+ywTXL2P
	 S5M50EsE9QYC05+aZ4RZhuwtmuNRCb8/JJ/ptt0LEH7BknE0ZmNcJ6qqHRdayXvvWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XjSW/Ifd6sXRxo8eUKtlYq4ASd+RSJbGTJGP2xa3Fb8=;
	b=TByZsrrBo1jLPiH3fsKFXVlwOY+HfMvEYONZ0saYDQSfUS11EeFQObbCxM7ONywj2OQk
	 xTMkWTYF+5hIUyC1Ap1IEwT3lZiiWWqkR1uez7Fhy8LM91nrSnMRCnyiBLa8tGZOUZY0L
	 Hev0pOMPHv3JTVCvJys5oh2XpKf6LEPbklMNxNt1YLjH2ZgxVDucvh4fWVib0M6dGLfC6
	 PiISQdd0wWSpF/PfrCO0Bh2Z62yfqpBseU0LWDqTh0KHJFYdQ/JKlN97jgiXKPg8H7fGG
	 FyVR7lUOi1DdIw4F0QOH1VN8xt4i6VnUjyS3scDNCGk3VXOV5PSi9NhHwH1bJ2l6l6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dbAQVKsR;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC157606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 20:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC157606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dbAQVKsR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798833654; x=1830369654;
  h=date:from:to:cc:subject:message-id;
  bh=XjSW/Ifd6sXRxo8eUKtlYq4ASd+RSJbGTJGP2xa3Fb8=;
  b=dbAQVKsR4yKzNQkmuAL1DD3zjmErTyZGJNXskJYbrjzJcA3dYkt5eT1p
   64eeSBCqPXHMvKbTohpgfkhxFxOnOsEBJGHNhWB7awwVpCjyi5zBz+yNw
   3we8rUNu8ynKVEvA1+cSNIzUm0bpiknfRG2G5da4HZTUn3ccDl6CRIvC9
   nzSwNjSA2lqVGy8u2Hnj/kuoTh+QEOyhYH3SMSeGn2/8wFFwU/yW7LFqf
   vK8qr4cysbHDfSgksqgDtlVL7knAY4cOaAY+TvPjsPeefSlxoxlI+pHqt
   qm3HwDTbjU/3cJXyrGAOHz9T7Oh2sn0UanQBtjvcraRD2DAjWkDNo0uS+
   g==;
X-CSE-ConnectionGUID: T3G5lQYSSNeRAFly5fu8YA==
X-CSE-MsgGUID: +9XKSkmDT0in/I01XlJzAA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7679193"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7679193"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 12:00:54 -0800
X-CSE-ConnectionGUID: tJUxbf8PR4ajEp7UcFTK0Q==
X-CSE-MsgGUID: icbnjVfVSEiIC5odslOyOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21031800"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 12:00:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjiny-00000000111-1tXk;
	Fri, 01 Jan 2027 20:00:50 +0000
Date: Fri, 01 Jan 2027 21:00:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: 
 drivers/media/platform/arm/mali-c55/mali-c55-core.c:521:1-20:
 mali_c55_pipeline_ready() asserts &mali_c55->isp.capture_lock is held but
 lacks __must_hold(&mali_c55->isp.capture_lock) or
 __must_hold_shared(&mali_c55->isp.capture_lock); check prototype
Message-ID: <20270101205123.U6NEeO7B-lkp@intel.com>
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
TO: David Carlier <devnexen@gmail.com>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Linus Walleij <linusw@kernel.org>
CC: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: fb8b2c10a588f1384b98280b1c32307da9db4747 media: mali-c55: Serialise the ISP enable in the params and stats paths
date:   5 weeks ago
:::::: branch date: 20 hours ago
:::::: commit date: 5 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101205123.U6NEeO7B-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb8b2c10a588 ("media: mali-c55: Serialise the ISP enable in the params and stats paths")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101205123.U6NEeO7B-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/platform/arm/mali-c55/mali-c55-core.c:521:1-20: mali_c55_pipeline_ready() asserts &mali_c55->isp.capture_lock is held but lacks __must_hold(&mali_c55->isp.capture_lock) or __must_hold_shared(&mali_c55->isp.capture_lock); check prototype

vim +521 drivers/media/platform/arm/mali-c55/mali-c55-core.c

d5f281f3dd2988 Daniel Scally 2025-11-11  513  
d5f281f3dd2988 Daniel Scally 2025-11-11  514  bool mali_c55_pipeline_ready(struct mali_c55 *mali_c55)
d5f281f3dd2988 Daniel Scally 2025-11-11  515  {
d5f281f3dd2988 Daniel Scally 2025-11-11  516  	struct mali_c55_cap_dev *fr = &mali_c55->cap_devs[MALI_C55_CAP_DEV_FR];
d5f281f3dd2988 Daniel Scally 2025-11-11  517  	struct mali_c55_cap_dev *ds = &mali_c55->cap_devs[MALI_C55_CAP_DEV_DS];
01535ea086746e Daniel Scally 2025-11-11  518  	struct mali_c55_params *params = &mali_c55->params;
5d1f7403d681f8 Daniel Scally 2025-11-11  519  	struct mali_c55_stats *stats = &mali_c55->stats;
d5f281f3dd2988 Daniel Scally 2025-11-11  520  
fb8b2c10a588f1 David Carlier 2026-11-25 @521  	lockdep_assert_held(&mali_c55->isp.capture_lock);
fb8b2c10a588f1 David Carlier 2026-11-25  522  
9cfc1aca0781ce Linus Walleij 2026-09-23  523  	/* Only wait for queues connected through enabled media links. */
9cfc1aca0781ce Linus Walleij 2026-09-23  524  	return (!media_pad_remote_pad_first(&fr->pad) ||
9cfc1aca0781ce Linus Walleij 2026-09-23  525  		vb2_start_streaming_called(&fr->queue)) &&
d5f281f3dd2988 Daniel Scally 2025-11-11  526  	       (!(mali_c55->capabilities & MALI_C55_GPS_DS_PIPE_FITTED) ||
9cfc1aca0781ce Linus Walleij 2026-09-23  527  		!media_pad_remote_pad_first(&ds->pad) ||
5d1f7403d681f8 Daniel Scally 2025-11-11  528  		vb2_start_streaming_called(&ds->queue)) &&
9cfc1aca0781ce Linus Walleij 2026-09-23  529  	       (!media_pad_remote_pad_first(&params->pad) ||
9cfc1aca0781ce Linus Walleij 2026-09-23  530  		vb2_start_streaming_called(&params->queue)) &&
9cfc1aca0781ce Linus Walleij 2026-09-23  531  	       (!media_pad_remote_pad_first(&stats->pad) ||
9cfc1aca0781ce Linus Walleij 2026-09-23  532  		vb2_start_streaming_called(&stats->queue));
d5f281f3dd2988 Daniel Scally 2025-11-11  533  }
d5f281f3dd2988 Daniel Scally 2025-11-11  534  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
