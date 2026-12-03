Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302144;
	b=BAeqnP+HYm7RNfYAp2qAoCWvenusMDDwzs6QD9KvG8EXv08nBkyiJjHNiA8Y0hTWVf3X
	 l2XfCmdq+L8rwTb/wffzNJS/znVHzEsqQDU8AaLe02A/gnGOxTzVVfVyLU7gcbgG9pP/9
	 fxue58eh/9IfU4N23ibVxuDJN2hHOa8+tEkCLx4Kj9X38Kd+5H2ooxPWdCVF+8yPRF0Gk
	 dt0ik6y4vKzo0qhCwT8+JaccebOtE0DC5LdYnvU62FexnytSB7yBBThgxHZOkaWJdreDI
	 QZryYtQvYU4BB//71StC+9oYw4RCDkfQhhoh0yfrDNaVwM5p2f7FocH2sfuubrB+mOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ifEdo0TZ9p4UIwL1iamD7dIbOJUiYurLk6gzYwCxXqU=;
	b=ttJBiIAMIdg1c+ggUp8T3PXclAmHryAmG00j/f7d5i82v3Rb8Ux7sWG32YEFb9M+k5Dr
	 p3i+uRgz46C8n8CWEuDIBEnY7lVmyPOZuNRsY7L6L7XoaF/qmtCOFgA7g5J5NPWG6i41U
	 wmohO6kIQbO4vCwRCQurn9tFfQTTFTNilHbLC8IOvKJg9lMmBXWnMYg9YyrSAydTKKneS
	 vXE2Tq5f3RRaWZvzr1m48j7nGTck5J+RpXoxDdmoXHQfkEtY00rpdrF9mvKQQn9WyqqlZ
	 e78NhWwh14mUm08V/FofnvQLzUdlEYhLFLJxWl33Dlm5HJ7B7BzNo5Kz6QA/G+V4obQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JLJ0h1X/";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE4A606A335
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 12:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE4A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JLJ0h1X/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796302144; x=1827838144;
  h=date:from:to:cc:subject:message-id;
  bh=ifEdo0TZ9p4UIwL1iamD7dIbOJUiYurLk6gzYwCxXqU=;
  b=JLJ0h1X/rJ4RUIdhd4QaYZODZ3ln1X95hel+/Sdga/vKm5BUsU/3Ne1n
   5oLDIKiRr8X/U1vVUCzf6tteeNp5AqpQS6FNebbcri9R+WUyLH6qSBJkl
   bsfyWhxdAnkZci2dYCoVRdwWGRR64RiIw67e3uefHmD0XJZ9/ogektQJ4
   IpHmf54A9Wpf8eIxqRn3DNZK+oVc8r4qd7670skQnUbdijJgF3zYlD1j2
   6T7banR4FqwmZHE6E/AE6/Y66pJeGBr4ZDB2Ysy0pF1HkRu2K/bNgnS83
   Bd8W5mc+R6IhmNtTUktwgBbmkpSZM6DXO/yJJi4LgzEnCRd3wRzzCrxYh
   w==;
X-CSE-ConnectionGUID: wlLvABHGSO2nSH1/z82gqw==
X-CSE-MsgGUID: mXG2rss+TAO+EXMm/LgM7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5306187"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5306187"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:49:03 -0800
X-CSE-ConnectionGUID: OE4f8ddaSzqh6UEd1+1JaA==
X-CSE-MsgGUID: U8A+7aFqSbKgYtjgNqlw3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14357322"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 04:49:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6FA-000000003kA-0sLy;
	Thu, 03 Dec 2026 12:49:00 +0000
Date: Thu, 03 Dec 2026 13:48:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: lib/test_workqueue.c:152:16: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203134532.AuSkeG5G-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Breno Leitao <leitao@debian.org>
CC: Tejun Heo <tj@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 24b2e73f9700e0682575feb34556b756e59d4548 workqueue: add test_workqueue benchmark module
date:   8 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 8 months ago
config: alpha-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203134532.AuSkeG5G-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203134532.AuSkeG5G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 24b2e73f9700 ("workqueue: add test_workqueue benchmark module")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203134532.AuSkeG5G-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> lib/test_workqueue.c:152:16: sparse: sparse: Initializer entry defined twice
   lib/test_workqueue.c:152:16: sparse:   also defined here
   lib/test_workqueue.c:156:17: sparse: sparse: Initializer entry defined twice
   lib/test_workqueue.c:156:17: sparse:   also defined here
   lib/test_workqueue.c:163:25: sparse: sparse: Initializer entry defined twice
   lib/test_workqueue.c:163:25: sparse:   also defined here
   lib/test_workqueue.c:172:37: sparse: sparse: Initializer entry defined twice
   lib/test_workqueue.c:172:37: sparse:   also defined here
   lib/test_workqueue.c:275:20: sparse: sparse: Initializer entry defined twice
   lib/test_workqueue.c:275:20: sparse:   also defined here

