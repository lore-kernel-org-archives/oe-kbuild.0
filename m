Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424317;
	b=SXiEcMPl1EefdXpzNTEK2pwomFAsyPZW+SJ+AIPTpK0hkaRSaK5Nu1IRfnb47FycHBfj
	 CAs+M4XwIiJMIGZou1S8sJQWPXX633D394NH+m/j7X4oSE9Hk4eQKnN6FtopghEaA9uFm
	 rf5c7+yE4HBKMoaXIYH61fAqg9y/ILEsGZMtadZ8Mxw2wjSpd4VtO0J7XzmThhtfkx5Vw
	 SAq42ZWk8FCDZG3Rxf9pMKzNHMjbvmZQZ734s3oh+skwh13Bpqv6670q6gissd8WtOp4d
	 NoIMzoIJE31wrKfOSRr8Q5pliPclMYW+LMEBYOjrIGAnpnZhoiukTAZVbhUTLk5NJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424317;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9JpsdHjf9unVT8yFJfZUilS71V8ODcR1v0u0uUOl2Uw=;
	b=lO5Mbqb3EaMnV3AFuxjT1rL3es4Utbu/6UD43oNSqCYe9iD+trzHrFZ/hwEw6eJphff9
	 EF1P5mYnaD65vPaB/JkWDgfpWwjWz9JJPQ1sSfq6/V6D4SLoTBBUpVkxRvYMvddF8AlC9
	 +wh0QdpVzTNQnfZeA6COTJIq3SW/Ui5bdjbFLU7oaWyMXtCQxlxM7Lqu4iGSThF1OfiqR
	 TE7niLP7N/CWUoGah1qvpt/XrZZzb922SyPzEFHTWWo7LpzSnMcgrYBywfqiWJsaFdh4o
	 VEfY1kQUcqloQTMzx/9r/JOjKng5AVagmDViiSJBb/oPscBO5C6mfRMm86CiBoc2J7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="I6KX9F/o";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12D0606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 12:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6KX9F/o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797424315; x=1828960315;
  h=date:from:to:cc:subject:message-id;
  bh=9JpsdHjf9unVT8yFJfZUilS71V8ODcR1v0u0uUOl2Uw=;
  b=I6KX9F/oFj35+TDa2HH+dZsuUZMCFf9GsutTU4VE4X1V4j8dPWk2ifNc
   tHkcbdfDxOZZHXBSwKDCuo6Nxh8hyNG3FjKb7ULenCwELby9eyJLUnq79
   wcW9cUUrSiWyfEsT3Gx1myKX+UscFZsBRc9Tsz89sjoMpapVrJvPVPxUo
   GwKki/LwU/e9ZcrSZFdi7ulqkxNeQni4WMIWK3Qxit31lZplyUD4jQTPe
   MEbIOtudl+hpTX8E040VLgqcrYlE8e8jPAhu9MotOt9ikE4RVAbaT9XRs
   5d5HlXtSrBktInE4nvK03w8MzhU3lnko8nWIcEH7FvpXGQXFGXVtos5BA
   A==;
X-CSE-ConnectionGUID: CZcL+b9DT/ed2rXFdTK7ig==
X-CSE-MsgGUID: S+7gCXAnSIGYQ+duEIppiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509844"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509844"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:31:55 -0800
X-CSE-ConnectionGUID: 4ryPlafbQ2+HeasrdJg4WQ==
X-CSE-MsgGUID: fMlyXN6vRXCmTeJhT7R9Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17180766"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 16 Dec 2026 04:31:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdoAi-000000003k1-0OnS;
	Wed, 16 Dec 2026 12:31:52 +0000
Date: Wed, 16 Dec 2026 13:31:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 1750/21353] ERROR: modpost: vmlinux:
 local symbol 'hazptr_percpu_slots' was exported
