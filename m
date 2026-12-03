Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336368;
	b=wgUcRgQKZ4HoT0bjrJ6tmcoTDo+S6/ncnwShvZ+Y7IQ3FIgDkklNbiTyzR5NApLMWO8r
	 DSPhUGPR/V3KD43ro0VBZLhaYivFfl33T1jV5BjzwNxLRAyJYodv0N3+4hvOOuVQXGM/4
	 bkRHtVmTdQ7UJzdLmCK8qvyQnzIuRdVaxbkVh8cc3iaWuaY4AmHw3SWNfa8Fd31zO7Oeg
	 N/6tXJk/ohqKkRz2TYO6XUNuQa/Y/apSOsZ521SxPondGRTD/zl2whSbn+gh2lwWcr2Jl
	 pu7Ze/HErp1fxPniQFSyYiWUiBxcgESYGowJ1jxXw7O4MssIB6ujt6EySRZ5bPFjwPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sgRunDH4RSoTvEMpanEpYFJXTtTcPBhwKKE3UHmIIvo=;
	b=ljbN/hPTJ/MQylPQZ4f9xWTBvjU46RzxwnFYQzkKmRzsdiDGwb/2/CtPEYsLSYryv0ze
	 q9RlLLPs35trz4g6n5Pyj8zOOz2Gk7ty0KZn6saVGCjXJdd5KoICXYEgeQEeGS1CupinQ
	 NEHFt7DIRS3e2kU0qJ6KYtnCcEJLcjJSmy8emdcx4XQHuEj9XeO0HWasW2NlL/YVU+NK0
	 o0CN0/gbUBBlKRBFXTOCUze21RVxfd4U3t6chCZAOgstOY57pO99lSL9zm/Q+0CE5VlYP
	 O1/54CERrNR5RGbeuKmaqsBfnnQv7dMgioKxPccI/la1wGLljWNRqgBLHl1s6g1jMaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwnP1aRj;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE42E606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE42E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwnP1aRj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796336368; x=1827872368;
  h=date:from:to:cc:subject:message-id;
  bh=sgRunDH4RSoTvEMpanEpYFJXTtTcPBhwKKE3UHmIIvo=;
  b=mwnP1aRjZcspqZIDAwFxfumZ0/SJCUqrfDYaUtZLguIGSoNIc2xWYifd
   lecua0TL3AwCnUdl3qkN3+URZPUDs0HbelPSCayu8+QakelkfsaktVuYP
   rpiccFe7SVVU0Z2nIiv7n4xb/1rHKT9lyFy6vBrpvshMHntzJAFKGWXV2
   yF/eE6qIaip9hGDo1w9gyOq5SJUQmk3w3qEBun+Uzi1N/Jt9AffeYOXMO
   yC0AtdUW8ntyoisCseqQ1JFU02Hs5Hrnzb+sU5escj3fjvb3eWobpvtOm
   kw1DOac+g2lc6w/lY1pT+Jg8LUBT3FhAcoX5pEgHrVKoBSG0L6AXj6EFl
   w==;
X-CSE-ConnectionGUID: taEAyGwQSimirAGntm774A==
X-CSE-MsgGUID: /87Lp8LCTDCUf85j69U8dQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5217594"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5217594"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:19:28 -0800
X-CSE-ConnectionGUID: 7Q/I5/fUQya/r7EsAz7dMg==
X-CSE-MsgGUID: 2v552uEfT2SSLksYdutF8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14297573"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 14:19:27 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZF9A-000000003zK-0Owy;
	Thu, 03 Dec 2026 22:19:24 +0000
Date: Thu, 03 Dec 2026 23:19:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: kernel/trace/synth_event_gen_test.c:53:15: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203231032.xYXvGxXX-lkp@intel.com>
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
TO: Magnus Lindholm <linmag7@gmail.com>
CC: Matt Turner <mattst88@gmail.com>

