Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220671;
	b=C2Zpk7hZApjh0+EGeepTn7mEQt2BIjjSwgz0QXcElzMW3Il2aHzXvWRl+RvT7Km937cr
	 2OjFpIOctlffybkrlUDmAWJ0KyPcjN5f8PunNvep7qxOIz303Pb7Kx41keXjm3r+gBzrD
	 6NYmd2MUwMqFjafG2XQOnGUH/2+bVgYjPgJwyDdR9gRCAhsz3jNrrF5rW3PKPuuS3+zgG
	 8lJ6HZ04Ip931yuU7VmOUM7J+uepDjKeJjC2SeyezxiFqFGAlZKvrasQCp9lQ6tNLuGNf
	 HyveOktGgegjwjuYYLjYqeV3xTty25oFbYIKGnc44LBACp+PoTE6Q6/SKV8y13+BOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oRUNMrKcogtQ5776HB6FM1XX8FoPWM8BTNqj8JRd3EU=;
	b=0Em6nPbZQRDHMmJLtXOTpbTulGtvt5PWU3tmjwgyAuX8Fsj2DeIrYkEVk7snBzRngeuU
	 9mrWRMV0NFD+h0BIUG3L//MpZc1uXGfaTuwxUN1dRW5WhxP+mgWGrqeCsnO/HP/Oh1VBY
	 obkin9Sen+dNm3PvbQYPkeLyHgvahELqk6/EeChrjHFvYcAuvOx5a3FJiBocRDbltBvy0
	 1kaMnRpBO8OaiA6KzQyuvNwQEKr8gYasSVHeOWu7bJ04TQUjuZjP1g5qr42bdwH7+FdRO
	 znQCGietjrdPvv5TCPpABtiFH4Qc8emuUXRj29BW6YDLtH3lG/ozvJTs8sADXQDwUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MWE8e9gT;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C928606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 14:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C928606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MWE8e9gT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796220672; x=1827756672;
  h=date:from:to:cc:subject:message-id;
  bh=oRUNMrKcogtQ5776HB6FM1XX8FoPWM8BTNqj8JRd3EU=;
  b=MWE8e9gTvhSeeC8aw2XSt8ZqnxXWt55OMPrzePK/YmEHEvFD2n054n1E
   kSwANYVr3oDZ4dWP6wgVKD1/9upMItLY0wXVPoaVJAcUICG+0dn2QCuQU
   aIUAc3srjQ8qQ4wzhR8Z6zSOA/lbFIE3Zd+dhW7SprsfNDA0eK01lqUbb
   XV3NITF/jXmzxN+LqiR5FantwcTRtClNGDCwjAFV6i0vMyU2FARzqRrpw
   C+FuLY52akR/0asule8sfM0PuhUr+J5bytvqStvQZrTPPvB9GCZozFz/1
   MTKKofIz6SMd1lg5s7JPdEBFa/8oBIIYvxQyjko0SF4RAUiWCgwrYPAnf
   Q==;
X-CSE-ConnectionGUID: /g359mOgRg+CMVeTklj1lQ==
X-CSE-MsgGUID: 40ozj0O8Qqq3qnBd6E/JOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5059777"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5059777"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:11:11 -0800
X-CSE-ConnectionGUID: EYKyZZX5RVWDqnPm3w7qOA==
X-CSE-MsgGUID: fdEc+lOyTtuRIqbX+ZeyVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13472433"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Dec 2026 06:11:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYl35-0000000031O-3X1q;
	Wed, 02 Dec 2026 14:11:07 +0000
Date: Wed, 02 Dec 2026 15:10:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 11919/13776]
 drivers/block/zram/backend_lz4hc.c:121:23: sparse: warning: memcpy with byte
 count of 262192
Message-ID: <20261202150553.UML9xJTl-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/block/zram/backend_lz4hc.c:121:23: sparse: warning: memcpy with byte count of 262192"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sergey Senozhatsky <senozhatsky@chromium.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 90bb57d8e710d40ced29bf606c57f0686a14cfa8 [11919/13776] zram: lz4hc: pre-initialize dictionary stream in setup_params
:::::: branch date: 23 hours ago
:::::: commit date: 2 days ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202150553.UML9xJTl-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202150553.UML9xJTl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202150553.UML9xJTl-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/block/zram/backend_lz4hc.c:121:23: sparse: warning: memcpy with byte count of 262192

vim +121 drivers/block/zram/backend_lz4hc.c

c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  108  
b8f03cb703a160e Sergey Senozhatsky 2024-09-02  109  static int lz4hc_compress(struct zcomp_params *params, struct zcomp_ctx *ctx,
b8f03cb703a160e Sergey Senozhatsky 2024-09-02  110  			  struct zcomp_req *req)
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  111  {
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  112  	struct lz4hc_ctx *zctx = ctx->context;
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  113  	int ret;
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  114  
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  115  	if (!zctx->cstrm) {
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  116  		ret = LZ4_compress_HC(req->src, req->dst, req->src_len,
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  117  				      req->dst_len, params->level,
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  118  				      zctx->mem);
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  119  	} else {
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  120  		/* Cstrm needs to be reset */
90bb57d8e710d40 Sergey Senozhatsky 2026-10-25 @121  		memcpy(zctx->cstrm, params->drv_data, sizeof(*zctx->cstrm));
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  122  		ret = LZ4_compress_HC_continue(zctx->cstrm, req->src, req->dst,
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  123  					       req->src_len, req->dst_len);
1e673c8cf7f9c11 Sergey Senozhatsky 2024-09-02  124  	}
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  125  	if (!ret)
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  126  		return -EINVAL;
52c7b4e2ba508a9 Sergey Senozhatsky 2024-09-02  127  	req->dst_len = ret;
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  128  	return 0;
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  129  }
c60a4ef544464f0 Sergey Senozhatsky 2024-09-02  130  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
