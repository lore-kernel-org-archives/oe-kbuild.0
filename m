Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309637;
	b=16+RlN6Zt2wPkjFoTWFhRZR0LcAFRGZozk0/eKcm9Bybs2jTUXvPJ+TfUSpHUjnpI4yN
	 zmEEiAckkV34BNIFE/AyKJJCCKdrCWHg8WgMxtUHqgjd7RKTYvv5DZa2XuMd5OYjDqMYB
	 oWOH9N9dr5H01qOzpNsxZsFsdG+d9SpWXK9UVhEutRP18Fl1z3SbCEcKmpEm3F+52B7M/
	 3M0HXeVlAdBhAH0GgA1juLtqZ7RXkXifTqZvDIZgVEwRLj0i+uczdN0Q+1lcLKn+YjF/Z
	 Xn+ykUGN3zxgBlzLpm6pzhm4AX5CggdUxUR/Bgw3BGyGXmnnIkGykEczkHkbiO3917w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0FErQZ93EeWifuSQYpP2B578Mg1NSjZ3bxD39C9dFLs=;
	b=q+SDp1s/XoGJGSynVKXu2orx5rq5/MFNX9my9+T8vAzEpUX4aaDkI4eizdy2H+G1njgd
	 uz5gnvdCsyMaw6tuW7LSSlIlnqR0GurfzzGc/K86ZSRJ73h/eTXueuKdIAvdYfi9HIWwu
	 4mdkCGAxo17y5nRPhNlBNdr4jbvGT7D8u7tCZhH5nshTCEx/YNi+uW8VDDmMImOk8MS9a
	 GEd0/wndBbJoRRnBXUAx1DAVe9WuRVBBrurwtZ1Amtn/WbVpE8escT5kvIRe8BStZgazY
	 BAjf7j6/urG5EOHwOs1dToQ8PPHil4DGZ37oN8VfFxRJoaaxxj6ZwufjlcHYHz2sLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmEhniOH;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB91606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 04:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmEhniOH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797309636; x=1828845636;
  h=date:from:to:cc:subject:message-id;
  bh=0FErQZ93EeWifuSQYpP2B578Mg1NSjZ3bxD39C9dFLs=;
  b=mmEhniOHt5LwBWOe0Abu6GgVF82IHPXWJQp0dqZpJCqSGlShnIwf52oK
   YHPGiSZsh4Z0sFd3zM9tP/MJ7s3hdUCK6ljgsP6A1cKBXt/daIQYcPZXZ
   PKYg6h5lPavL+Jr55rRfs69veB2VsMfxUQUkGqH1mE+qpDOBaSUpbREf5
   JkoALNRHhUUGPnavXFUkNDo27MFWV+mPO3ubk72Hfg+SqEaOnmHncgKD+
   xAcU2Uhyt8I6gxftgYwr+WuzG9aarLLL7dcB/vbw8GUVOmQUNokOzasA4
   C3dQu8eLkewKXsxrdq3N75e+vHf45v4segI9oojGQxGqe+ma/8Mbv1Ymh
   w==;
X-CSE-ConnectionGUID: sH7Ye2HjQVC3tF+0Y6XoQQ==
X-CSE-MsgGUID: 5XaE2WBbTQG1ykcJlSA7eA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6346495"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6346495"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 20:40:35 -0800
X-CSE-ConnectionGUID: Ku/VgvBeQ0mhhF2ZL6L0GQ==
X-CSE-MsgGUID: h7j5+vuDSWyZM1yflUVseA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="17058320"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 20:40:34 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdKL1-0000000037J-3zOw;
	Tue, 15 Dec 2026 04:40:31 +0000
Date: Tue, 15 Dec 2026 05:40:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [axboe:io_uring-waitid-ms 43/46] kernel/exit.c:2028
 do_wait_batch_finish() error: we previously assumed 'deferred' could be null
 (see line 2024)
