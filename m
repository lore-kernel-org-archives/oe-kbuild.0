Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241359;
	b=CYUuJANoWOjORLm+4em7O6e43D1gCZR+igdnTnQDEeRMNLdvn3vkqFvt1M26aBpNg/tj
	 B3EqF0MSa9q160rjmC8rkYVc0U/W71N4i44gQTK5bqOvrexhG8yuJoeCGks2zeMODaOgD
	 2Y8Hv5yHgBEeYTbYJ4kdZ8as9DSFjJMWcJiVG2s8V2clPEsXUAKhNPznl/kNB7yALhE8/
	 hJgB8zH6uM7UVugd3zV6UQxiDJpiMqh14GBWcJMwK59otC8FhqWqlFHeUmoz9wmv6cnth
	 BufFgE2wZGTCQLmuO9SFi9Ue820QeLMW+I9Vd3LQVh+YeGv91rnHWFGU9RO1syS4Upw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241359;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6DdCj4jd5TnaMZselW9ayIXD/oqWThB28RcZDRZ/mXw=;
	b=5LRl/G36qnHIR8SYjvmA3hhQlZzQ6fq9vEzKhxBG/+g7f3jl2husw3iop+347YKNcwTU
	 GqpjByrBFHQsesR/xrEZAov3zzhMXuD2neH+46RjVXju3OX0rkcf6uXYrLIvYfd3PnXIn
	 bAjSYFwgrhR/0ONGGEy0U/q3Jklrf+j8L30LNS3a8HGZLVZ+xwqlLnE/LTjT0efY4Kj1T
	 6i7tvxPuVm8ChcgGral6LM15+FtqbyDT2w8mbeUTOQCpAvknwr5W0fWaQM+TPmhP3Mv+j
	 IYHGk5lPeuGszyjfG5UGUjHIYrHY+YjX+GwVGSra2+kyY2N30FJ+nRKRO6Pmo/YtQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3bI4qb8;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65DC606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 19:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3bI4qb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241359; x=1827777359;
  h=date:from:to:cc:subject:message-id;
  bh=6DdCj4jd5TnaMZselW9ayIXD/oqWThB28RcZDRZ/mXw=;
  b=V3bI4qb8IXR1/KrUVYlhejXuAfugS7fp8CKCExlikPauAX+1txDd/T2R
   2UDlKoseHATxbzLZUoe9Aoz8hewZ/lb2ZDQlenD3vw+NI4Km5JDMUA10A
   ykPmLphrlzvPo3Umby0K+moaG2HqyFCEfEOGRwA+w9vTRJB+Q1NuERLgX
   uh/u8TI0S/sv74Y6vPKj1R5TavCs9J459mAnqPK03Yd4TJhZ4gPruX64m
   ao3t6u+SNpXqBvokPI1rUMYonNxBllg2JJo8a6FDOIrgDsmhncIgjtTA3
   TZ1607ZLJzzWJ49fuAkfbEqc3NB0I+hFJd9PjsAymdk7XZRC7Lc3TG1E0
   A==;
X-CSE-ConnectionGUID: Gk3pBHxBTMymkYSmA20kqA==
X-CSE-MsgGUID: 3UK6jeXQTU+R+B/juZaEkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5179538"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5179538"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:45:25 -0800
X-CSE-ConnectionGUID: b0/pnjQhQTGmmTXHTFyOTQ==
X-CSE-MsgGUID: gwuxVByvT8+s+WQEjMdBpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13835337"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 11:45:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYqGX-000000003B0-1a2L;
	Wed, 02 Dec 2026 19:45:21 +0000
Date: Wed, 02 Dec 2026 20:44:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android17-6.18-2026-06 2/2]
 lib/crypto/tests/sha256_kunit.c:37:21: sparse: warning: Initializer entry
 defined twice
Message-ID: <20261202203848.vP83RjCx-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: lib/crypto/tests/sha256_kunit.c:37:21: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-06
head:   20722089a295c92da5cb2a54c07bfc667f5b5427
commit: 6733968be7cb0ce559c755f639c41629fa11761e [2/2] lib/crypto: tests: Add tests and benchmark for sha256_finup_2x()
:::::: branch date: 17 hours ago
:::::: commit date: 1 year, 2 months ago
config: i386-randconfig-r2309-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202203848.vP83RjCx-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202203848.vP83RjCx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6733968be7cb ("lib/crypto: tests: Add tests and benchmark for sha256_finup_2x()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202203848.vP83RjCx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/crypto/tests/sha256_kunit.c: note: in included file:
   lib/crypto/tests/hash-test-template.h:85:25: sparse: warning: Initializer entry defined twice
   lib/crypto/tests/hash-test-template.h:85:25: sparse:   also defined here
>> lib/crypto/tests/sha256_kunit.c:37:21: sparse: warning: Initializer entry defined twice
   lib/crypto/tests/sha256_kunit.c:37:21: sparse:   also defined here

vim +37 lib/crypto/tests/sha256_kunit.c

6733968be7cb0c Eric Biggers 2025-09-15  29  
6733968be7cb0c Eric Biggers 2025-09-15  30  /*
6733968be7cb0c Eric Biggers 2025-09-15  31   * Allocate a KUnit-managed buffer that has length @len bytes immediately
6733968be7cb0c Eric Biggers 2025-09-15  32   * followed by an unmapped page, and assert that the allocation succeeds.
6733968be7cb0c Eric Biggers 2025-09-15  33   */
6733968be7cb0c Eric Biggers 2025-09-15  34  static void *alloc_guarded_buf(struct kunit *test, size_t len)
6733968be7cb0c Eric Biggers 2025-09-15  35  {
6733968be7cb0c Eric Biggers 2025-09-15  36  	size_t full_len = round_up(len, PAGE_SIZE);
6733968be7cb0c Eric Biggers 2025-09-15 @37  	void *buf = vmalloc(full_len);
6733968be7cb0c Eric Biggers 2025-09-15  38  
6733968be7cb0c Eric Biggers 2025-09-15  39  	KUNIT_ASSERT_NOT_NULL(test, buf);
6733968be7cb0c Eric Biggers 2025-09-15  40  	KUNIT_ASSERT_EQ(test, 0,
6733968be7cb0c Eric Biggers 2025-09-15  41  			kunit_add_action_or_reset(test, free_guarded_buf, buf));
6733968be7cb0c Eric Biggers 2025-09-15  42  	return buf + full_len - len;
6733968be7cb0c Eric Biggers 2025-09-15  43  }
6733968be7cb0c Eric Biggers 2025-09-15  44  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
