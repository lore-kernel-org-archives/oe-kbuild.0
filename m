Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329328;
	b=2xMvf+jJRFI+rYjMVQuvLAAqDXMlLQn3UxWrLaFeDFfC/QSh6ckjDKjK0KWgMqZb221B
	 Com7I5J+Wca7ofAHVtHGQetx1Z2w7Ylr84JtOzmFHwTZT7FjdEpvtGL+Av9cITKbM7Q9I
	 r8uT4zBn0kKmQtQrW7fy7564vVytrzlNVH6oef0uzOtQz7fw0q+KHUzV9e6zikt6GBD8u
	 NmjD7VBARk+J1XV0gbPbeM4M2Y5sWeFjxTyNT9/h1mybjmBjKKtHf7nI+y6mviOwVIvAT
	 c2Pr25OqS5+45JcQU8rbiVUOA/SZrbgHzbB6mHtEELjlnANrdlrwx5owZ9fSaWaDeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329328;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TA8pVqcPMqyGK7OiiSrTj3TnAV4RWmfz/oLIPEQ4i/Q=;
	b=YEamLDph8dtCZcHVONu72z0u7mmsN34zqbX5L9qKd4vPhotngUN//vuW2qZHD9k1j/qh
	 LfxTK7eBSVbps7Iva3q7FL84FS8QtW8hfxoLTbo3QkHQBIPSO5uJmswcbxg+ggM/nyQ7u
	 OPFZJaVq20LxRFWVXSC6A9ESrAsA3YDVHKU0zmWLmoFVMyvEekwN3rcDwYAblN4phRPeG
	 6rDWzhlAMkxxyuYvDwLdKAXBc2rlQ/YZz4LVa7DHdjNgTy8XeO5RYL7kMed7+JuRVDv+o
	 ltrSGhkBCV9u2v3YJIp6hXiKNwC71K5wpKCYNadlVsPKxy9bbWF+gJhbCacvO3nOV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxnPhn5o;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F56606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 10:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxnPhn5o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797329328; x=1828865328;
  h=date:from:to:cc:subject:message-id;
  bh=TA8pVqcPMqyGK7OiiSrTj3TnAV4RWmfz/oLIPEQ4i/Q=;
  b=RxnPhn5oqfoqb+dwLuxX3jn5L+uicXbseP34fOjFqRsoDkZoIVOTyPuJ
   yi0zaDqOA4KcJGCOniUp7jBEwsFpDaLumP7KpmlyjtmbHfuYLLMwfj3w0
   fAoXe1ueWvbWWLfH32Sac4kfAQdCeB6YH/h/SzYquqouomKEqNwNH8hrY
   6MtDjWN9uhP3Q4xABwzJsfLh30y5OubJdGs+ax6slgNs1/6pZ7miDIeTZ
   4tO2ayH1yj2No2wcOAI3VlZ0HHB/2fb1S529fcC76TcvrIBhHEVpr92Yz
   FcZUNIKAhR4gBb/Cric/mSJ32RFEj9tBOj4vjPmsX+x7UG/h1r26EO+I/
   g==;
X-CSE-ConnectionGUID: rIOQZyXUSUa0sklOTlPKng==
X-CSE-MsgGUID: Et4LJ0X+TE2Is7PAHZS0ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6279108"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6279108"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:08:47 -0800
X-CSE-ConnectionGUID: 8e2Ze7NCQ+OB7jmjEgnoxg==
X-CSE-MsgGUID: xiFoFlO8R4qKp0wYHFVikA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16875465"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 15 Dec 2026 02:08:45 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPSc-000000003Ez-3Y27;
	Tue, 15 Dec 2026 10:08:42 +0000
Date: Tue, 15 Dec 2026 11:08:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 32/39]
 kernel/cpu.c:6176 onekick_boot() error: we previously assumed 'run->owner'
 could be null (see line 6161)
Message-ID: <20261215110633.OYGZhOdd-lkp@intel.com>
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
TO: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   83f98b953b03f1ea5a06ef1feca52db72fa3a87b
commit: 91a8959f8245773ec072d932baf107b36d833439 [32/39] cpu/hotplug: trim elastic boot preflight and measure the secondary wave
:::::: branch date: 3 hours ago
:::::: commit date: 3 days ago
config: x86_64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215110633.OYGZhOdd-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215110633.OYGZhOdd-lkp@intel.com/

