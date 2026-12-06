Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556602;
	b=Gc3VXSpqaj75oB9cdxzapCiv3Nf5tAMTa7VjdWE4MSMXraq95NgZ/HsT36D3v+Kpezh+
	 BTLJuqVVgrQHk9dVIqoYyQwhwYV6tAwkUKZaoVitKOAhoM8jAhlWbAEULIVH1yKGfjHop
	 ERMv/6sBQGSIthljUmcL2s6OGXSMYZAtQKNJvEl78tUwoZacXZLl1snsWtBwQRl1m6NPK
	 XJzT8qaAYDn+rx+o0tdLeN1lyHydbKTT+wyeN4V1NYUrfGXOG8eMz5HtVljOsZpTT6lsP
	 fiSbGCnOYizeOX1ZLsOYXQkTMG8nYwBW04YDtQqKV0inFuPxJnFY50JrrtHvnjomttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hu3Hg1LdCqTHvDRvKUls8N5eNnwfQP1AqoUmSwCP1B4=;
	b=wn6xbyTo4zMaQQsytdYhJqMvMZm+pHdZmti+I5S1GFrE+WoBdDPI8E5UJOIi6DH93Eb2
	 EKo2oIi2DTBWc0Uv4LU/LX2IDQGioD2L9ml45oUA2lCFWjYhMFFfZD4akgHsk0CL+BRHN
	 CjYUco4YTuixbWDggL0+vAyAe6h9jDgAdvy208qokuRWVvvaeW43j4mwQiekMOxZggnZp
	 eC/mG7ZoeXuC2a1HdKRPnRiH5wtDLo8cDA5cIiulLM7lzr29qBtZTRvN375mwTmeCMuVH
	 /oHAvUYv7ajZVMWGAqk+t0tzX7dPm3JwqCxq2SqSH5YlFh42WMrhC7h7eyLrzCLcMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wo3uGGrG;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757D5606A338
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wo3uGGrG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556601; x=1828092601;
  h=date:from:to:cc:subject:message-id;
  bh=hu3Hg1LdCqTHvDRvKUls8N5eNnwfQP1AqoUmSwCP1B4=;
  b=Wo3uGGrGbEFnSwzfYkpdJFIXhqu2j2CKQO8ixKlqp8UJMlgdYY6Qc9I9
   lokGg4IiQGGPD/FXS3uej/HyoQbTEpCh6xC87TQ5JJYvwHHSPODpH3nML
   YpsoMlzKFmvg2Lrbaus9uB7du3ubYFDUn81skw3UQyORxN+9on0klmCTu
   vrzE9FMJLg46iSJVbKFYhZ2u0N2Yt/0iZ0qzMb5FLiQW9dfJhe9GycVdh
   lvegxfOyyANnaTQIeIf0oGIsrFMclUdOoQGFQJ5oozaBQCAAGtlKo7DnE
   arYg0WT4D9OXtoD4TQi9MYVZ+DmLlfDjaykDNMI0VT68IloA/inBXXbkt
   w==;
X-CSE-ConnectionGUID: UzOlpDZqTpGQ1hL+93Z15Q==
X-CSE-MsgGUID: 2W876PdLTwizA6ek0HTnEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455603"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455603"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: OWU/k6rYTBeI7Xw62eP4dQ==
X-CSE-MsgGUID: nVyL6jVxSIqr4IUWj7eBuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693655"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yu-1qWI;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [kkdwivedi:xrp-ext 168/247]
 kernel/bpf/coro_queue.c:489:16-20: ERROR: served is NULL but dereferenced.
Message-ID: <20261206072812.GdSPghY1-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   6676200223cb1ecabf4655e1ce3a3c819cc8b457
commit: 6d372800f164f22bb4b59169c02fc99274ec7391 [168/247] bpf: Ask for no grace period for a server that ended before
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: sh-randconfig-r2103-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206072812.GdSPghY1-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206072812.GdSPghY1-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/coro_queue.c:489:16-20: ERROR: served is NULL but dereferenced.

vim +489 kernel/bpf/coro_queue.c