Message-ID: <20261216132447.UCkRpbpX-lkp@intel.com>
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
TO: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
CC: "Paul E. McKenney" <paulmck@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
commit: c17cd0a8e176d7fae69ebd94d3d128f783b0a6e2 [1750/21353] hazptr: Implement Hazard Pointers
:::::: branch date: 21 hours ago
:::::: commit date: 6 weeks ago
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216132447.UCkRpbpX-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216132447.UCkRpbpX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216132447.UCkRpbpX-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

   ERROR: modpost: vmlinux: local symbol 'system_bh_wq' was exported
   ERROR: modpost: vmlinux: local symbol 'system_bh_highpri_wq' was exported
   ERROR: modpost: vmlinux: local symbol 'system_dfl_long_wq' was exported
   ERROR: modpost: vmlinux: local symbol '__init_work' was exported
   ERROR: modpost: vmlinux: local symbol 'destroy_work_on_stack' was exported
   ERROR: modpost: vmlinux: local symbol 'destroy_delayed_work_on_stack' was exported
   ERROR: modpost: vmlinux: local symbol 'queue_work_on' was exported
   ERROR: modpost: vmlinux: local symbol 'queue_work_node' was exported
   ERROR: modpost: vmlinux: local symbol 'delayed_work_timer_fn' was exported
   ERROR: modpost: vmlinux: local symbol 'queue_delayed_work_on' was exported
   ERROR: modpost: vmlinux: local symbol 'mod_delayed_work_on' was exported
   ERROR: modpost: vmlinux: local symbol 'queue_rcu_work' was exported
   ERROR: modpost: vmlinux: local symbol '__flush_workqueue' was exported
   ERROR: modpost: vmlinux: local symbol 'drain_workqueue' was exported
   ERROR: modpost: vmlinux: local symbol 'flush_work' was exported
   ERROR: modpost: vmlinux: local symbol 'flush_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'flush_rcu_work' was exported
   ERROR: modpost: vmlinux: local symbol 'cancel_work' was exported
   ERROR: modpost: vmlinux: local symbol 'cancel_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'disable_work' was exported
   ERROR: modpost: vmlinux: local symbol 'disable_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'enable_work' was exported
   ERROR: modpost: vmlinux: local symbol 'disable_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'disable_delayed_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'enable_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'execute_in_process_context' was exported
   ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_noprof' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_alloc_workqueue_noprof' was exported
   ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_lockdep_map' was exported
   ERROR: modpost: vmlinux: local symbol 'destroy_workqueue' was exported
   ERROR: modpost: vmlinux: local symbol 'workqueue_set_max_active' was exported
   ERROR: modpost: vmlinux: local symbol 'current_work' was exported
   ERROR: modpost: vmlinux: local symbol 'current_is_workqueue_mem_reclaim' was exported
   ERROR: modpost: vmlinux: local symbol 'workqueue_congested' was exported
   ERROR: modpost: vmlinux: local symbol 'work_busy' was exported
   ERROR: modpost: vmlinux: local symbol 'set_worker_desc' was exported
   ERROR: modpost: vmlinux: local symbol '__warn_flushing_systemwide_wq' was exported
   ERROR: modpost: vmlinux: local symbol 'init_pid_ns' was exported
   ERROR: modpost: vmlinux: local symbol 'put_pid' was exported
   ERROR: modpost: vmlinux: local symbol 'find_pid_ns' was exported
   ERROR: modpost: vmlinux: local symbol 'find_vpid' was exported
   ERROR: modpost: vmlinux: local symbol 'pid_task' was exported
   ERROR: modpost: vmlinux: local symbol 'get_task_pid' was exported
   ERROR: modpost: vmlinux: local symbol 'get_pid_task' was exported
   ERROR: modpost: vmlinux: local symbol 'find_get_pid' was exported
   ERROR: modpost: vmlinux: local symbol 'pid_nr_ns' was exported
   ERROR: modpost: vmlinux: local symbol 'pid_vnr' was exported
   ERROR: modpost: vmlinux: local symbol '__task_pid_nr_ns' was exported
   ERROR: modpost: vmlinux: local symbol 'task_active_pid_ns' was exported
   ERROR: modpost: vmlinux: local symbol 'find_ge_pid' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_byte' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_byte' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_byte' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_short' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_short' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_short' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_ushort' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_ushort' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_ushort' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_int' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_int' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_int' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_uint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_uint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_uint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_long' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_long' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_long' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_ulong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_ulong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_ulong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_ullong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_ullong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_ullong' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_hexint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_hexint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_hexint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_uint_minmax' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_charp' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_charp' was exported
   ERROR: modpost: vmlinux: local symbol 'param_free_charp' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_charp' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_bool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_bool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_bool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_bool_enable_only' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_bool_enable_only' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_invbool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_invbool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_invbool' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_bint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_bint' was exported
   ERROR: modpost: vmlinux: local symbol 'param_array_ops' was exported
   ERROR: modpost: vmlinux: local symbol 'param_set_copystring' was exported
   ERROR: modpost: vmlinux: local symbol 'param_get_string' was exported
   ERROR: modpost: vmlinux: local symbol 'param_ops_string' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_param_lock' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_param_unlock' was exported
