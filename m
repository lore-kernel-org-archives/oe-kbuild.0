Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864565;
	b=GG8MdTo5dujvsEC3xz09caaZpo/pcbZiTg+n9aoGVDnEF8ZKh5nOF3l1KGRWS4gcS9PC
	 sb5HErNBNXeglrv0ON2h8lL2zTYPWvRhuN5cWGWwMTN9Y7f0Sm8+P3O/aFQJ0y4Ux4YZY
	 MiP0AbVo7Dt2HvA5/qxUq8oaa/IDd5I4bVljuaFwMbDz2LHvILbOSs+jJjPuax2j1X1Ud
	 ZNeW+/Eptbp1J+kpUFzGjQH3KruFRDqx4EGm+LSTyv697GEsHZISc4iX2Ct06SIQ07MUf
	 voYeBzq5ywGahrMr7k6IXLbvI2yQmH0m6VAk53z4pQ0DNFrP9622PFKoGIvmcY1kOgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cVeKAyLOOPkllWeQgvDL2gEvLeE5wKL+UoN/qRWpLZI=;
	b=a2+ZczhUZNJxaSRnNIdcHUTMK0AYpBtawfZ2ih7vkulxfPtG0G0mlvglCqphrF0RoWOO
	 q9e8ldFPtnwGpD3mq1qSi8hj4y9R7+Cq/VwooynIAjErLwVnH11C6eVLuoe7lRJ1yb630
	 1vxfhdhU1j5me3JXohUFhfKZYrAVdRpjD37+qLLF9MXKk0wRzuGzdRJ4FIDfcBKmJIvl1
	 k8ypnOigyUKhewFW9iMz1KVLFYc12NEej6WLJEGinlFqjEYgooTiueLNqzKhJeTIkoV4L
	 cPKjAbd3nMUx2Nw3nE/1hjSWZlTtrrV9KaeNZ/dZFcyBW5JCO+29aqNjoH963Y9UFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eDI5vWTS;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E6F606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 04:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eDI5vWTS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798864564; x=1830400564;
  h=date:from:to:cc:subject:message-id;
  bh=cVeKAyLOOPkllWeQgvDL2gEvLeE5wKL+UoN/qRWpLZI=;
  b=eDI5vWTSMBrpcnBYZKFPz7gCGl9902TzdvIAabYV+L+7iVPtIhEFsFtC
   1HYeELg1gBoLHmS5dokufdjXLuHhMijm3DakYXljtvU4jiQ6wKrirtEsA
   9E3h8C54sBGcXqf7tGizDe/x7upCV/Jr9JaQoa7CwAquoWbjSQjpk4wT+
   1HoWesttgKfOp5zk/kx+co7dXH+LgGKL/Yfm0u9ZiYxaLga1lYImZPHna
   U14ayMFtKGbGSH4qSdbpyMb7JQbzNW/xtPBwgIACUz4w3Cy1I7ERyDvMH
   Zl6OFFh2sSo/7UUFyWKGYMX1YT5PSp69HKQj/DBSpkjmlLCSrnJdiRJgh
   w==;
X-CSE-ConnectionGUID: X4vCc6IFTi6L4nrGecM/jg==
X-CSE-MsgGUID: AkJkS1BEQAuIRta2EKudjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7739909"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7739909"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 20:36:03 -0800
X-CSE-ConnectionGUID: vQf7UW1JQvmgGMBXItJy9g==
X-CSE-MsgGUID: Op6muio2R3+6fz3ZQNhWQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22917501"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Jan 2027 20:36:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjqqW-0000000018x-1IRN;
	Sat, 02 Jan 2027 04:36:00 +0000
Date: Sat, 02 Jan 2027 05:35:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of
 comparison of constant 15372286728091293 with expression of type 'u32' (aka
 'unsigned int') is always false
Message-ID: <20270102052842.ro0jANjb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: Arvind Yadav <arvind.yadav@intel.com>

Hi Tejas,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 13c06626da71b9c87587ca4af60aba9937832241 drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
date:   4 weeks ago
:::::: branch date: 29 hours ago
:::::: commit date: 4 weeks ago
config: x86_64-randconfig-2004-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102052842.ro0jANjb-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102052842.ro0jANjb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 13c06626da71 ("drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102052842.ro0jANjb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 15372286728091293 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    1223 |         if (val > MAX_JIFFY_OFFSET / HZ)
         |             ~~~ ^ ~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +1223 drivers/gpu/drm/xe/xe_configfs.c

13c06626da71b9 Tejas Upadhyay 2026-12-02  1211  
13c06626da71b9 Tejas Upadhyay 2026-12-02  1212  static ssize_t bad_page_decay_secs_store(struct config_item *item,
13c06626da71b9 Tejas Upadhyay 2026-12-02  1213  					 const char *page, size_t len)
13c06626da71b9 Tejas Upadhyay 2026-12-02  1214  {
13c06626da71b9 Tejas Upadhyay 2026-12-02  1215  	struct xe_config_group_device *dev = to_xe_config_group_device(item);
13c06626da71b9 Tejas Upadhyay 2026-12-02  1216  	u32 val;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1217  	int ret;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1218  
13c06626da71b9 Tejas Upadhyay 2026-12-02  1219  	ret = kstrtou32(page, 0, &val);
13c06626da71b9 Tejas Upadhyay 2026-12-02  1220  	if (ret)
13c06626da71b9 Tejas Upadhyay 2026-12-02  1221  		return ret;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1222  
13c06626da71b9 Tejas Upadhyay 2026-12-02 @1223  	if (val > MAX_JIFFY_OFFSET / HZ)
13c06626da71b9 Tejas Upadhyay 2026-12-02  1224  		return -EINVAL;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1225  
13c06626da71b9 Tejas Upadhyay 2026-12-02  1226  	guard(mutex)(&dev->lock);
13c06626da71b9 Tejas Upadhyay 2026-12-02  1227  	if (is_bound(dev))
13c06626da71b9 Tejas Upadhyay 2026-12-02  1228  		return -EBUSY;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1229  
13c06626da71b9 Tejas Upadhyay 2026-12-02  1230  	dev->config.bad_page_decay_secs = val;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1231  
13c06626da71b9 Tejas Upadhyay 2026-12-02  1232  	return len;
13c06626da71b9 Tejas Upadhyay 2026-12-02  1233  }
13c06626da71b9 Tejas Upadhyay 2026-12-02  1234  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
