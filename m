Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053767;
	b=Aja+4wAKCNtobAE15mPAX5Z8Ym3JeDvbb+zD/oP6ZtgcMAr4S6Xdz9kkOzDCv3IG4jP6
	 It1WwECjKgkay47DcbtbTVy5zITE0y7Wb8sCn8+yTNzM0+oA80Xmwln/+tmaxxFni7lWO
	 qqJ6Ji1AnqqAUwOzG4xnlgtRWsDTP7hv47S8Bbp+KSv3bbZRm2bJgqcKMWotEnnzSbvn3
	 UG0koG+C6QpRjpXcClMdmm4AMIfDfRIhDokav8KK4E5Q6Cp03LC37bZbG0cBPdRd/v9Tg
	 H8KLlahm5Dv8g2LiMkkVLS431tDd7pGa3FyOBT6d26YHSyAJ3GrjU9wU+jmw0HCAMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=/anOZUh2HowIE6f/xYR3/IcuKbSrLrfj3CoysDP7oFc=;
	b=ftMyHhJkhbr3951j2qK0spc4Ub/13+4oyBqdAh5RFFgDB9parxfej8+0Nty6F6WjHVzM
	 sIdTQTNszI+M8gCOM87ecIxh3rsiAcljF/eQ7DpvXFknR/F2bo/QcflepO1qC0GGljYl5
	 bvDlZ4yFJ2ajOXPvlsuLXbJN9PbvJD3OcKB6ZWXdBrjcsghR+MahFqHV87b4czmRFiS+8
	 oEkzVQfpBG9INj6de7MkGoPhHYVFd7zea+R5wjYbMpGt2lHh1kTNzR45eYfTJx83yMe/7
	 ieVZLZlJkJ3Hs9w3A3xRljIKl+dkU2hgcn58u5pN6W23+EpW+IM8ZEQipA2vccKJB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="BF/DdqUA";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92059606A330
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 15:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92059606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BF/DdqUA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796053767; x=1827589767;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=/anOZUh2HowIE6f/xYR3/IcuKbSrLrfj3CoysDP7oFc=;
  b=BF/DdqUAphHZAJitm6hfLkuJ/VW9cTpSlvT48b+uimYWuKZ9Dix3FTZG
   bGSSNookjtZ+lRjquXjj+KOEY7NkkHdzLEZ84EBb2oxRRBfBgK6ffqEAO
   Kn710+lgAPiInl4lmLsDAcUlctTRX9/LNUQvzs8/G/5TCFVPPiVrC4cgp
   Z8aMMLIUuCRF3MU3CJ3HCFFMlw6Tx8romCGq7VOfcTC/qu9laWM7kWao1
   bWL+O/OuTCDGrZCMrYFFBzmmFzWb32sJtIw/Qooz+XKV4+2mPSnPl3xxC
   104wQuApFkliTsXIPacLqG+bI98aiyDD29S0TbTEg4z7X1PI5ILB04PTY
   Q==;
X-CSE-ConnectionGUID: BNsvrjBMQ36164/YIqbCbg==
X-CSE-MsgGUID: ZKsbD6OMRqiJ/xxN1B0chQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4854965"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4854965"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:49:26 -0800
X-CSE-ConnectionGUID: E+tsFyz5RYGCzzB9uAkDaA==
X-CSE-MsgGUID: LI5n1mHDSIqxKJqviA3fQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13298370"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 07:49:25 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY3d4-00000001b2r-3831;
	Mon, 30 Nov 2026 15:49:22 +0000
Date: Mon, 30 Nov 2026 23:49:14 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
Message-ID: <20261130234426.FJXgOsOq-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>
References: <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>
TO: Aibing Chen <chenaibing@cmss.chinamobile.com>
TO: achender@kernel.org
CC: jgg@ziepe.ca
CC: leon@kernel.org
CC: davem@davemloft.net
CC: edumazet@kernel.org
CC: kuba@kernel.org
CC: pabeni@redhat.com
CC: horms@kernel.org
CC: netdev@vger.kernel.org
CC: linux-rdma@vger.kernel.org
CC: rds-devel@oss.oracle.com
CC: linux-kernel@vger.kernel.org
CC: hdanton@sina.com
CC: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
CC: Aibing Chen <chenaibing@cmss.chinamobile.com>
CC: stable@vger.kernel.org

Hi Aibing,

kernel test robot noticed the following build errors:

[auto build test ERROR on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Aibing-Chen/net-rds-defer-CM-id-destruction-to-a-workqueue/20261129-174231
base:   net/main
patch link:    https://lore.kernel.org/r/20261129094231.1368-1-chenaibing%40cmss.chinamobile.com
patch subject: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
:::::: branch date: 30 hours ago
:::::: commit date: 30 hours ago
config: riscv-allyesconfig (https://download.01.org/0day-ci/archive/20261130/20261130234426.FJXgOsOq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 04597ff5c4eda9d66da39a536aa26a7bab2fb2dd)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130234426.FJXgOsOq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130234426.FJXgOsOq-lkp@intel.com/

All errors (new ones prefixed by >>):

   net/rds/ib.c:408:14: error: use of undeclared identifier 'rds_ib_probe_pending'; did you mean 'rds_destroy_pending'?
     408 |         atomic_dec(&rds_ib_probe_pending);
         |                     ^~~~~~~~~~~~~~~~~~~~
         |                     rds_destroy_pending
   net/rds/rds.h:997:20: note: 'rds_destroy_pending' declared here
     997 | static inline bool rds_destroy_pending(struct rds_connection *conn)
         |                    ^
>> net/rds/ib.c:408:13: error: incompatible pointer types passing 'bool (*)(struct rds_connection *)' (aka '_Bool (*)(struct rds_connection *)') to parameter of type 'atomic_t *' [-Wincompatible-pointer-types]
     408 |         atomic_dec(&rds_ib_probe_pending);
         |                    ^~~~~~~~~~~~~~~~~~~~~
   include/linux/atomic/atomic-instrumented.h:590:22: note: passing argument to parameter 'v' here
     590 | atomic_dec(atomic_t *v)
         |                      ^
   2 errors generated.


vim +408 net/rds/ib.c

cff82395d246dda Aibing Chen 2026-11-29  398  
cff82395d246dda Aibing Chen 2026-11-29  399  static void rds_ib_destroy_id_work(struct work_struct *work)
cff82395d246dda Aibing Chen 2026-11-29  400  {
cff82395d246dda Aibing Chen 2026-11-29  401  	struct rds_ib_destroy_work *w =
cff82395d246dda Aibing Chen 2026-11-29  402  		container_of(work, struct rds_ib_destroy_work, work);
cff82395d246dda Aibing Chen 2026-11-29  403  
cff82395d246dda Aibing Chen 2026-11-29  404  	rdma_destroy_id(w->cm_id);
cff82395d246dda Aibing Chen 2026-11-29  405  	kfree(w);
cff82395d246dda Aibing Chen 2026-11-29  406  
cff82395d246dda Aibing Chen 2026-11-29  407  	/* Matched by the decrement in this function. */
cff82395d246dda Aibing Chen 2026-11-29 @408  	atomic_dec(&rds_ib_probe_pending);
cff82395d246dda Aibing Chen 2026-11-29  409  }
cff82395d246dda Aibing Chen 2026-11-29  410  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