vim +152 lib/test_workqueue.c

24b2e73f9700e06 Breno Leitao 2026-04-01  137  
24b2e73f9700e06 Breno Leitao 2026-04-01  138  static int __init run_bench(int n_threads, const char *scope, const char *label)
24b2e73f9700e06 Breno Leitao 2026-04-01  139  {
24b2e73f9700e06 Breno Leitao 2026-04-01  140  	struct task_struct **tasks;
24b2e73f9700e06 Breno Leitao 2026-04-01  141  	unsigned long total_items;
24b2e73f9700e06 Breno Leitao 2026-04-01  142  	struct thread_ctx *ctxs;
24b2e73f9700e06 Breno Leitao 2026-04-01  143  	u64 *all_latencies;
24b2e73f9700e06 Breno Leitao 2026-04-01  144  	ktime_t start, end;
24b2e73f9700e06 Breno Leitao 2026-04-01  145  	int cpu, i, j, ret;
24b2e73f9700e06 Breno Leitao 2026-04-01  146  	s64 elapsed_us;
24b2e73f9700e06 Breno Leitao 2026-04-01  147  
24b2e73f9700e06 Breno Leitao 2026-04-01  148  	ret = set_affn_scope(scope);
24b2e73f9700e06 Breno Leitao 2026-04-01  149  	if (ret)
24b2e73f9700e06 Breno Leitao 2026-04-01  150  		return ret;
24b2e73f9700e06 Breno Leitao 2026-04-01  151  
24b2e73f9700e06 Breno Leitao 2026-04-01 @152  	ctxs = kcalloc(n_threads, sizeof(*ctxs), GFP_KERNEL);
24b2e73f9700e06 Breno Leitao 2026-04-01  153  	if (!ctxs)
24b2e73f9700e06 Breno Leitao 2026-04-01  154  		return -ENOMEM;
24b2e73f9700e06 Breno Leitao 2026-04-01  155  
24b2e73f9700e06 Breno Leitao 2026-04-01  156  	tasks = kcalloc(n_threads, sizeof(*tasks), GFP_KERNEL);
24b2e73f9700e06 Breno Leitao 2026-04-01  157  	if (!tasks) {
24b2e73f9700e06 Breno Leitao 2026-04-01  158  		kfree(ctxs);
24b2e73f9700e06 Breno Leitao 2026-04-01  159  		return -ENOMEM;
24b2e73f9700e06 Breno Leitao 2026-04-01  160  	}
24b2e73f9700e06 Breno Leitao 2026-04-01  161  
24b2e73f9700e06 Breno Leitao 2026-04-01  162  	total_items = (unsigned long)n_threads * wq_items;
24b2e73f9700e06 Breno Leitao 2026-04-01  163  	all_latencies = kvmalloc_array(total_items, sizeof(u64), GFP_KERNEL);
24b2e73f9700e06 Breno Leitao 2026-04-01  164  	if (!all_latencies) {
24b2e73f9700e06 Breno Leitao 2026-04-01  165  		kfree(tasks);
24b2e73f9700e06 Breno Leitao 2026-04-01  166  		kfree(ctxs);
24b2e73f9700e06 Breno Leitao 2026-04-01  167  		return -ENOMEM;
24b2e73f9700e06 Breno Leitao 2026-04-01  168  	}
24b2e73f9700e06 Breno Leitao 2026-04-01  169  
24b2e73f9700e06 Breno Leitao 2026-04-01  170  	/* Allocate per-thread latency arrays */
24b2e73f9700e06 Breno Leitao 2026-04-01  171  	for (i = 0; i < n_threads; i++) {
24b2e73f9700e06 Breno Leitao 2026-04-01  172  		ctxs[i].latencies = kvmalloc_array(wq_items, sizeof(u64),
24b2e73f9700e06 Breno Leitao 2026-04-01  173  						   GFP_KERNEL);
24b2e73f9700e06 Breno Leitao 2026-04-01  174  		if (!ctxs[i].latencies) {
24b2e73f9700e06 Breno Leitao 2026-04-01  175  			while (--i >= 0)
24b2e73f9700e06 Breno Leitao 2026-04-01  176  				kvfree(ctxs[i].latencies);
24b2e73f9700e06 Breno Leitao 2026-04-01  177  			kvfree(all_latencies);
24b2e73f9700e06 Breno Leitao 2026-04-01  178  			kfree(tasks);
24b2e73f9700e06 Breno Leitao 2026-04-01  179  			kfree(ctxs);
24b2e73f9700e06 Breno Leitao 2026-04-01  180  			return -ENOMEM;
24b2e73f9700e06 Breno Leitao 2026-04-01  181  		}
24b2e73f9700e06 Breno Leitao 2026-04-01  182  	}
24b2e73f9700e06 Breno Leitao 2026-04-01  183  
24b2e73f9700e06 Breno Leitao 2026-04-01  184  	atomic_set(&threads_done, n_threads);
24b2e73f9700e06 Breno Leitao 2026-04-01  185  	reinit_completion(&all_done_comp);
24b2e73f9700e06 Breno Leitao 2026-04-01  186  	reinit_completion(&start_comp);
24b2e73f9700e06 Breno Leitao 2026-04-01  187  
24b2e73f9700e06 Breno Leitao 2026-04-01  188  	/* Create kthreads, each bound to a different online CPU */
24b2e73f9700e06 Breno Leitao 2026-04-01  189  	i = 0;
24b2e73f9700e06 Breno Leitao 2026-04-01  190  	for_each_online_cpu(cpu) {
24b2e73f9700e06 Breno Leitao 2026-04-01  191  		if (i >= n_threads)
24b2e73f9700e06 Breno Leitao 2026-04-01  192  			break;
24b2e73f9700e06 Breno Leitao 2026-04-01  193  
24b2e73f9700e06 Breno Leitao 2026-04-01  194  		ctxs[i].cpu = cpu;
24b2e73f9700e06 Breno Leitao 2026-04-01  195  		ctxs[i].items = wq_items;
24b2e73f9700e06 Breno Leitao 2026-04-01  196  		init_completion(&ctxs[i].work_done);
24b2e73f9700e06 Breno Leitao 2026-04-01  197  
24b2e73f9700e06 Breno Leitao 2026-04-01  198  		tasks[i] = kthread_create(bench_kthread_fn, &ctxs[i],
24b2e73f9700e06 Breno Leitao 2026-04-01  199  					  "wq_bench/%d", cpu);
24b2e73f9700e06 Breno Leitao 2026-04-01  200  		if (IS_ERR(tasks[i])) {
24b2e73f9700e06 Breno Leitao 2026-04-01  201  			ret = PTR_ERR(tasks[i]);
24b2e73f9700e06 Breno Leitao 2026-04-01  202  			pr_err("test_workqueue: failed to create kthread %d: %d\n",
24b2e73f9700e06 Breno Leitao 2026-04-01  203  			       i, ret);
24b2e73f9700e06 Breno Leitao 2026-04-01  204  			/* Unblock threads waiting on start_comp before stopping them */
24b2e73f9700e06 Breno Leitao 2026-04-01  205  			complete_all(&start_comp);
24b2e73f9700e06 Breno Leitao 2026-04-01  206  			while (--i >= 0)
24b2e73f9700e06 Breno Leitao 2026-04-01  207  				kthread_stop(tasks[i]);
24b2e73f9700e06 Breno Leitao 2026-04-01  208  			goto out_free;
24b2e73f9700e06 Breno Leitao 2026-04-01  209  		}
24b2e73f9700e06 Breno Leitao 2026-04-01  210  
24b2e73f9700e06 Breno Leitao 2026-04-01  211  		kthread_bind(tasks[i], cpu);
24b2e73f9700e06 Breno Leitao 2026-04-01  212  		wake_up_process(tasks[i]);
24b2e73f9700e06 Breno Leitao 2026-04-01  213  		i++;
24b2e73f9700e06 Breno Leitao 2026-04-01  214  	}
24b2e73f9700e06 Breno Leitao 2026-04-01  215  
24b2e73f9700e06 Breno Leitao 2026-04-01  216  	/* Start timing and release all threads */
24b2e73f9700e06 Breno Leitao 2026-04-01  217  	start = ktime_get();
24b2e73f9700e06 Breno Leitao 2026-04-01  218  	complete_all(&start_comp);
24b2e73f9700e06 Breno Leitao 2026-04-01  219  
24b2e73f9700e06 Breno Leitao 2026-04-01  220  	/* Wait for all threads to finish the benchmark */
24b2e73f9700e06 Breno Leitao 2026-04-01  221  	wait_for_completion(&all_done_comp);
24b2e73f9700e06 Breno Leitao 2026-04-01  222  
24b2e73f9700e06 Breno Leitao 2026-04-01  223  	/* Drain any remaining work */
24b2e73f9700e06 Breno Leitao 2026-04-01  224  	flush_workqueue(bench_wq);
24b2e73f9700e06 Breno Leitao 2026-04-01  225  
24b2e73f9700e06 Breno Leitao 2026-04-01  226  	/* Ensure all kthreads have fully exited before module memory is freed */
24b2e73f9700e06 Breno Leitao 2026-04-01  227  	for (i = 0; i < n_threads; i++)
24b2e73f9700e06 Breno Leitao 2026-04-01  228  		kthread_stop(tasks[i]);
24b2e73f9700e06 Breno Leitao 2026-04-01  229  
24b2e73f9700e06 Breno Leitao 2026-04-01  230  	end = ktime_get();
24b2e73f9700e06 Breno Leitao 2026-04-01  231  	elapsed_us = ktime_us_delta(end, start);
24b2e73f9700e06 Breno Leitao 2026-04-01  232  
24b2e73f9700e06 Breno Leitao 2026-04-01  233  	/* Merge all per-thread latencies and sort for percentile calculation */
24b2e73f9700e06 Breno Leitao 2026-04-01  234  	j = 0;
24b2e73f9700e06 Breno Leitao 2026-04-01  235  	for (i = 0; i < n_threads; i++) {
24b2e73f9700e06 Breno Leitao 2026-04-01  236  		memcpy(&all_latencies[j], ctxs[i].latencies,
24b2e73f9700e06 Breno Leitao 2026-04-01  237  		       wq_items * sizeof(u64));
24b2e73f9700e06 Breno Leitao 2026-04-01  238  		j += wq_items;
24b2e73f9700e06 Breno Leitao 2026-04-01  239  	}
24b2e73f9700e06 Breno Leitao 2026-04-01  240  
24b2e73f9700e06 Breno Leitao 2026-04-01  241  	sort(all_latencies, total_items, sizeof(u64), cmp_u64, NULL);
24b2e73f9700e06 Breno Leitao 2026-04-01  242  
24b2e73f9700e06 Breno Leitao 2026-04-01  243  	pr_info("test_workqueue:   %-16s %llu items/sec\tp50=%llu\tp90=%llu\tp95=%llu ns\n",
24b2e73f9700e06 Breno Leitao 2026-04-01  244  		label,
24b2e73f9700e06 Breno Leitao 2026-04-01  245  		elapsed_us ? total_items * 1000000ULL / elapsed_us : 0,
24b2e73f9700e06 Breno Leitao 2026-04-01  246  		all_latencies[total_items * 50 / 100],
24b2e73f9700e06 Breno Leitao 2026-04-01  247  		all_latencies[total_items * 90 / 100],
24b2e73f9700e06 Breno Leitao 2026-04-01  248  		all_latencies[total_items * 95 / 100]);
24b2e73f9700e06 Breno Leitao 2026-04-01  249  
24b2e73f9700e06 Breno Leitao 2026-04-01  250  	ret = 0;
24b2e73f9700e06 Breno Leitao 2026-04-01  251  out_free:
24b2e73f9700e06 Breno Leitao 2026-04-01  252  	for (i = 0; i < n_threads; i++)
24b2e73f9700e06 Breno Leitao 2026-04-01  253  		kvfree(ctxs[i].latencies);
24b2e73f9700e06 Breno Leitao 2026-04-01  254  	kvfree(all_latencies);
24b2e73f9700e06 Breno Leitao 2026-04-01  255  	kfree(tasks);
24b2e73f9700e06 Breno Leitao 2026-04-01  256  	kfree(ctxs);
24b2e73f9700e06 Breno Leitao 2026-04-01  257  
24b2e73f9700e06 Breno Leitao 2026-04-01  258  	return ret;
24b2e73f9700e06 Breno Leitao 2026-04-01  259  }
24b2e73f9700e06 Breno Leitao 2026-04-01  260  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
