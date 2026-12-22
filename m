Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967009;
	b=3yzCnMSGwwlWKffADj7ON1ilWmzOWKYuJew6Bsj2qddrlCZhAGx5f2y++2+TQkuetL7l
	 U2FlAMXFMn21P2SoAlFK467TpKansUDTOciXTfp+3uVa7cfLz8Fd3RiIIhnEFLYtSD7Ts
	 4ukbNJZqDkEd/vxhvSjNwFkV6C3S3JWsAZ2TjcljsWgbv1fqrnc1xunPcQbgNty+rYUWr
	 OPNtSHQLZUIftGN3R9LuYHWtbKYOVpcrBXaZxLkvNL5pn8Tq/09ccTG2UaHqnIW9iUBIY
	 W37lYNBhSZlEgGVLK0CgBPdkaEnv+LCwWweZ5xDq27/wB7nYFmtMK//jTNNPux49geg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i8PUZRebQ4B8As2tBkgcn7CcMa+X6DR/2UNTzo5i8zw=;
	b=xq9Nw+j9Len/+mWxuG0i+uU9oI+Rbia9x9sE4VbV01mL249A9lE5WJnl4aiYc9uQihtK
	 uVXgwwj8yrsyZypr3v3RZEgotMYGY4QNojhejU4TVYjVy7Ar6UkG7h/8/uLe+jzpRegUs
	 D/nTS721kXcE+mzxg9degNpavcx6PqBxK2tAlfaNkvfuoBQPE40lMJwXwp4h0qU3bjw1h
	 hOqASrOe0C+At9Tgstov56PdF7tAjZRbsM0ppwwq9UPXuxtlIgM82LfrEW1RuG1+z2q6x
	 Ox1kLUx6zQ8sewBkFwhM7mR43uC8WEsxvHMGu09fHYMC4VHx3nT57Cs2k9LtyKyUoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvEYdrIV;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E32606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 19:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvEYdrIV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797967008; x=1829503008;
  h=date:from:to:cc:subject:message-id;
  bh=i8PUZRebQ4B8As2tBkgcn7CcMa+X6DR/2UNTzo5i8zw=;
  b=BvEYdrIVGGs7wOHmPoMoLtyYrGt2JwiDcS4OJRcWDKKlIJ0pQhX7i8LE
   awk4DNdEK4PSI+r+I435XljuWZaSUV5+xgOV5apUBZjvjNZ0HHdIxucE5
   k+ZzrF4YafIhYxD7NjPom9lL7ueiBVpbGhAsAjFArBpCvYSxeMmfr3ktb
   ZgzEWlnSyCBwZu18K7db6JktKZfc7NE1wpeED+UFMz3C49/E/8ZGkzcjl
   z0Prr0Xr9tP09MCC3rchdfgGgItLT/YlA6sMR9ej33ON2im4z3bE97z2O
   6pBrumGMZF84gfR6R9Pjivnw4YzhiP0xW6gvWYXnMptycJcXBYAmJhI/m
   w==;
X-CSE-ConnectionGUID: UuVQCOPdSEWkCEpCA9EJ3g==
X-CSE-MsgGUID: fbZzQ8iTQPeck9r/fDCsKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7085298"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7085298"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:16:47 -0800
X-CSE-ConnectionGUID: GlIOreJFSQeVhmS4U0UYBA==
X-CSE-MsgGUID: g6jilEH3Si+pXjIByQZrVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19666443"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 22 Dec 2026 11:16:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg5Ln-0000000010F-33sB;
	Tue, 22 Dec 2026 19:16:43 +0000
Date: Tue, 22 Dec 2026 20:16:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [ammarfaizi2-block:testing/af/io_uring-7.4-kcsan 114/119]
 net/tls/tls_sw.c:2482 tx_work_handler() warn: inconsistent returns 'sk'.
Message-ID: <20261222195752.xaT2U3IB-lkp@intel.com>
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
CC: Ammar Faizi <ammarfaizi2@gnuweeb.org>
CC: "GNU/Weeb Mailing List" <gwml@vger.gnuweeb.org>
TO: Ammar Faizi <ammarfaizi2@openresty.com>

tree:   https://github.com/ammarfaizi2/linux-block testing/af/io_uring-7.4-kcsan
head:   e3190851f9a9f1f55ea1a680d75e14a6b7b22dba
commit: 6f2a57542e26d1143e2b71b42ce85e165d5288cf [114/119] tls: don't sleep on tx_lock in a non-blocking send
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: s390-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222195752.xaT2U3IB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261222195752.xaT2U3IB-lkp@intel.com/

smatch warnings:
net/tls/tls_sw.c:2482 tx_work_handler() warn: inconsistent returns 'sk'.