smatch warnings:
kernel/cpu.c:6176 onekick_boot() error: we previously assumed 'run->owner' could be null (see line 6161)

vim +6176 kernel/cpu.c

edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5940) 
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5941) static bool __init onekick_boot(struct boot_ready *ctx, unsigned int max_cpus)
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5942) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5943) 	static struct cpumask intended __initdata;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  5944) 	static nodemask_t checked_nodes __initdata;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5945) 	const struct cpumask *primary = cpuhp_get_primary_thread_mask();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5946) 	unsigned int bp = get_boot_cpu_id(), left, cpu, first_sibling, inspected = 0;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5947) 	struct onekick_run *run;
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5948) 	const char *why;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5949) 	bool handled = false;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  5950) 	bool direct = elastic_direct_setup();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5951) 
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5952) 	if (owner_launch_requested)
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5953) 		pr_info("CPUHP owner request: version=1 owner_launch=1 onekick=%u ctrlprep=%u stageflow=%u kthprio=%u owner_shared=%u creators_requested=%u\n",
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5954) 			onekick_requested, ctrlprep_requested, stageflow_requested,
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5955) 			kthprio_requested, owner_shared_requested,
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5956) 			boot_kthread_creators_requested());
f855055c746233 Srivatsa S. Bhat (Microsoft  2026-12-10  5957) 	if (kthread_ahead_requested &&
f855055c746233 Srivatsa S. Bhat (Microsoft  2026-12-10  5958) 	    (!owner_launch_requested || !boot_kthread_creators_requested())) {
f855055c746233 Srivatsa S. Bhat (Microsoft  2026-12-10  5959) 		pr_info("CPUHP kthread ahead declined: requires owner launch and positive creator pool\n");
f855055c746233 Srivatsa S. Bhat (Microsoft  2026-12-10  5960) 		return false;
f855055c746233 Srivatsa S. Bhat (Microsoft  2026-12-10  5961) 	}
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  5962) 	if (cpuhp_elastic_requested() && (!kthread_ahead_requested || !owner_launch_requested))
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  5963) 		return onekick_decline("elastic requires owner-driven typed preparation");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5964) 	if (!onekick_requested) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5965) 		if (owner_launch_requested)
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5966) 			onekick_decline("owner launch requires single-kick");
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5967) 		return false;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5968) 	}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5969) 	if (owner_launch_requested &&
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5970) 	    (!ctrlprep_requested || stageflow_requested || kthprio_requested ||
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5971) 	     boot_ready_policy != BOOT_READY_PREP || !ctx->combined))
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  5972) 		return onekick_decline("owner requires combined prep, ctrlprep=1 and FIFO");
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5973) 	if (!ctx->pub)
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5974) 		return onekick_decline("publication policy, discovery or allocation unavailable");
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5975) 	if (ctx->flow)
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5976) 		return onekick_decline("rowflow selected");
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5977) 	if (ctrlprep_requested && stageflow_requested)
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5978) 		return onekick_decline("ctrlprep requires batched single-kick");
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  5979) 	if (kthprio_requested && (ctrlprep_requested || stageflow_requested))
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  5980) 		return onekick_decline("kthprio requires batched single-kick with BP PREPARE");
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5981) 	if (!cpuhp_smt_aware() || !topology_is_primary_thread(bp))
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5982) 		return onekick_decline("unsupported boot CPU or SMT topology");
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5983) 	why = x86_boot_onekick_blocker();
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5984) 	if (why)
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5985) 		return onekick_decline(why);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5986) 	left = max_cpus - min(max_cpus, num_online_cpus());
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5987) 	if (!left)
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5988) 		return onekick_decline("no secondary CPUs requested");
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5989) 	run = kzalloc_obj(*run);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  5990) 	if (!run)
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  5991) 		return onekick_decline("run allocation failed");
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5992) 	if (ctrlprep_requested) {
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5993) 		run->prep = kzalloc_obj(*run->prep);
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5994) 		if (!run->prep) {
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5995) 			pr_info("CPUHP ctrlprep declined: controller allocation failed\n");
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5996) 			goto free;
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5997) 		}
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5998) 		raw_spin_lock_init(&run->prep->lock);
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  5999) 	}
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6000) 	if (stageflow_requested) {
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6001) 		run->flow = kzalloc_obj(*run->flow);
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6002) 		if (!run->flow) {
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6003) 			onekick_decline("rolling staging allocation failed");
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6004) 			goto free;
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6005) 		}
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6006) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6007) 	if (trace_cpuhp_onekick_enabled() && trace_cpuhp_onekick_step_enabled()) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6008) 		run->samples = kvcalloc(nr_cpu_ids, sizeof(*run->samples), GFP_KERNEL);
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6009) 		if (!run->samples) {
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6010) 			onekick_decline("STARTING trace allocation failed");
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6011) 			goto free;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6012) 		}
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6013) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6014) 	cpumask_clear(&intended);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6015) 	for_each_cpu_and(cpu, cpu_present_mask, primary) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6016) 		if (cpu == bp)
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6017) 			continue;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6018) 		cpumask_set_cpu(cpu, &intended);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6019) 		if (!--left)
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6020) 			break;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6021) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6022) 	if (left) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6023) 		for_each_cpu_andnot(cpu, cpu_present_mask, primary) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6024) 			cpumask_set_cpu(cpu, &intended);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6025) 			if (!--left)
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6026) 				break;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6027) 		}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6028) 	}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6029) 	if (direct)
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6030) 		nodes_clear(checked_nodes);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6031) 	for_each_cpu(cpu, &intended) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6032) 		int nid;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6033) 
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6034) 		if (!cpu_possible(cpu)) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6035) 			onekick_decline("target CPU not possible");
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6036) 			goto free;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6037) 		}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6038) 		nid = cpu_to_node(cpu);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6039) 		if (direct && (nid < 0 || nid >= nr_node_ids)) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6040) 			onekick_decline("invalid target NUMA node");
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6041) 			goto free;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6042) 		}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6043) 		if ((!direct || !node_isset(nid, checked_nodes)) && try_online_node(nid)) {
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6044) 			pr_info("CPUHP onekick declined: CPU%u or its node unavailable\n", cpu);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6045) 			goto free;
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6046) 		}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6047) 		if (direct)
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6048) 			node_set(nid, checked_nodes);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6049) 		ctx->pub[cpu].child = nr_cpu_ids;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6050) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6051) 	ctx->pub[bp].child = nr_cpu_ids;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6052) 	cpu_maps_update_begin();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6053) 	cpus_write_lock();
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6054) 	if (cpu_hotplug_disabled || num_online_cpus() != 1) {
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6055) 		onekick_decline("hotplug disabled or not exclusively on the boot CPU");
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6056) 		goto unlock;
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6057) 	}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6058) 	if (direct && !nodes_subset(checked_nodes, node_online_map)) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6059) 		onekick_decline("target nodes changed before admission");
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6060) 		goto unlock;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6061) 	}
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6062) 	if (!onekick_callbacks_ok(run))
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6063) 		goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6064) 	if (owner_launch_requested && !ctrlprep_callbacks_ok())
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6065) 		goto unlock;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6066) 	for_each_cpu(cpu, &intended) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6067) 		struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6068) 		int parent;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6069) 
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6070) 		if (!cpu_bootable(cpu) || st->state != CPUHP_OFFLINE || st->fail != CPUHP_INVALID ||
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6071) 		    cpumask_test_cpu(cpu, &cpus_booted_once_mask)) {
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6072) 			pr_info("CPUHP onekick declined: CPU%u not fresh/bootable, state=%d fail=%d\n",
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6073) 				cpu, st->state, st->fail);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6074) 			goto unlock;
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6075) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6076) 		if (owner_launch_requested &&
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6077) 		    (cpu_to_node(cpu) < 0 || cpu_to_node(cpu) >= nr_node_ids)) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6078) 			onekick_decline("owner target has no valid NUMA shard");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6079) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6080) 		}
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6081) 		if (direct && !node_isset(cpu_to_node(cpu), checked_nodes)) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6082) 			onekick_decline("target node changed before admission");
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6083) 			goto unlock;
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6084) 		}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6085) 		if (cpumask_test_cpu(cpu, primary))
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6086) 			continue;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6087) 		parent = topology_get_primary_thread(cpu);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6088) 		if (parent < 0 || parent >= nr_cpu_ids || !cpumask_test_cpu(parent, primary) ||
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6089) 		    (parent != bp && !cpumask_test_cpu(parent, &intended)) ||
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6090) 		    ctx->pub[parent].child != nr_cpu_ids) {
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6091) 			pr_info("CPUHP onekick declined: CPU%u invalid or duplicate SMT parent %d\n",
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6092) 				cpu, parent);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6093) 			goto unlock;
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6094) 		}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6095) 		ctx->pub[parent].child = cpu;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6096) 	}
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6097) 	if (kthprio_requested) {
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6098) 		if (!boot_kthprio_start()) {
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6099) 			onekick_decline("kthread queue index unavailable");
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6100) 			goto unlock;
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6101) 		}
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6102) 		run->kthprio = true;
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6103) 	}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6104) 	if (owner_launch_requested) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6105) 		int ret;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6106) 
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6107) 		why = x86_boot_owner_blocker();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6108) 		if (why) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6109) 			onekick_decline(why);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6110) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6111) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6112) 		if (cpu_to_node(bp) < 0 || cpu_to_node(bp) >= nr_node_ids) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6113) 			onekick_decline("boot owner has no valid NUMA shard");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6114) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6115) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6116) 		run->owner = owner_alloc(ctx, run, &intended);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6117) 		if (!run->owner) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6118) 			onekick_decline("owner allocation failed");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6119) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6120) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6121) 		ret = x86_boot_owner_begin();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6122) 		if (ret) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6123) 			onekick_decline("architecture owner episode unavailable");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6124) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6125) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6126) 		run->owner->arch = true;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6127) 		ret = boot_kthread_creators_begin();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6128) 		if (ret) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6129) 			onekick_decline("boot kthread creator episode unavailable");
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6130) 			goto unlock;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6131) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6132) 		run->owner->creators = true;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6133) 		WRITE_ONCE(owner_boot_active, true);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6134) 		WRITE_ONCE(owner_episode_active, true);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6135) 		if (direct) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6136) 			secondary_wave.admitted = smp_boot_stamp();
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6137) 			pr_info("CPUHP owner fast setup: nodes=%u targets=%u sender_wq=0\n",
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6138) 				nodes_weight(checked_nodes), cpumask_weight(&intended));
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6139) 		}
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6140) 		pr_info("CPUHP owner admitted: version=1 owner_launch=1 owner_shared=%u creators_requested=%u\n",
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6141) 			cpuhp_owner_shared(), boot_kthread_creators_requested());
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6142) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6143) 	cpumask_set_cpu(bp, &run->full);
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6144) 	if (run->prep)
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6145) 		cpuhp_tasks_frozen = 0;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6146) 	ctx->pub_hv = run->hv;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6147) 	WRITE_ONCE(one_run, run);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6148) 	first_sibling = ctx->pub[bp].child;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6149) 	if (first_sibling < nr_cpu_ids) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6150) 		/* First SMT activation changes live mitigations outside the CPU writer. */
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6151) 		cpumask_set_cpu(first_sibling, &run->eligible);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6152) 		onekick_epoch(ctx, run, &intended);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6153) 		cpus_write_unlock();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6154) 		arch_smt_update();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6155) 		cpus_write_lock();
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6156) 		if (!cpumask_test_cpu(first_sibling, &run->full)) {
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6157) 			if (run->owner && run->owner->preseed_only)
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6158) 				owner_ahead_stop(run->owner, &intended);
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6159) 			goto finish;
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6160) 		}
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11 @6161) 		if (run->owner && run->owner->permanent &&
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6162) 		    run->owner->catalogue_generation != smpboot_elastic_generation()) {
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6163) 			elastic_reset_catalogue(run->owner, &intended);
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6164) 			if (!ctrlprep_callbacks_ok()) {
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6165) 				pr_warn("CPUHP elastic: new unsupported PREPARE provider; closing epoch\n");
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6166) 				goto finish;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6167) 			}
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6168) 		}
32957f9dbbbff7 Srivatsa S. Bhat (Microsoft  2026-12-11  6169) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6170) 	cpumask_and(&run->eligible, primary, &intended);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6171) 	if (direct && first_sibling < nr_cpu_ids)
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6172) 		secondary_wave.main_release = smp_boot_stamp();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6173) 	onekick_epoch(ctx, run, &intended);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6174) 	if (direct && first_sibling < nr_cpu_ids) {
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6175) 		secondary_wave.drained = smp_boot_stamp();
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12 @6176) 		secondary_wave.first_kick = READ_ONCE(run->owner->first_kick);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6177) 		secondary_wave.first_full = READ_ONCE(run->owner->first_full);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6178) 		if (cpumask_subset(&intended, &run->full))
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6179) 			secondary_wave.targets = cpumask_weight(&intended);
91a8959f824577 Srivatsa S. Bhat (Microsoft  2026-12-12  6180) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6181) finish:
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6182) 	if (run->kthprio)
bf9833e3c8c578 Srivatsa S. Bhat (Microsoft  2026-12-04  6183) 		boot_kthprio_stop();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6184) 	if (run->owner) {
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6185) 		owner_finish(run->owner, &intended);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6186) 		boot_kthread_creators_end();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6187) 		run->owner->creators = false;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6188) 		x86_boot_owner_end();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6189) 		run->owner->arch = false;
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6190) 		WRITE_ONCE(owner_episode_active, false);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6191) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6192) 	relay_boot_cohort_published(&intended);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6193) 	page_alloc_boot_cohort_done();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6194) 	sched_finish_onekick();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6195) 	cpumask_andnot(&run->blocked, &intended, &run->full);
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6196) 	if (run->owner && !cpumask_empty(&run->blocked))
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6197) 		WRITE_ONCE(owner_boot_active, false);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6198) 	cpus_write_unlock();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6199) 	for_each_cpu(cpu, &run->blocked) {
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6200) 		struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6201) 		struct x86_pub_target *p = &ctx->pub[cpu];
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6202) 
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6203) 		inspected++;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6204) 		onekick_event(cpu, ONE_INSPECT, st->result ? st->result : -EHOSTDOWN);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6205) 		if (cpu_online(cpu) && _cpu_down(cpu, 0, CPUHP_OFFLINE))
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6206) 			panic("CPUHP onekick: CPU%u could not roll back", cpu);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6207) 		kfree(p->hv_input);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6208) 		vfree(p->hv_assist);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6209) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6210) 	arch_smt_update();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6211) 	cpus_write_lock();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6212) 	pr_info("CPUHP onekick: intended=%u kicked=%u full=%u failed=%u inspected=%u\n",
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6213) 		cpumask_weight(&intended), run->sent, cpumask_weight(&run->full) - 1,
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6214) 		cpumask_weight(&run->blocked), inspected);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6215) 	pr_info("CPUHP onekick assets: caps=%u inputs=%u assists=%u mapped=%u enabled=%u\n",
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6216) 		cpumask_weight(&run->caps), cpumask_weight(&run->inputs),
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6217) 		cpumask_weight(&run->assists), cpumask_weight(&run->mapped),
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6218) 		cpumask_weight(&run->enabled));
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6219) 	pr_info("CPUHP onekick stimer: admitted=%u registered=%u\n",
326e3d530bf39b Srivatsa S. Bhat (Microsoft  2026-12-02  6220) 		run->stimer, cpumask_weight(&run->stimer_registered));
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6221) 	if (run->prep && !run->owner) {
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6222) 		struct ctrlprep *p = run->prep;
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6223) 
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6224) 		pr_info("CPUHP ctrlprep: started=%u prepared=%u remote=%u peak=%u failed=%u\n",
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6225) 			p->started, p->prepared, p->remote, p->peak, p->failed);
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6226) 	}
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6227) 	if (run->flow) {
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6228) 		struct stageflow *f = run->flow;
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6229) 
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6230) 		pr_info("CPUHP stageflow: posted=%u picked=%u remote=%u peak=%u max_posts=%u\n",
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6231) 			f->posted, f->picked, f->remote, f->peak, f->max_posts);
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6232) 	}
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6233) 	WRITE_ONCE(one_run, NULL);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6234) 	handled = true;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6235) unlock:
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6236) 	if (run->owner && run->owner->creators)
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6237) 		boot_kthread_creators_end();
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6238) 	if (run->owner && run->owner->arch)
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6239) 		x86_boot_owner_end();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6240) 	cpus_write_unlock();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6241) 	cpu_maps_update_done();
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6242) free:
1cf6f2debd7de7 Srivatsa S. Bhat (Microsoft  2026-12-10  6243) 	owner_free(run->owner);
8548b459381eae Srivatsa S. Bhat (Microsoft  2026-12-03  6244) 	kfree(run->prep);
078eb474bc8bf2 Srivatsa S. Bhat (Microsoft  2026-12-02  6245) 	kfree(run->flow);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6246) 	kvfree(run->samples);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6247) 	kfree(run);
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6248) 	return handled;
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6249) }
edc8bc0d43c4fe Srivatsa S. Bhat (Microsoft  2026-12-02  6250) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