0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  432  
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  433  /**
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  434   * bpf_coro_instance_shut - close an instance, but for the wait for a grace period
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  435   * @inst: the instance
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  436   *
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  437   * The first of the two steps of bpf_coro_instance_close(). A subsystem that closes many
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  438   * instances at once shuts each of them, and then waits once for all of them with
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  439   * bpf_coro_queue_synchronize(), where a close of each would wait as often.
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  440   *
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  441   * The instance takes no invocation from here on. Every pending invocation is taken back
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  442   * with BPF_CORO_QUEUE_CLOSE. A continuation that a program holds a handle to cannot be
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  443   * taken back: the call waits until the program has resumed or dropped it. A program does
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  444   * not sleep with a handle, so the wait is as long as one call of the continuation. That
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  445   * call does not sleep either, unless the queue has BPF_COMPUTE_Q_SLEEPS: the shut of such
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  446   * a queue waits for as long as a continuation sleeps.
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  447   *
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  448   * When the call returns, the instance has no invocation, no callback of it runs, its timer
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  449   * and its work are idle, and it has no server. The subsystem can open it again.
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  450   *
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  451   * Returns true if a grace period has to pass before the subsystem frees the instance, or
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  452   * what the kfuncs of its path use: the subsystem calls bpf_coro_queue_synchronize() first.
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  453   * One call is enough for every instance of the queue that was shut before it. The grace
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  454   * period protects two readers:
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  455   * - A kfunc that took an invocation of the instance from a program may still run: one that
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  456   *   ended it or suspended it again. It uses the object, and what the subsystem keeps for the
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  457   *   instance. That can be if a program has taken a continuation out of the instance since
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  458   *   the last close.
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  459   * - A BPF kthread whose body ends looks at the instances that have a server, to find its
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  460   *   own. It may have found this one. That can be if the instance has a server, or had one
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  461   *   that ended less than a grace period ago.
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  462   *
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  463   * Returns false if neither can be. The subsystem can free the instance then, if no kfunc
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  464   * can call bpf_coro_queue_enqueue() on it any more. If a kfunc still can, the subsystem
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  465   * shuts the instance again when that is over: the keeper destroys the frame of a refused
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  466   * invocation from the work of the instance.
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  467   *
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  468   * Process context, and the call sleeps. One task shuts an instance at a time. Not from the
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  469   * drop callback, and not from the work of the queue's workqueue.
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  470   */
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  471  bool bpf_coro_instance_shut(struct bpf_coro_instance *inst)
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  472  {
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  473  	struct bpf_coro_queue *q = inst->queue;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  474  	struct bpf_coro_link *link, *tmp;
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  475  	struct coro_served *served = NULL;
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  476  	bool handed, back = false;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  477  	unsigned long flags;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  478  	u32 level;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  479  
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  480  	might_sleep();
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  481  	raw_spin_lock_irqsave(&inst->lock, flags);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  482  	inst->closed = true;
9f8decb6472e08 Kumar Kartikeya Dwivedi 2026-12-05  483  	/* A closed instance has no server: the subsystem may free it while the thread lives. */
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  484  	if (inst->server) {
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  485  		served = coro_served_ended(inst);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  486  		if (!served) {
9f8decb6472e08 Kumar Kartikeya Dwivedi 2026-12-05  487  			raw_spin_lock(&coro_served_lock);
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  488  			hash_for_each_possible(coro_served, served, node, (unsigned long)inst) {
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05 @489  				if (served->inst == inst)
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  490  					break;
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  491  			}
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  492  			if (!WARN_ON_ONCE(!served)) {
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  493  				hash_del_rcu(&served->node);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  494  				served->gp = get_state_synchronize_rcu();
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  495  			}
9f8decb6472e08 Kumar Kartikeya Dwivedi 2026-12-05  496  			raw_spin_unlock(&coro_served_lock);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  497  		}
17a64baa445333 Kumar Kartikeya Dwivedi 2026-12-05  498  		WRITE_ONCE(inst->server, NULL);
9f8decb6472e08 Kumar Kartikeya Dwivedi 2026-12-05  499  	}
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  500  	for (level = 0; level < q->nr_levels; level++) {
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  501  		list_for_each_entry_safe(link, tmp, &inst->pending[level], node) {
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  502  			coro_link_back(inst, link, BPF_CORO_QUEUE_CLOSE);
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  503  			back = true;
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  504  		}
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  505  	}
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  506  	/* An instance with nothing to give back costs no run of the work. */
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  507  	if (back)
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  508  		queue_work(coro_queue_wq(q), &inst->work);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  509  	raw_spin_unlock_irqrestore(&inst->lock, flags);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  510  	/* Nothing is pending, so the timer does not start again. */
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  511  	hrtimer_cancel(&inst->timer);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  512  	rcuwait_wait_event(&inst->closer, !READ_ONCE(inst->out), TASK_UNINTERRUPTIBLE);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  513  	/* The work looks at the instance once more after its last callback. */
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  514  	flush_work(&inst->work);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  515  	/* So does whoever gave up the last count: it wakes this task under the lock. */
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  516  	raw_spin_lock_irqsave(&inst->lock, flags);
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  517  	inst->armed = false;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  518  	/* Nothing is pending in a closed instance, so no program takes a continuation out. */
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  519  	handed = inst->handed;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  520  	inst->handed = false;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  521  	raw_spin_unlock_irqrestore(&inst->lock, flags);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  522  	/*
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  523  	 * A thread that ends may have the entry until a grace period has passed since the entry
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  524  	 * left the table. That was at the end of the server, or above.
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  525  	 */
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  526  	if (served && poll_state_synchronize_rcu(served->gp)) {
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  527  		kfree_nolock(served);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  528  		served = NULL;
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  529  	} else if (served) {
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  530  		call_rcu(&served->rcu, coro_served_free);
6d372800f164f2 Kumar Kartikeya Dwivedi 2026-12-05  531  	}
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  532  	return handed || served;
0b199b48161188 Kumar Kartikeya Dwivedi 2026-12-05  533  }
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  534  EXPORT_SYMBOL_GPL(bpf_coro_instance_shut);
0bc695ce3bed3a Kumar Kartikeya Dwivedi 2026-12-05  535  

:::::: The code at line 489 was first introduced by commit
:::::: 17a64baa445333ead580bf57add2042211e484dc bpf: Let the server of an instance cost it no byte

:::::: TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
:::::: CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
