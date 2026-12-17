Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506463;
	b=daK0WR0g8Qwk/zuiTapPrq6oth7TM7UJa92ASJDfH1028i28k731RT7uKvDBlM7luf/c
	 AUEeWvaCbvb65H0sxMJqIcOKmZT783qc+P4LTLbwAog1Q8tSLrlArV4FP6aqTO9l2gSeO
	 GTre9n2jsdX4LdSvW1ODjsQPLbxhhlmrZNL9lhI2XIAygaQDKb+IsvnK3OCckriaEfXSH
	 xWe4cFWivf81V+cEMsLLGeJEqNE0eM+HrtwmQAeWorHt/TZhzF7oWQ3Qt3CxfIpG6SR//
	 N+YdxnMCi9nbMrf9HYTlbUNiXov9GmWKqXUztDJ3Z5nXt2DIKNjCsK1gdBa6epJpkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506463;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zbgLQ/qg6ejIOu/zbNfMUT1B08g8IT/fK7QEq7HA9d4=;
	b=mnaSIhBvltIG1REfP3CKf4vbAdyAma9j5OKpWMwkYFgzywKG4wuaMv/41tk4a2D0LGwG
	 Ok8Kgo0Nycm71IXfJuANH2uGm84EjGCo2N6nrcz9XHsBEIXfbt3XodvB+Gz58ROvkcpEV
	 gFc+4aZ1eOImTCJ2YbAAx2a4vYXUv+0GXTVfh3MAhzRBRlAs+JLmrwe1wH3qe6Zzs0qAG
	 D7t9vH8N8YmWBsRXnqzHqHOani/0kz/7JKimL57P9mpeUItUyAhMtDMp5DiuApmXuYGln
	 VTTJEXVfTSzG8VXEehcBiShRZjqspgXHH7b4Rw3CuIh3oOjn6RTx4wHqtIWEIeypqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Smoo4ksj;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45179606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 11:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45179606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Smoo4ksj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797506462; x=1829042462;
  h=date:from:to:cc:subject:message-id;
  bh=4SM/C2nWuMnygBYiJk/xX0RGfdRM7k7OQFT1mhvb6yo=;
  b=Smoo4ksjpe5p++e0P2PBiD8/R/5W/teMOjDuhuRc2RdOCtroVR/5EL/n
   mkI0mcvYni+Py45xLZrxmMxIlAblwfmMSXiM/xARDwf/Lm/slXvItgwfs
   xR6+Kg2poS1+XrmuPhicKM9ac5AhxM2oZ1e1i1VGg8tjdSxCiH6oG/6hS
   YITy+OCRWpVsJbKOdnhBcsmcID7U99FcrnxFDzxaV9uRe0fTefp7iHHnI
   10+zL/ZSfgH2ARvhmHzWORqnZ9GQOXqGXIjUjO3SnXOh5IvDWfzy6lR+v
   U/wl/PwXcPjP+e4DUDf8QBuraVs+YbhzNQ0A7TLXXHhAQbO/B490ziu09
   A==;
X-CSE-ConnectionGUID: +jAMJIssTyWD5mnuxVHZpg==
X-CSE-MsgGUID: FdoRz73gT3SZVrnDqq7sQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1385321"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1385321"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:20:59 -0800
X-CSE-ConnectionGUID: m9MRqpXmT7mJSuLvhxnY0A==
X-CSE-MsgGUID: AxlgadyxTeWRpm8KIGttNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9159621"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 03:20:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe9XY-0000000048Z-0oUL;
	Thu, 17 Dec 2026 11:20:52 +0000
Date: Thu, 17 Dec 2026 12:20:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [paulmckrcu:dev 57/67] ERROR: modpost: vmlinux: local symbol
 'rcu_get_barrier_seq' was exported
Message-ID: <20261217121201.FyRihzKy-lkp@intel.com>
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
:::::: Manual check reason: "loongarch32: modpost local symbol was exported, likely ELF32 symbol index overflow with DWARF5"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Paul E. McKenney" <paulmck@kernel.org>