Message-ID: <20261215054040.51z6J8Ff-lkp@intel.com>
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
TO: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-waitid-ms
head:   6a447ca962a9f71d05a7b6bc5de922118439e08d
commit: b7cb895b1c32f479fd59a3d522639ef6a6559e4a [43/46] exit: add __do_wait_batch() and __do_wait_batch_pids()
:::::: branch date: 63 minutes ago
:::::: commit date: 3 hours ago
config: nios2-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215054040.51z6J8Ff-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215054040.51z6J8Ff-lkp@intel.com/

smatch warnings:
kernel/exit.c:2028 do_wait_batch_finish() error: we previously assumed 'deferred' could be null (see line 2024)

vim +/deferred +2028 kernel/exit.c

b7cb895b1c32f47 Jens Axboe 2026-12-14  2002  
b7cb895b1c32f47 Jens Axboe 2026-12-14  2003  /*
b7cb895b1c32f47 Jens Axboe 2026-12-14  2004   * Finish the @nr events that were claimed, tasklist_lock dropped.
b7cb895b1c32f47 Jens Axboe 2026-12-14  2005   * Accounting is added to the parent once, and dead children are
b7cb895b1c32f47 Jens Axboe 2026-12-14  2006   * released under one tasklist_lock write hold.
b7cb895b1c32f47 Jens Axboe 2026-12-14  2007   */
b7cb895b1c32f47 Jens Axboe 2026-12-14  2008  static long do_wait_batch_finish(struct wait_opts *wo,
b7cb895b1c32f47 Jens Axboe 2026-12-14  2009  				 struct wait_batch_info *infos, long nr)
b7cb895b1c32f47 Jens Axboe 2026-12-14  2010  {
b7cb895b1c32f47 Jens Axboe 2026-12-14  2011  	struct wait_batch_account account = { };
b7cb895b1c32f47 Jens Axboe 2026-12-14  2012  	struct wait_batch_event *deferred;
b7cb895b1c32f47 Jens Axboe 2026-12-14  2013  	unsigned int i, nr_deferred = 0;
b7cb895b1c32f47 Jens Axboe 2026-12-14  2014  
b7cb895b1c32f47 Jens Axboe 2026-12-14  2015  	for (i = 0; i < nr; i++)
b7cb895b1c32f47 Jens Axboe 2026-12-14  2016  		wait_zombie_account(&wo->wo_events[i], &account);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2017  	wait_account_flush(&account);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2018  
b7cb895b1c32f47 Jens Axboe 2026-12-14  2019  	deferred = kvmalloc_array(nr, sizeof(*deferred), GFP_KERNEL);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2020  	for (i = 0; i < nr; i++) {
b7cb895b1c32f47 Jens Axboe 2026-12-14  2021  		struct wait_batch_event *event = &wo->wo_events[i];
b7cb895b1c32f47 Jens Axboe 2026-12-14  2022  
b7cb895b1c32f47 Jens Axboe 2026-12-14  2023  		infos[i].info = event->info;
b7cb895b1c32f47 Jens Axboe 2026-12-14 @2024  		if (deferred && event->state == EXIT_DEAD)
b7cb895b1c32f47 Jens Axboe 2026-12-14  2025  			event->defer_release = true;
b7cb895b1c32f47 Jens Axboe 2026-12-14  2026  		wait_event_finish(wo, event);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2027  		if (event->defer_release)
b7cb895b1c32f47 Jens Axboe 2026-12-14 @2028  			deferred[nr_deferred++] = *event;
b7cb895b1c32f47 Jens Axboe 2026-12-14  2029  	}
b7cb895b1c32f47 Jens Axboe 2026-12-14  2030  	if (nr_deferred)
b7cb895b1c32f47 Jens Axboe 2026-12-14  2031  		release_tasks_batch(deferred, nr_deferred);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2032  	kvfree(deferred);
b7cb895b1c32f47 Jens Axboe 2026-12-14  2033  	return nr;
b7cb895b1c32f47 Jens Axboe 2026-12-14  2034  }
b7cb895b1c32f47 Jens Axboe 2026-12-14  2035  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