Hi Magnus,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: d1ee975398a357be8f56836a87ae55c51770e4f0 alpha: enable lockdep hardirq state tracking
date:   5 months ago
:::::: branch date: 5 hours ago
:::::: commit date: 5 months ago
config: alpha-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203231032.xYXvGxXX-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203231032.xYXvGxXX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d1ee975398a3 ("alpha: enable lockdep hardirq state tracking")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203231032.xYXvGxXX-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/trace/synth_event_gen_test.c:53:15: sparse: sparse: Initializer entry defined twice
   kernel/trace/synth_event_gen_test.c:53:15: sparse:   also defined here
   kernel/trace/synth_event_gen_test.c:144:15: sparse: sparse: Initializer entry defined twice
   kernel/trace/synth_event_gen_test.c:144:15: sparse:   also defined here
--
   kernel/trace/blktrace.c:547:14: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct blk_trace * @@
   kernel/trace/blktrace.c:547:14: sparse:     expected void *__tmp
   kernel/trace/blktrace.c:547:14: sparse:     got struct blk_trace *
   kernel/trace/blktrace.c:1884:14: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct blk_trace * @@
   kernel/trace/blktrace.c:1884:14: sparse:     expected void *__tmp
   kernel/trace/blktrace.c:1884:14: sparse:     got struct blk_trace *
>> kernel/trace/blktrace.c:673:14: sparse: sparse: Initializer entry defined twice
   kernel/trace/blktrace.c:673:14: sparse:   also defined here
   kernel/trace/blktrace.c:678:24: sparse: sparse: Initializer entry defined twice
   kernel/trace/blktrace.c:678:24: sparse:   also defined here
   kernel/trace/blktrace.c:682:24: sparse: sparse: Initializer entry defined twice
   kernel/trace/blktrace.c:682:24: sparse:   also defined here
   kernel/trace/blktrace.c:1906:14: sparse: sparse: Initializer entry defined twice
   kernel/trace/blktrace.c:1906:14: sparse:   also defined here
   kernel/trace/blktrace.c:1910:24: sparse: sparse: Initializer entry defined twice
   kernel/trace/blktrace.c:1910:24: sparse:   also defined here

vim +53 kernel/trace/synth_event_gen_test.c

