Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561573;
	b=FmwU/TVpColXqIwk8Aex/UrD39BVUvNdfCUiw1pL5Hb82QyXPSq9aQPBAS1KQxrSP5KU
	 osK87d7y3uoKnKsStOOQT7YcDqqXf8srb55AW7VVnmtwWrtku2GJnCSxjftOCUOIlInGy
	 riYGQs9+lpae0bCjrJKnKCvhDNAx9nzI2Hpa+FgJsSiPeIIlwShMKmF51ZjrduXO/ktGB
	 UbhA6QwZxE1I+qa53PGnKHOFZK/wu3e1+S9ix1TD+a1YcBxmY3nsC44rw6m7qJkgJlGKB
	 uFxBQYp4H5WAzKJ8wdKVUILKN5snude7dhCDEoLWwGP2bj08mu5kWJKAekftnZsNLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561573;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DGvy1bMC2MCEG3WW8hNvvAHuLb6CSjOgxmAuHAgEEUM=;
	b=jGgsVI0/mRPWTm00lNw3IPRqaR/D/u0eDYi8pD5B8JhGA5d+QsLsoltJB1HYFuH4bzst
	 6Nj+9h2f7UKh2sk8RWnhFWgCF/7QOxb1UAD51hyk258LCZSKNiHLe1sEMlKDMwCeCoDKz
	 24H7kW04Uqvo5LWVt5BTnqle7Y2/cBn47gjv22U690TiP1ghi3DNtu7FfBGEg0ZLOvpPQ
	 cA/5rEu+UjbwlmrB4uqQiF4iTtr6aT7a5hQsCQ/ifrt+8UW5QIDGECqhcWi07HmjtNCDI
	 1xQI1lsT71cb8FpDIrqAz5NHPoE5mnZkBoPInAMtOZAF23i06D5A8d2M2isZQbTt32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fMCNC2xD;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DC0606A31D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 02:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fMCNC2xD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797561573; x=1829097573;
  h=date:from:to:cc:subject:message-id;
  bh=xwhJWykE4qkxfigl9a5GLfFBaVyRYB4wNMbm6E8Gztw=;
  b=fMCNC2xDMv7jRkBSrsuyv6Jnk7EW1jmDAgH1mUlhqvRPdQNR7Pl2pt/1
   qNKoPno6dDP9+90w+/JzbfINbVcn6Qy1A4i5qhwY+WysNxX0phmX9XIFC
   6lVM1NzJk9lLrhE53G8g4MTuwlcuH6ERphgxtAWPadHi4gUwnKfLYAhjV
   oQuJOJnzPsiZ7JDlzLe4MoUSX8tJkpsP/B86es84CzgHVFcwypy5muzjG
   RCVMW3EWvOXuX+umf1Rec+7A+IB/VkEg2CVI38rwTY2LGmjqVvItzz+YR
   wewAmQ29qcET2GUU7MXFkvdNm5VugTKVWhT0RIl85KtAukk9Jyy1xghx+
   Q==;
X-CSE-ConnectionGUID: exfUi4QuRMqNTYAy3/v0RA==
X-CSE-MsgGUID: 43ROApxzSnWV+Svr0BRSwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1468917"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1468917"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:39:33 -0800
X-CSE-ConnectionGUID: OTYjGPmAQuOB3I4uuC7Ozw==
X-CSE-MsgGUID: bd0vp7DDT9iyP9MfpjknWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17782063"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 17 Dec 2026 18:39:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeNsW-000000004Oz-2V26;
	Fri, 18 Dec 2026 02:39:28 +0000
Date: Fri, 18 Dec 2026 03:38:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: lib/tests/cmdline_kunit.c:247:24-32: WARNING: opportunity
 for ARRAY_END
Message-ID: <20261218033022.9HM0hV9w-lkp@intel.com>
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
TO: Dmitry Antipov <dmantipov@yandex.ru>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Andy Shevchenko <andriy.shevchenko@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d0d767939b4e8d581e6f4947b8b223282b99b8b1
commit: a535853b664988aba11771deed44673765df581e lib/cmdline_kunit: add test case for memparse()
date:   7 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 7 months ago
config: sparc64-randconfig-r2105-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218033022.9HM0hV9w-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a535853b6649 ("lib/cmdline_kunit: add test case for memparse()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218033022.9HM0hV9w-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/tests/cmdline_kunit.c:247:24-32: WARNING: opportunity for ARRAY_END

vim +247 lib/tests/cmdline_kunit.c

a535853b664988a Dmitry Antipov 2026-05-19  240  
a535853b664988a Dmitry Antipov 2026-05-19  241  static void cmdline_test_memparse(struct kunit *test)
a535853b664988a Dmitry Antipov 2026-05-19  242  {
a535853b664988a Dmitry Antipov 2026-05-19  243  	const struct cmdline_test_memparse_entry *e;
a535853b664988a Dmitry Antipov 2026-05-19  244  	unsigned long long ret;
a535853b664988a Dmitry Antipov 2026-05-19  245  	char *retptr;
a535853b664988a Dmitry Antipov 2026-05-19  246  
a535853b664988a Dmitry Antipov 2026-05-19 @247  	for (e = testdata; e < testdata + ARRAY_SIZE(testdata); e++) {
a535853b664988a Dmitry Antipov 2026-05-19  248  		ret = memparse(e->input, &retptr);
a535853b664988a Dmitry Antipov 2026-05-19  249  		KUNIT_EXPECT_EQ_MSG(test, ret, e->result,
a535853b664988a Dmitry Antipov 2026-05-19  250  				    "    when parsing '%s'", e->input);
a535853b664988a Dmitry Antipov 2026-05-19  251  		KUNIT_EXPECT_EQ_MSG(test, *retptr, *e->unrecognized,
a535853b664988a Dmitry Antipov 2026-05-19  252  				    "    when parsing '%s'", e->input);
a535853b664988a Dmitry Antipov 2026-05-19  253  	}
a535853b664988a Dmitry Antipov 2026-05-19  254  }
a535853b664988a Dmitry Antipov 2026-05-19  255  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
