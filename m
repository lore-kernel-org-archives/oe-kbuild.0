Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525311;
	b=5qjJQHYHiJqbxUKacdgkBkG3AcEYZe1ou4uPAnFx+PRjkETbfsrHFqsU/7CD+3eoCxCh
	 6RkK6PzGdaDcriNThYDBeslr407k6VNWgYwU+GAtHGTGAlZL9jO/zyzY1U7vaW91MMpik
	 8hqd14YjXV4AYCzoXZLd69OyoyGx0P4W/2MG4cCm7wMpXVSUeSO7rxfOxMgQd7+z2gZCj
	 Av2jnFlX/rJ7FcpaPJ6qNXeSF1xNHJ2vIhyxMFyOprZr2tQMM8gRNX8uIlWrFq4NpUWZ8
	 KYd44jPtKWw48UROoSCiHJ/JvTDzTnllpLbfITXxUez+jqpL8Jpr7J64Ao5iygKRfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525311;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vzKZ2JSLxPsrtlPerR9TdiefEuZZNqu++4MF+c0W6Hg=;
	b=UcYNHD+xub9jyLvfUGQGbZ1qXxVjcKRBe71xl8wGDhbHuNNtCN+p8SkIZNAQYrFQh48I
	 K0Gj9Xew2F+sD0gtflnHoc1u7h2G5kH/a52CrXSDAA2r/95KDnSPEQZgzjlI1hCgFw6ZC
	 o5a42uH8OrkVplutqGT1I8QUTBovLhdWxVeAlQoR5W/G0K+Tii9cokjNkUCNUADaS4M7s
	 NuDTbGcd+pST9GBQGS+ycD6JBsZcV1rpPDTka/xfkp9VNBnxSo2JQ5q13UO6/IjuYcvPG
	 40lexMqgxcfsniBAf4w961e9cJmKmyhG5qt16/t90Om2AJ9V5OCrDWH1I2gyMBBDGng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i4evmTz1;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B76606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 06:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i4evmTz1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798525311; x=1830061311;
  h=date:from:to:cc:subject:message-id;
  bh=vzKZ2JSLxPsrtlPerR9TdiefEuZZNqu++4MF+c0W6Hg=;
  b=i4evmTz1lpBPu0cx9/vWwui5BYHHwQJUMpgr6NDx9ahwWICo8gQJyBqo
   A9DQxX/Wlacw9HSHs1YJ3TjhPPAM23ybx1bvHi2MT90nVFqKoSWK660Nu
   lPILgrImsiscr01qHgIiEWxZ3W8tRNm/Blp3KcGvIWDSWgZnDrDPZFsz1
   tlu6+ZAkBoNlqv/Cypmj+5VxaojWXhRZNaQLe/ElI7IjjK/VqJqK9ZkNc
   6Alj7WnhBsYj/w0ZcaTXVdlNIH1Hl0FABCRYvPq9181pV/Xfpcx+75T6b
   qGFJ5DmAzYMQokTkir+IAdo5lt0YtEd1cVXxKaeZUavI5dZnrP8ROXnWn
   A==;
X-CSE-ConnectionGUID: GSWKt94AStCDfXu4OoKpdw==
X-CSE-MsgGUID: m8OxAxS9SpOzODbH/TzY9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7352344"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7352344"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:21:51 -0800
X-CSE-ConnectionGUID: KJIdxl25TMO+1fzkTAK3Ng==
X-CSE-MsgGUID: sRTZK0OpSqKnS4Y3+x04gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20321725"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 28 Dec 2026 22:21:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiQah-0000000045j-02XN;
	Tue, 29 Dec 2026 06:21:47 +0000
Date: Tue, 29 Dec 2026 07:21:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfsctl.c:2106:1-20: nfsd_nl_listener_set_msgsize()
 asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or
 __must_hold_shared(&nn->nfsd_mutex)
Message-ID: <20261229071255.l0PMALfp-lkp@intel.com>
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
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 0ffc313d018bbd0b50ffa26ceae3ec04b104f201 nfsd: move the control plane to a per-namespace mutex
date:   2 weeks ago
:::::: branch date: 12 hours ago
:::::: commit date: 2 weeks ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229071255.l0PMALfp-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ffc313d018b ("nfsd: move the control plane to a per-namespace mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229071255.l0PMALfp-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfsctl.c:2106:1-20: nfsd_nl_listener_set_msgsize() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex)

vim +2106 fs/nfsd/nfsctl.c

bdcc85c2b05a937 Jeff Layton 2026-06-15  2097  
0ffc313d018bbd0 Jeff Layton 2026-09-22  2098  static size_t nfsd_nl_listener_set_msgsize(struct nfsd_net *nn,
0ffc313d018bbd0 Jeff Layton 2026-09-22  2099  					   struct svc_serv *serv)
95ac4b0c62f5374 Jeff Layton 2026-09-15  2100  {
95ac4b0c62f5374 Jeff Layton 2026-09-15  2101  	size_t size = GENL_HDRLEN +		    /* genlmsg_iput() */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2102  		      nla_total_size(0);	    /* userspace-rpcbind */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2103  	struct svc_xprt *xprt;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2104  	unsigned int p;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2105  
0ffc313d018bbd0 Jeff Layton 2026-09-22 @2106  	lockdep_assert_held(&nn->nfsd_mutex);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2107  
95ac4b0c62f5374 Jeff Layton 2026-09-15  2108  	for (p = 0; p < serv->sv_nprogs; p++)
95ac4b0c62f5374 Jeff Layton 2026-09-15  2109  		size += serv->sv_programs[p].pg_nvers *
95ac4b0c62f5374 Jeff Layton 2026-09-15  2110  			(nla_total_size(0) +		    /* rpcbind nest */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2111  			 nla_total_size(sizeof(u32)) +	    /* program */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2112  			 nla_total_size(sizeof(u32)) +	    /* version */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2113  			 nla_total_size(sizeof(u32)));	    /* flags */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2114  
95ac4b0c62f5374 Jeff Layton 2026-09-15  2115  	spin_lock_bh(&serv->sv_lock);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2116  	list_for_each_entry(xprt, &serv->sv_permsocks, xpt_list) {
95ac4b0c62f5374 Jeff Layton 2026-09-15  2117  		if (!test_bit(XPT_RPCB_UNREG, &xprt->xpt_flags))
95ac4b0c62f5374 Jeff Layton 2026-09-15  2118  			continue;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2119  		size += nla_total_size(0) +		    /* addr nest */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2120  			nla_total_size(strlen(xprt->xpt_class->xcl_name) + 1) +
95ac4b0c62f5374 Jeff Layton 2026-09-15  2121  			nla_total_size(sizeof(struct sockaddr_storage));
95ac4b0c62f5374 Jeff Layton 2026-09-15  2122  	}
95ac4b0c62f5374 Jeff Layton 2026-09-15  2123  	spin_unlock_bh(&serv->sv_lock);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2124  
95ac4b0c62f5374 Jeff Layton 2026-09-15  2125  	return size;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2126  }
95ac4b0c62f5374 Jeff Layton 2026-09-15  2127  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