vim +/sk +2482 net/tls/tls_sw.c

3c4d7559159bfe Dave Watson    2017-06-14  2445  
9932a29ab1be14 Vakul Garg     2018-09-24  2446  /* The work handler to transmitt the encrypted records in tx_list */
a42055e8d2c30d Vakul Garg     2018-09-21  2447  static void tx_work_handler(struct work_struct *work)
a42055e8d2c30d Vakul Garg     2018-09-21  2448  {
a42055e8d2c30d Vakul Garg     2018-09-21  2449  	struct delayed_work *delayed_work = to_delayed_work(work);
a42055e8d2c30d Vakul Garg     2018-09-21  2450  	struct tx_work *tx_work = container_of(delayed_work,
a42055e8d2c30d Vakul Garg     2018-09-21  2451  					       struct tx_work, work);
a42055e8d2c30d Vakul Garg     2018-09-21  2452  	struct sock *sk = tx_work->sk;
a42055e8d2c30d Vakul Garg     2018-09-21  2453  	struct tls_context *tls_ctx = tls_get_ctx(sk);
f87e62d45e51b1 John Fastabend 2019-07-19  2454  	struct tls_sw_context_tx *ctx;
a42055e8d2c30d Vakul Garg     2018-09-21  2455  
f87e62d45e51b1 John Fastabend 2019-07-19  2456  	if (unlikely(!tls_ctx))
a42055e8d2c30d Vakul Garg     2018-09-21  2457  		return;
a42055e8d2c30d Vakul Garg     2018-09-21  2458  
f87e62d45e51b1 John Fastabend 2019-07-19  2459  	ctx = tls_sw_ctx_tx(tls_ctx);
f87e62d45e51b1 John Fastabend 2019-07-19  2460  	if (test_bit(BIT_TX_CLOSING, &ctx->tx_bitmask))
f87e62d45e51b1 John Fastabend 2019-07-19  2461  		return;
f87e62d45e51b1 John Fastabend 2019-07-19  2462  
f87e62d45e51b1 John Fastabend 2019-07-19  2463  	if (!test_and_clear_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask))
f87e62d45e51b1 John Fastabend 2019-07-19  2464  		return;
f3221361dc85d4 Jakub Kicinski 2023-02-28  2465  
6f2a57542e26d1 Ammar Faizi    2026-12-22  2466  	/* In this order a non-blocking sender never finds tx_lock taken by us,
6f2a57542e26d1 Ammar Faizi    2026-12-22  2467  	 * it just waits for the socket lock.
6f2a57542e26d1 Ammar Faizi    2026-12-22  2468  	 */
a42055e8d2c30d Vakul Garg     2018-09-21  2469  	lock_sock(sk);
6f2a57542e26d1 Ammar Faizi    2026-12-22  2470  	if (mutex_trylock(&tls_ctx->tx_lock)) {
a42055e8d2c30d Vakul Garg     2018-09-21  2471  		tls_tx_records(sk, -1);
6f2a57542e26d1 Ammar Faizi    2026-12-22  2472  		tls_tx_unlock(sk, tls_ctx);
6f2a57542e26d1 Ammar Faizi    2026-12-22  2473  		return;
6f2a57542e26d1 Ammar Faizi    2026-12-22  2474  	}
a42055e8d2c30d Vakul Garg     2018-09-21  2475  	release_sock(sk);
6f2a57542e26d1 Ammar Faizi    2026-12-22  2476  
6f2a57542e26d1 Ammar Faizi    2026-12-22  2477  	if (!test_and_set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
f3221361dc85d4 Jakub Kicinski 2023-02-28  2478  		/* Someone is holding the tx_lock, they will likely run Tx
f3221361dc85d4 Jakub Kicinski 2023-02-28  2479  		 * and cancel the work on their way out of the lock section.
f3221361dc85d4 Jakub Kicinski 2023-02-28  2480  		 * Schedule a long delay just in case.
f3221361dc85d4 Jakub Kicinski 2023-02-28  2481  		 */
f3221361dc85d4 Jakub Kicinski 2023-02-28 @2482  		schedule_delayed_work(&ctx->tx_work.work, msecs_to_jiffies(10));
f3221361dc85d4 Jakub Kicinski 2023-02-28  2483  	}
a42055e8d2c30d Vakul Garg     2018-09-21  2484  }
a42055e8d2c30d Vakul Garg     2018-09-21  2485  

:::::: The code at line 2482 was first introduced by commit
:::::: f3221361dc85d4de22586ce8441ec2c67b454f5d net: tls: avoid hanging tasks on the tx_lock

:::::: TO: Jakub Kicinski <kuba@kernel.org>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