9fe41efaca0841 Tom Zanussi             2020-01-29   40  
9fe41efaca0841 Tom Zanussi             2020-01-29   41  /*
9fe41efaca0841 Tom Zanussi             2020-01-29   42   * Test to make sure we can create a synthetic event, then add more
9fe41efaca0841 Tom Zanussi             2020-01-29   43   * fields.
9fe41efaca0841 Tom Zanussi             2020-01-29   44   */
9fe41efaca0841 Tom Zanussi             2020-01-29   45  static int __init test_gen_synth_cmd(void)
9fe41efaca0841 Tom Zanussi             2020-01-29   46  {
9fe41efaca0841 Tom Zanussi             2020-01-29   47  	struct dynevent_cmd cmd;
9fe41efaca0841 Tom Zanussi             2020-01-29   48  	u64 vals[7];
9fe41efaca0841 Tom Zanussi             2020-01-29   49  	char *buf;
9fe41efaca0841 Tom Zanussi             2020-01-29   50  	int ret;
9fe41efaca0841 Tom Zanussi             2020-01-29   51  
9fe41efaca0841 Tom Zanussi             2020-01-29   52  	/* Create a buffer to hold the generated command */
9fe41efaca0841 Tom Zanussi             2020-01-29  @53  	buf = kzalloc(MAX_DYNEVENT_CMD_LEN, GFP_KERNEL);
9fe41efaca0841 Tom Zanussi             2020-01-29   54  	if (!buf)
9fe41efaca0841 Tom Zanussi             2020-01-29   55  		return -ENOMEM;
9fe41efaca0841 Tom Zanussi             2020-01-29   56  
9fe41efaca0841 Tom Zanussi             2020-01-29   57  	/* Before generating the command, initialize the cmd object */
9fe41efaca0841 Tom Zanussi             2020-01-29   58  	synth_event_cmd_init(&cmd, buf, MAX_DYNEVENT_CMD_LEN);
9fe41efaca0841 Tom Zanussi             2020-01-29   59  
9fe41efaca0841 Tom Zanussi             2020-01-29   60  	/*
9fe41efaca0841 Tom Zanussi             2020-01-29   61  	 * Create the empty gen_synth_test synthetic event with the
9fe41efaca0841 Tom Zanussi             2020-01-29   62  	 * first 4 fields.
9fe41efaca0841 Tom Zanussi             2020-01-29   63  	 */
9fe41efaca0841 Tom Zanussi             2020-01-29   64  	ret = synth_event_gen_cmd_start(&cmd, "gen_synth_test", THIS_MODULE,
9fe41efaca0841 Tom Zanussi             2020-01-29   65  					"pid_t", "next_pid_field",
9fe41efaca0841 Tom Zanussi             2020-01-29   66  					"char[16]", "next_comm_field",
9fe41efaca0841 Tom Zanussi             2020-01-29   67  					"u64", "ts_ns",
9fe41efaca0841 Tom Zanussi             2020-01-29   68  					"u64", "ts_ms");
9fe41efaca0841 Tom Zanussi             2020-01-29   69  	if (ret)
9fe41efaca0841 Tom Zanussi             2020-01-29   70  		goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29   71  
9fe41efaca0841 Tom Zanussi             2020-01-29   72  	/* Use synth_event_add_field to add the rest of the fields */
9fe41efaca0841 Tom Zanussi             2020-01-29   73  
9fe41efaca0841 Tom Zanussi             2020-01-29   74  	ret = synth_event_add_field(&cmd, "unsigned int", "cpu");
9fe41efaca0841 Tom Zanussi             2020-01-29   75  	if (ret)
9fe41efaca0841 Tom Zanussi             2020-01-29   76  		goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29   77  
9fe41efaca0841 Tom Zanussi             2020-01-29   78  	ret = synth_event_add_field(&cmd, "char[64]", "my_string_field");
9fe41efaca0841 Tom Zanussi             2020-01-29   79  	if (ret)
9fe41efaca0841 Tom Zanussi             2020-01-29   80  		goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29   81  
9fe41efaca0841 Tom Zanussi             2020-01-29   82  	ret = synth_event_add_field(&cmd, "int", "my_int_field");
9fe41efaca0841 Tom Zanussi             2020-01-29   83  	if (ret)
9fe41efaca0841 Tom Zanussi             2020-01-29   84  		goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29   85  
9fe41efaca0841 Tom Zanussi             2020-01-29   86  	ret = synth_event_gen_cmd_end(&cmd);
9fe41efaca0841 Tom Zanussi             2020-01-29   87  	if (ret)
9fe41efaca0841 Tom Zanussi             2020-01-29   88  		goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29   89  
9fe41efaca0841 Tom Zanussi             2020-01-29   90  	/*
9fe41efaca0841 Tom Zanussi             2020-01-29   91  	 * Now get the gen_synth_test event file.  We need to prevent
9fe41efaca0841 Tom Zanussi             2020-01-29   92  	 * the instance and event from disappearing from underneath
9fe41efaca0841 Tom Zanussi             2020-01-29   93  	 * us, which trace_get_event_file() does (though in this case
9fe41efaca0841 Tom Zanussi             2020-01-29   94  	 * we're using the top-level instance which never goes away).
9fe41efaca0841 Tom Zanussi             2020-01-29   95  	 */
9fe41efaca0841 Tom Zanussi             2020-01-29   96  	gen_synth_test = trace_get_event_file(NULL, "synthetic",
9fe41efaca0841 Tom Zanussi             2020-01-29   97  					      "gen_synth_test");
9fe41efaca0841 Tom Zanussi             2020-01-29   98  	if (IS_ERR(gen_synth_test)) {
9fe41efaca0841 Tom Zanussi             2020-01-29   99  		ret = PTR_ERR(gen_synth_test);
9fe41efaca0841 Tom Zanussi             2020-01-29  100  		goto delete;
9fe41efaca0841 Tom Zanussi             2020-01-29  101  	}
9fe41efaca0841 Tom Zanussi             2020-01-29  102  
9fe41efaca0841 Tom Zanussi             2020-01-29  103  	/* Enable the event or you won't see anything */
9fe41efaca0841 Tom Zanussi             2020-01-29  104  	ret = trace_array_set_clr_event(gen_synth_test->tr,
9fe41efaca0841 Tom Zanussi             2020-01-29  105  					"synthetic", "gen_synth_test", true);
9fe41efaca0841 Tom Zanussi             2020-01-29  106  	if (ret) {
9fe41efaca0841 Tom Zanussi             2020-01-29  107  		trace_put_event_file(gen_synth_test);
9fe41efaca0841 Tom Zanussi             2020-01-29  108  		goto delete;
9fe41efaca0841 Tom Zanussi             2020-01-29  109  	}
9fe41efaca0841 Tom Zanussi             2020-01-29  110  
9fe41efaca0841 Tom Zanussi             2020-01-29  111  	/* Create some bogus values just for testing */
9fe41efaca0841 Tom Zanussi             2020-01-29  112  
9fe41efaca0841 Tom Zanussi             2020-01-29  113  	vals[0] = 777;			/* next_pid_field */
279eef0531928a Tom Zanussi             2020-02-14  114  	vals[1] = (u64)(long)"hula hoops";	/* next_comm_field */
9fe41efaca0841 Tom Zanussi             2020-01-29  115  	vals[2] = 1000000;		/* ts_ns */
9fe41efaca0841 Tom Zanussi             2020-01-29  116  	vals[3] = 1000;			/* ts_ms */
3c18a9be7c9d4f Steven Rostedt (VMware  2020-02-20  117) 	vals[4] = raw_smp_processor_id(); /* cpu */
279eef0531928a Tom Zanussi             2020-02-14  118  	vals[5] = (u64)(long)"thneed";	/* my_string_field */
9fe41efaca0841 Tom Zanussi             2020-01-29  119  	vals[6] = 598;			/* my_int_field */
9fe41efaca0841 Tom Zanussi             2020-01-29  120  
9fe41efaca0841 Tom Zanussi             2020-01-29  121  	/* Now generate a gen_synth_test event */
9fe41efaca0841 Tom Zanussi             2020-01-29  122  	ret = synth_event_trace_array(gen_synth_test, vals, ARRAY_SIZE(vals));
a4527fef9afe5c Shang XiaoJing          2022-11-17  123   free:
a4527fef9afe5c Shang XiaoJing          2022-11-17  124  	kfree(buf);
9fe41efaca0841 Tom Zanussi             2020-01-29  125  	return ret;
9fe41efaca0841 Tom Zanussi             2020-01-29  126   delete:
9fe41efaca0841 Tom Zanussi             2020-01-29  127  	/* We got an error after creating the event, delete it */
9fe41efaca0841 Tom Zanussi             2020-01-29  128  	synth_event_delete("gen_synth_test");
a4527fef9afe5c Shang XiaoJing          2022-11-17  129  	goto free;
9fe41efaca0841 Tom Zanussi             2020-01-29  130  }
9fe41efaca0841 Tom Zanussi             2020-01-29  131  

:::::: The code at line 53 was first introduced by commit
:::::: 9fe41efaca08416657efa8731c0d47ccb6a3f3eb tracing: Add synth event generation test module

:::::: TO: Tom Zanussi <zanussi@kernel.org>
:::::: CC: Steven Rostedt (VMware) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