tree:   https://github.com/paulmckrcu/linux dev
head:   4cec396998846fdabf20311790ac58dcd0ef011e
commit: 65c291f744e3fa220e5f010668e93b5270ebd467 [57/67] rcuscale: Make rcu_barrier() batching visible
:::::: branch date: 8 hours ago
:::::: commit date: 5 days ago
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261217/20261217121201.FyRihzKy-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217121201.FyRihzKy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217121201.FyRihzKy-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: vmlinux: local symbol 'irq_domain_simple_ops' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_translate_onecell' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_translate_twocell' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_translate_twothreecell' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_reset_irq_data' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_disconnect_hierarchy' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_get_irq_data' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_set_hwirq_and_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_set_info' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_free_irqs_common' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_free_irqs_top' was exported
ERROR: modpost: vmlinux: local symbol '__irq_domain_alloc_irqs' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_push_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_pop_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_free_irqs' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_alloc_irqs_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_free_irqs_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_create_sim' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_create_sim_full' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_remove_sim' was exported
ERROR: modpost: vmlinux: local symbol 'devm_irq_domain_create_sim' was exported
ERROR: modpost: vmlinux: local symbol 'devm_irq_domain_create_sim_full' was exported
ERROR: modpost: vmlinux: local symbol 'get_cached_msi_msg' was exported
ERROR: modpost: vmlinux: local symbol '__msi_lock_descs' was exported
ERROR: modpost: vmlinux: local symbol '__msi_unlock_descs' was exported
ERROR: modpost: vmlinux: local symbol 'msi_domain_first_desc' was exported
ERROR: modpost: vmlinux: local symbol 'msi_next_desc' was exported
ERROR: modpost: vmlinux: local symbol 'msi_domain_get_virq' was exported
ERROR: modpost: vmlinux: local symbol 'msi_create_parent_irq_domain' was exported
ERROR: modpost: vmlinux: local symbol 'msi_domain_alloc_irqs_range' was exported
ERROR: modpost: vmlinux: local symbol 'msi_domain_free_irqs_all' was exported
ERROR: modpost: vmlinux: local symbol 'msi_device_has_isolated_msi' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_read_lock_sched_held' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_gp_is_normal' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_async_should_hurry' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_async_hurry' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_async_relax' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_gp_is_expedited' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_expedite_gp' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_unexpedite_gp' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_inkernel_boot_has_ended' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_lock_map' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_bh_lock_map' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_sched_lock_map' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_callback_map' was exported
ERROR: modpost: vmlinux: local symbol 'debug_lockdep_rcu_enabled' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_read_lock_held' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_read_lock_bh_held' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_read_lock_any_held' was exported
ERROR: modpost: vmlinux: local symbol 'wakeme_after_rcu' was exported
ERROR: modpost: vmlinux: local symbol '__wait_rcu_gp' was exported
ERROR: modpost: vmlinux: local symbol 'finish_rcuwait' was exported
ERROR: modpost: vmlinux: local symbol 'do_trace_rcu_torture_read' was exported
ERROR: modpost: vmlinux: local symbol 'torture_sched_setaffinity' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_cpu_stall_notifiers' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_cpu_stall_suppress' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_cpu_stall_suppress_at_boot' was exported
ERROR: modpost: vmlinux: local symbol 'get_completed_synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'call_rcu_tasks' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_rcu_tasks' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_barrier_tasks' was exported
ERROR: modpost: vmlinux: local symbol 'show_rcu_tasks_classic_gp_kthread' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_torture_stats_print' was exported
ERROR: modpost: vmlinux: local symbol 'get_rcu_tasks_gp_kthread' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_get_gp_data' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_rcu_tasks_rude' was exported
ERROR: modpost: vmlinux: local symbol 'show_rcu_tasks_rude_gp_kthread' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_rude_torture_stats_print' was exported
ERROR: modpost: vmlinux: local symbol 'get_rcu_tasks_rude_gp_kthread' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_rude_get_gp_data' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_trace_srcu_struct' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_tasks_trace_batches_completed' was exported
ERROR: modpost: vmlinux: local symbol 'init_srcu_struct_lockdep' was exported
ERROR: modpost: vmlinux: local symbol '__init_srcu_struct_fast' was exported
ERROR: modpost: vmlinux: local symbol '__init_srcu_struct_fast_updown' was exported
ERROR: modpost: vmlinux: local symbol '__init_srcu_struct_atomic' was exported
ERROR: modpost: vmlinux: local symbol 'cleanup_srcu_struct' was exported
ERROR: modpost: vmlinux: local symbol '__srcu_check_read_flavor' was exported
ERROR: modpost: vmlinux: local symbol '__srcu_read_lock' was exported
ERROR: modpost: vmlinux: local symbol '__srcu_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol '__srcu_read_lock_nmisafe' was exported
ERROR: modpost: vmlinux: local symbol '__srcu_read_unlock_nmisafe' was exported
ERROR: modpost: vmlinux: local symbol 'call_srcu' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_srcu_expedited' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_srcu' was exported
ERROR: modpost: vmlinux: local symbol 'get_state_synchronize_srcu' was exported
ERROR: modpost: vmlinux: local symbol 'start_poll_synchronize_srcu' was exported
ERROR: modpost: vmlinux: local symbol 'poll_state_synchronize_srcu' was exported
ERROR: modpost: vmlinux: local symbol 'srcu_barrier' was exported
ERROR: modpost: vmlinux: local symbol 'srcu_expedite_current' was exported
ERROR: modpost: vmlinux: local symbol 'srcu_batches_completed' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_srcu_atomic' was exported
ERROR: modpost: vmlinux: local symbol 'srcutorture_get_gp_data' was exported
ERROR: modpost: vmlinux: local symbol 'srcu_torture_stats_print' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_get_gpwrap_count' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_scheduler_active' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_get_gp_kthreads_prio' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_momentary_eqs' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_get_gp_seq' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_exp_batches_completed' was exported
>> ERROR: modpost: vmlinux: local symbol 'rcu_get_barrier_seq' was exported
ERROR: modpost: vmlinux: local symbol 'rcutorture_get_gp_data' was exported
ERROR: modpost: vmlinux: local symbol 'rcutorture_gather_gp_seqs' was exported
ERROR: modpost: vmlinux: local symbol 'rcutorture_format_gp_seqs' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_is_watching' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_set_gpwrap_lag' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_gp_slow_register' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_gp_slow_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_gp_set_torture_wait' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_force_quiescent_state' was exported
ERROR: modpost: vmlinux: local symbol 'call_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'get_completed_synchronize_rcu_full' was exported
ERROR: modpost: vmlinux: local symbol 'get_state_synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'get_state_synchronize_rcu_full' was exported
ERROR: modpost: vmlinux: local symbol 'start_poll_synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'start_poll_synchronize_rcu_full' was exported
ERROR: modpost: vmlinux: local symbol 'poll_state_synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'poll_state_synchronize_rcu_full' was exported
ERROR: modpost: vmlinux: local symbol 'cond_synchronize_rcu' was exported
ERROR: modpost: vmlinux: local symbol 'cond_synchronize_rcu_full' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_barrier' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_exp_jiffies_till_stall_check' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_jiffies_till_stall_check' was exported
ERROR: modpost: vmlinux: local symbol 'show_rcu_gp_kthreads' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_fwd_progress_check' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_stall_chain_notifier_register' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_stall_chain_notifier_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_rcu_expedited' was exported
ERROR: modpost: vmlinux: local symbol 'start_poll_synchronize_rcu_expedited' was exported
ERROR: modpost: vmlinux: local symbol 'start_poll_synchronize_rcu_expedited_full' was exported
ERROR: modpost: vmlinux: local symbol 'cond_synchronize_rcu_expedited' was exported
ERROR: modpost: vmlinux: local symbol 'cond_synchronize_rcu_expedited_full' was exported
ERROR: modpost: vmlinux: local symbol 'rcu_note_context_switch' was exported
ERROR: modpost: vmlinux: local symbol '__rcu_read_lock' was exported
ERROR: modpost: vmlinux: local symbol '__rcu_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'dmam_free_coherent' was exported
ERROR: modpost: vmlinux: local symbol 'dmam_alloc_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_map_phys' was exported
ERROR: modpost: vmlinux: local symbol 'dma_map_page_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_unmap_phys' was exported
ERROR: modpost: vmlinux: local symbol 'dma_unmap_page_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_map_sg_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_map_sgtable' was exported
ERROR: modpost: vmlinux: local symbol 'dma_unmap_sg_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_map_resource' was exported
ERROR: modpost: vmlinux: local symbol 'dma_unmap_resource' was exported
ERROR: modpost: vmlinux: local symbol '__dma_sync_single_for_cpu' was exported
ERROR: modpost: vmlinux: local symbol '__dma_sync_single_for_device' was exported
ERROR: modpost: vmlinux: local symbol '__dma_sync_sg_for_cpu' was exported
ERROR: modpost: vmlinux: local symbol '__dma_sync_sg_for_device' was exported
ERROR: modpost: vmlinux: local symbol '__dma_need_sync' was exported
ERROR: modpost: vmlinux: local symbol 'dma_need_unmap' was exported
ERROR: modpost: vmlinux: local symbol 'dma_get_sgtable_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_can_mmap' was exported
ERROR: modpost: vmlinux: local symbol 'dma_mmap_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_get_required_mask' was exported
ERROR: modpost: vmlinux: local symbol 'dma_alloc_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_free_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'dma_alloc_pages' was exported
ERROR: modpost: vmlinux: local symbol 'dma_free_pages' was exported
ERROR: modpost: vmlinux: local symbol 'dma_mmap_pages' was exported
ERROR: modpost: vmlinux: local symbol 'dma_alloc_noncontiguous' was exported
ERROR: modpost: vmlinux: local symbol 'dma_free_noncontiguous' was exported
ERROR: modpost: vmlinux: local symbol 'dma_vmap_noncontiguous' was exported
ERROR: modpost: vmlinux: local symbol 'dma_vunmap_noncontiguous' was exported
ERROR: modpost: vmlinux: local symbol 'dma_mmap_noncontiguous' was exported
ERROR: modpost: vmlinux: local symbol 'dma_pci_p2pdma_supported' was exported
ERROR: modpost: vmlinux: local symbol 'dma_set_mask' was exported
ERROR: modpost: vmlinux: local symbol 'dma_set_coherent_mask' was exported
ERROR: modpost: vmlinux: local symbol 'dma_addressing_limited' was exported
ERROR: modpost: vmlinux: local symbol 'dma_max_mapping_size' was exported
ERROR: modpost: vmlinux: local symbol 'dma_max_opt_mapping_size' was exported
ERROR: modpost: vmlinux: local symbol 'dma_get_merge_boundary' was exported
ERROR: modpost: vmlinux: local symbol 'dma_contiguous_get_area_by_idx' was exported
ERROR: modpost: vmlinux: local symbol 'dev_get_cma_area' was exported
ERROR: modpost: vmlinux: local symbol 'debug_dma_map_single' was exported
ERROR: modpost: vmlinux: local symbol 'debug_dma_mapping_error' was exported
ERROR: modpost: vmlinux: local symbol 'register_module_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'unregister_module_notifier' was exported
ERROR: modpost: vmlinux: local symbol '__module_put_and_kthread_exit' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_module_get' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_module_get' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_module_get' was exported
ERROR: modpost: vmlinux: local symbol 'module_refcount' was exported
ERROR: modpost: vmlinux: local symbol '__symbol_put' was exported
ERROR: modpost: vmlinux: local symbol 'symbol_put_addr' was exported
ERROR: modpost: vmlinux: local symbol '__module_get' was exported
ERROR: modpost: vmlinux: local symbol 'try_module_get' was exported
ERROR: modpost: vmlinux: local symbol 'module_put' was exported
ERROR: modpost: vmlinux: local symbol '__symbol_get' was exported
ERROR: modpost: vmlinux: local symbol '__request_module' was exported
ERROR: modpost: vmlinux: local symbol 'is_module_sig_enforced' was exported
ERROR: modpost: vmlinux: local symbol 'freezer_active' was exported
ERROR: modpost: vmlinux: local symbol 'freezing_slow_path' was exported
ERROR: modpost: vmlinux: local symbol '__refrigerator' was exported
ERROR: modpost: vmlinux: local symbol 'set_freezable' was exported
ERROR: modpost: vmlinux: local symbol 'stack_trace_print' was exported
ERROR: modpost: vmlinux: local symbol 'stack_trace_snprint' was exported
ERROR: modpost: vmlinux: local symbol 'stack_trace_save' was exported
ERROR: modpost: vmlinux: local symbol 'stack_trace_save_tsk' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
