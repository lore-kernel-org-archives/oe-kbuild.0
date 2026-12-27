Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361929;
	b=GH2uPs5qfxHx3aJXKXt36o3vsJRdV2oBMSKK7E2oLo7LzUKmCIKhohTWT+w4Vn6a318a
	 4Nn4rii5khZhkXiqxUSGwXLH6m58V0iF0IwG+GrwUvVyMMBdHHo50OuS9EaqKPKrhhr8/
	 OBxWEazJkDpuXjrQApMFp1JUlnk62etiZzuJCfpxlJzK8uM71cEZS5GON4Q4xI4rs9QSC
	 5pMmmntZ7qwYZuEH48AykeKHYrfFykEcrqkWHPuKMxZq/bBSpHPxC9j0bXyfOIt8r+esE
	 J51DB/SCwi6Xny9g16xLeqkpcBzESbRzxnXks0WgMk5efnpQp9/CvOkCjiRfEUfzbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qiHFttwsGtTzjopSLGbXLjCNHT2QD3k38fh2rglBptw=;
	b=ophJFWROu8fVqxiitxtd9ccy2p3RdQ2UoN5AaffjHebXn/poo2sgtdrvuGoxJ4Fc7fVJ
	 +xrouhBevQ18e5EYnaVUlvA+Wpq+e4F8wGTsUcYSRsEcwjdsE4inT65FkljKQt4NeCt8L
	 iJdCJbaJCuH8ysNaET8R9OT88unf3QXrCrHy7YWEc2tSezS4B/MFyI+u5XMh+fDK1Az1L
	 XOqXhrv/e4t8CCvzSrJGNrU2OlRkdy5BRQcTj0pO7m8hIpApRENt6+6fAzi8VKwsLIFji
	 neqcEWapHu19MssuLgC6/73/FNjA4gx5xHqU6Ws14EvRYmJ5ijJcGJmk9/EvcmdElRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFxpeBD9;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F67F606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F67F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFxpeBD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798361928; x=1829897928;
  h=date:from:to:cc:subject:message-id;
  bh=qiHFttwsGtTzjopSLGbXLjCNHT2QD3k38fh2rglBptw=;
  b=oFxpeBD9Z2FULi4qRO/Tr2O/4GlVUlRey6EZO2UZah0Uf4qh3XYtollC
   56lqEK1O1Qi+KKT9OM2G0I9YY1GBs7Xo7Xxl+kkOJeja8iAjVJn15gfbf
   Nk7/+czmV7b97l5YjRmxHi02oT0Tsw7ZMid44g3H2fa0FXyfmz7ojtIur
   eWGwXhwD67ITbY1u6KxUlyQuPQng0wDATaAyOGr76JLNfnW9RLZOwzHKr
   YJIzrP65ewXykQirlW4t2IgCxIr7IkQMD5/QE8a+RILl9u3fNlk70f0fL
   awOKkSw/Sw8vWB1WWPMCNRHgoj5OexAUptlkB1QAJwHJASiKAY/FIYv7b
   A==;
X-CSE-ConnectionGUID: w/O60z9sQB+bWHBVRvYfaA==
X-CSE-MsgGUID: ajLRnO/OQ4yKRylGEbfvfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7253830"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7253830"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 00:58:48 -0800
X-CSE-ConnectionGUID: YonKxTQxSIi9T/6DSywLHw==
X-CSE-MsgGUID: fAOXHfu/RzyQc9ps6n1KfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="17819006"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 27 Dec 2026 00:58:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhk5U-000000003Jj-3KLM;
	Sun, 27 Dec 2026 08:58:44 +0000
Date: Sun, 27 Dec 2026 09:58:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: WARNING: modpost: drivers/video/fbdev/hitfb.ko: missing
 MODULE_DESCRIPTION()
Message-ID: <20261227094858.jKwZ42uA-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jani Nikula <jani.nikula@intel.com>
CC: Nicolas Schier <nsc@kernel.org>
CC: Nathan Chancellor <nathan@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: d900723d78adec229996aefbab0dcaa66a177b77 modpost: use mod_warn() and mod_error(), clean up logging
date:   4 months ago
:::::: branch date: 3 days ago
:::::: commit date: 4 months ago
config: sh-randconfig-r2100-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227094858.jKwZ42uA-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227094858.jKwZ42uA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d900723d78ad ("modpost: use mod_warn() and mod_error(), clean up logging")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261227094858.jKwZ42uA-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: drivers/video/fbdev/hitfb.ko: missing MODULE_DESCRIPTION()

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
