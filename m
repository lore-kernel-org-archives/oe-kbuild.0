Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762172;
	b=tSEmixr2XjR1Up6Ui0xq+8nf36uZWqPuJvRrYWuaSJfvNK0TBmphDyY67iKPvqHi5raM
	 MbMJpygx91lAxYvIBKhAXNQ0/+aOV/291FslRnEZuO9M/SYp7dPOYW3aXXfNpz3tXjwkb
	 W+HAng4z96OuK7LouOU3wUnjtxX911IFXxaFvMp57/tcErR/gDi9f92rwwsKFkUZZOzD3
	 PthughsxWyaL9Z1tCWRuVJN58ONh7AAp9q28spo/fNx53i6Y1IG6Dq7EqLtLw5+ix0T06
	 GoFiyHEJDOOQoCC0zM0akqUrrx5+0EFfUuZaXMT/1yZOCuBlJV79WnHYSu7QbqhptiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762172;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kwnIXXzxfwfuAOLySaBzvI5yx6QHJGOW8+faROdwyBw=;
	b=Oq4tz8Vr35nc3TUnpd90yDBsOU/fpaCWlxZmKU20EHPHNb13OzcZF5u7QkDiBqg5JuUs
	 wl3CTm2mI8NDqCTOxYsDtdESxyuaxwhZ8+Ww4y+2kvwVx2lkkpRFJuF/1xPnZtcpD535d
	 yUel/Vj00MLuUKQycgKgpaq+TA3g/BgFQtTQEMkgNAbuWF7YA2LEkalzwM5b9XWLjC8MA
	 tgz6+BA4hCJ8cPkD+BNBJoh5NG7U36/VbDAzZLoam6R4vCGltCqvIf4jPIgP+xk0Ma1ul
	 0hqCbOvZU7uc2SL5m734IBl44ImA2yS4fEJh8Z55fXVoT/T1sI4VJRsgLPLGyubdonw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JD2NPocb;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B9B606A697
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 00:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B9B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JD2NPocb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798762171; x=1830298171;
  h=date:from:to:cc:subject:message-id;
  bh=kwnIXXzxfwfuAOLySaBzvI5yx6QHJGOW8+faROdwyBw=;
  b=JD2NPocblsUY5N9JlYy8HzpamsY3d+kHO3sDJHPdUrtoYqtZAtIZSeGN
   faPaAbNeBRDHtILJi5xzqKmXve6d6p5W56fcSB2lFBKvTwAL+5MuiKmr6
   TEKxpuyZtmVK+9JH8Gx+0HR7NFw+WrQ+jiz/U7moHbC81WMcbAdMmgODh
   A4FlhUAgeLkWXx3+tntTAHSIaM2/1B2U/7AkE1UBVd4ItvRukR+Yd56lf
   CY8PknqUnO6hTg9tvpBTdz7LlCd+WwuDYdYpk5P06atklzdYeXwJ7cRhD
   Y/iTGMxeQ7aC7cnSExwNoCgZb3UP54UlLdsU74CePzzlDMFyUZ6kkIXoA
   Q==;
X-CSE-ConnectionGUID: +l0LUF2zSMitwuenBoyyxQ==
X-CSE-MsgGUID: jIERs1c5SSWz67VGE5dgcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7590663"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7590663"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:09:30 -0800
X-CSE-ConnectionGUID: AhOLfSrFT5STQRZxRNKotQ==
X-CSE-MsgGUID: MygEnaYjTyK1jfTSOXV8CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="12540686"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 31 Dec 2026 16:09:29 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjQD1-000000000il-1RZh;
	Fri, 01 Jan 2027 00:09:27 +0000
Date: Fri, 01 Jan 2027 01:09:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: 
 drivers/media/platform/arm/mali-c55/mali-c55-core.c:521:1-20:
 mali_c55_pipeline_ready() asserts &mali_c55->isp.capture_lock is held but
 lacks __must_hold(&mali_c55->isp.capture_lock) or
 __must_hold_shared(&mali_c55->isp.capture_lock); check prototype
Message-ID: <20270101010551.IIg3Jaub-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: fb8b2c10a588f1384b98280b1c32307da9db4747 media: mali-c55: Serialise the ISP enable in the params and stats paths
date:   5 weeks ago
:::::: branch date: 4 hours ago
:::::: commit date: 5 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101010551.IIg3Jaub-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb8b2c10a588 ("media: mali-c55: Serialise the ISP enable in the params and stats paths")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101010551.IIg3Jaub-lkp@intel.com/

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