>> ERROR: modpost: vmlinux: local symbol 'hazptr_percpu_slots' was exported
>> ERROR: modpost: vmlinux: local symbol '__hazptr_acquire' was exported
>> ERROR: modpost: vmlinux: local symbol 'hazptr_synchronize' was exported
>> ERROR: modpost: vmlinux: local symbol 'hazptr_chain_backup_slot' was exported
>> ERROR: modpost: vmlinux: local symbol 'hazptr_unchain_backup_slot' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_should_stop' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_should_park' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_freezable_should_stop' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_func' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_data' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_parkme' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_complete_and_exit' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_create_on_node' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_bind' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_create_on_cpu' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_unpark' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_park' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_stop' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_stop_put' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_affine_preferred' was exported
   ERROR: modpost: vmlinux: local symbol '__kthread_init_worker' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_worker_fn' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_node' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_cpu' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_queue_work' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_delayed_work_timer_fn' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_queue_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_flush_work' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_mod_delayed_work' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_cancel_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_cancel_delayed_work_sync' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_flush_worker' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_destroy_worker' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_use_mm' was exported
   ERROR: modpost: vmlinux: local symbol 'kthread_unuse_mm' was exported
   ERROR: modpost: vmlinux: local symbol 'net_ns_tree' was exported
   ERROR: modpost: vmlinux: local symbol '__ns_tree_remove' was exported
   ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register_unique_prio' was exported
   ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_unregister' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_atomic_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'atomic_notifier_call_chain' was exported
   ERROR: modpost: vmlinux: local symbol 'blocking_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'blocking_notifier_chain_register_unique_prio' was exported
   ERROR: modpost: vmlinux: local symbol 'blocking_notifier_chain_unregister' was exported
   ERROR: modpost: vmlinux: local symbol 'blocking_notifier_call_chain_robust' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_blocking_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'blocking_notifier_call_chain' was exported
   ERROR: modpost: vmlinux: local symbol 'raw_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'raw_notifier_chain_unregister' was exported
   ERROR: modpost: vmlinux: local symbol 'raw_notifier_call_chain_robust' was exported
   ERROR: modpost: vmlinux: local symbol 'raw_notifier_call_chain' was exported
   ERROR: modpost: vmlinux: local symbol 'srcu_notifier_chain_register' was exported
   ERROR: modpost: vmlinux: local symbol 'srcu_notifier_chain_unregister' was exported
   ERROR: modpost: vmlinux: local symbol 'srcu_notifier_call_chain' was exported
   ERROR: modpost: vmlinux: local symbol 'srcu_init_notifier_head' was exported
   ERROR: modpost: vmlinux: local symbol 'register_die_notifier' was exported
   ERROR: modpost: vmlinux: local symbol 'unregister_die_notifier' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_kobj' was exported
   ERROR: modpost: vmlinux: local symbol '__put_cred' was exported
   ERROR: modpost: vmlinux: local symbol 'get_task_cred' was exported
   ERROR: modpost: vmlinux: local symbol 'prepare_creds' was exported
   ERROR: modpost: vmlinux: local symbol 'commit_creds' was exported
   ERROR: modpost: vmlinux: local symbol 'abort_creds' was exported
   ERROR: modpost: vmlinux: local symbol 'cred_fscmp' was exported
   ERROR: modpost: vmlinux: local symbol 'prepare_kernel_cred' was exported
   ERROR: modpost: vmlinux: local symbol 'set_security_override' was exported
   ERROR: modpost: vmlinux: local symbol 'set_create_files_as' was exported
   ERROR: modpost: vmlinux: local symbol 'reboot_mode' was exported
   ERROR: modpost: vmlinux: local symbol 'emergency_restart' was exported
   ERROR: modpost: vmlinux: local symbol 'register_reboot_notifier' was exported
   ERROR: modpost: vmlinux: local symbol 'unregister_reboot_notifier' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_register_reboot_notifier' was exported
   ERROR: modpost: vmlinux: local symbol 'register_restart_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'unregister_restart_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_restart' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_halt' was exported
   ERROR: modpost: vmlinux: local symbol 'register_sys_off_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'unregister_sys_off_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_register_sys_off_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_register_power_off_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'devm_register_restart_handler' was exported
   ERROR: modpost: vmlinux: local symbol 'register_platform_power_off' was exported
   ERROR: modpost: vmlinux: local symbol 'unregister_platform_power_off' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_can_power_off' was exported
   ERROR: modpost: vmlinux: local symbol 'kernel_power_off' was exported
   ERROR: modpost: vmlinux: local symbol 'orderly_poweroff' was exported
   ERROR: modpost: vmlinux: local symbol 'orderly_reboot' was exported
   ERROR: modpost: vmlinux: local symbol '__hw_protection_trigger' was exported
   ERROR: modpost: vmlinux: local symbol 'async_schedule_node_domain' was exported
   ERROR: modpost: vmlinux: local symbol 'async_schedule_node' was exported
   ERROR: modpost: vmlinux: local symbol 'async_synchronize_full' was exported
   ERROR: modpost: vmlinux: local symbol 'async_synchronize_full_domain' was exported
   ERROR: modpost: vmlinux: local symbol 'async_synchronize_cookie_domain' was exported
   ERROR: modpost: vmlinux: local symbol 'async_synchronize_cookie' was exported
   ERROR: modpost: vmlinux: local symbol 'current_is_async' was exported
   ERROR: modpost: vmlinux: local symbol 'smpboot_register_percpu_thread' was exported
   ERROR: modpost: vmlinux: local symbol 'smpboot_unregister_percpu_thread' was exported
   ERROR: modpost: vmlinux: local symbol 'inc_ucount' was exported
   ERROR: modpost: vmlinux: local symbol 'dec_ucount' was exported
   ERROR: modpost: vmlinux: local symbol 'regset_get' was exported
   ERROR: modpost: vmlinux: local symbol 'regset_get_alloc' was exported
   ERROR: modpost: vmlinux: local symbol 'groups_alloc' was exported
   ERROR: modpost: vmlinux: local symbol 'groups_free' was exported
   ERROR: modpost: vmlinux: local symbol 'groups_sort' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
