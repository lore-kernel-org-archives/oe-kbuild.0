Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465393;
	b=0vnJw/UGbSjsshu/dpy9T5V0BAAPfW7NYPclX3FSKloz5PK3tb1tsoOpl8OZJQxr/yzo
	 7llZMOWV/642yKGIog9nCDYINvJIUms5BIltybMxSWP3g/ZXZDaOQNAOGBhwrcF3uOFYq
	 GxRYjt2wxNJo2gaUiRX2KsUyT357JYthT379UIIr9xasFjvdo/FHqWhumyKnpDvEXFzC8
	 Tp579VteFLBEiuWpSPM6vH47SlaAirY1FUSsLF78E+IQdZnr9dYF5ekfRQ9DOVYzl8Aou
	 q4QuD2GT/DugX/roUVb5dMyiAepQ936sQl8hHk7Z4mv2OJD+wAZiNFv9WdcEYL+vLvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RHs7+07Q1dYacz7qUpwlegh6FIrl0FyKxFxDjXC9F3c=;
	b=VvuQeIlbEAfssTt9SiOZqHZIxOL9x21/pQaUqF9/mC550mavRGB010LUgZa7/BKkoW8K
	 sqX7qLOt/mNIdGChIiWMH1RWo2MbkjcLRcMKS9nRGVvQ1/LZbyiBD1cXjwvu6585GhWTY
	 OGm2LPLuy4LbNMBMWeAc+kW9tQVaqZ3glpTmWvkLNTnqsJWhBslQWm1peeySxVoxhcidz
	 /2tPmOOWCfRFGWLwfsaW0vhNvFQi4Dm/MzElMCH3nfmO8IL/+aKEhpeYUPB6A9bsdXs3W
	 4wAvAdxxtqRnWcT9WTi/BR0mmYZNsdI8TXil6hzvDeiy+jQwohSOONZPyHcQmca/8fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IfdG3p5E;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582B5606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 23:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IfdG3p5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797465392; x=1829001392;
  h=date:from:to:cc:subject:message-id;
  bh=RHs7+07Q1dYacz7qUpwlegh6FIrl0FyKxFxDjXC9F3c=;
  b=IfdG3p5EKeXOqfmFxOaNZnXY+oJ3TyMkIPtamxGj08iwgCSvqmYN5yoc
   /xgjiLY/W8msRMKobJIhRgQkWQYzpGLcYcAzXRyeJeDVBUM8jSf5SSL0W
   2fBmSMUqVV4dNgnjY1bLEp16Ei8pT/OOX6wNaCRoR/pI38cK0CiR4H0mM
   JS7dW1aQ9GYMOw1tSj93a37LI9kR0lNg8yXeBrTK+YHsE+anylSK4H8t/
   KsFWmv9nJed9tCpkaah61JyYmoovhX7IzIh5MB3/xfjvZrfOYvpXlfdQ9
   vmfhRgtomnuGjJVO0Htaf2kGHc1vTejDjE7szY4UuE0eZeewYZBGB4rLg
   g==;
X-CSE-ConnectionGUID: MmwjvHxiQHK3s4Dhl3mGsA==
X-CSE-MsgGUID: 0oaBCxZoTLWnlDRAZDru6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6523111"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6523111"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:56:31 -0800
X-CSE-ConnectionGUID: SP0YCEirRR2upmmmGJveWQ==
X-CSE-MsgGUID: +vzcbx7URCikRGZh3NPYDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17446753"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 15:56:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdyrD-000000003xp-2jb9;
	Wed, 16 Dec 2026 23:56:27 +0000
Date: Thu, 17 Dec 2026 00:56:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [paulmckrcu:dev 4/66] ERROR: modpost: vmlinux: local symbol
 'down_read_idle' was exported
Message-ID: <20261217005534.nIgB4kSm-lkp@intel.com>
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
head:   c834e2ed6918efd5fca0f780aa8b255e3f20f65e
commit: ff4423143abf17c5912a26c1b47bd2bb3923d238 [4/66] EXP locking/mutex: Add down_read_idle()
:::::: branch date: 5 hours ago
:::::: commit date: 5 days ago
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261217/20261217005534.nIgB4kSm-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217005534.nIgB4kSm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217005534.nIgB4kSm-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: vmlinux: local symbol 'yield' was exported
ERROR: modpost: vmlinux: local symbol 'yield_to' was exported
ERROR: modpost: vmlinux: local symbol 'sched_clock' was exported
ERROR: modpost: vmlinux: local symbol 'cpufreq_add_update_util_hook' was exported
ERROR: modpost: vmlinux: local symbol 'cpufreq_remove_update_util_hook' was exported
ERROR: modpost: vmlinux: local symbol 'avenrun' was exported
ERROR: modpost: vmlinux: local symbol 'complete' was exported
ERROR: modpost: vmlinux: local symbol 'complete_all' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_io' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_io_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_interruptible_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_killable' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_state' was exported
ERROR: modpost: vmlinux: local symbol 'wait_for_completion_killable_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'try_wait_for_completion' was exported
ERROR: modpost: vmlinux: local symbol 'completion_done' was exported
ERROR: modpost: vmlinux: local symbol '__init_swait_queue_head' was exported
ERROR: modpost: vmlinux: local symbol 'swake_up_locked' was exported
ERROR: modpost: vmlinux: local symbol 'swake_up_one' was exported
ERROR: modpost: vmlinux: local symbol 'swake_up_all' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_swait_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_swait_event' was exported
ERROR: modpost: vmlinux: local symbol 'finish_swait' was exported
ERROR: modpost: vmlinux: local symbol 'bit_waitqueue' was exported
ERROR: modpost: vmlinux: local symbol 'wake_bit_function' was exported
ERROR: modpost: vmlinux: local symbol '__wait_on_bit' was exported
ERROR: modpost: vmlinux: local symbol 'out_of_line_wait_on_bit' was exported
ERROR: modpost: vmlinux: local symbol 'out_of_line_wait_on_bit_timeout' was exported
ERROR: modpost: vmlinux: local symbol '__wait_on_bit_lock' was exported
ERROR: modpost: vmlinux: local symbol 'out_of_line_wait_on_bit_lock' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_bit' was exported
ERROR: modpost: vmlinux: local symbol 'wake_up_bit' was exported
ERROR: modpost: vmlinux: local symbol '__var_waitqueue' was exported
ERROR: modpost: vmlinux: local symbol 'init_wait_var_entry' was exported
ERROR: modpost: vmlinux: local symbol 'wake_up_var' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait_io' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait_timeout' was exported
ERROR: modpost: vmlinux: local symbol '__init_waitqueue_head' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_priority' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_priority_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'remove_wait_queue' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_sync_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked_sync_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_sync' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'init_wait_entry' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait_event' was exported
ERROR: modpost: vmlinux: local symbol 'do_wait_intr' was exported
ERROR: modpost: vmlinux: local symbol 'do_wait_intr_irq' was exported
ERROR: modpost: vmlinux: local symbol 'finish_wait' was exported
ERROR: modpost: vmlinux: local symbol 'autoremove_wake_function' was exported
ERROR: modpost: vmlinux: local symbol 'wait_woken' was exported
ERROR: modpost: vmlinux: local symbol 'woken_wake_function' was exported
ERROR: modpost: vmlinux: local symbol 'woken_wake_bit_function' was exported
ERROR: modpost: vmlinux: local symbol 'psi_memstall_enter' was exported
ERROR: modpost: vmlinux: local symbol 'psi_memstall_leave' was exported
ERROR: modpost: vmlinux: local symbol 'sched_autogroup_create_attach' was exported
ERROR: modpost: vmlinux: local symbol 'sched_autogroup_detach' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_is_locked' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_init_lockdep' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_lock_killable' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_interruptible_nested' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_io_nested' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_lock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_lock_interruptible' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_trylock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contended_release' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contended_release' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contended_release' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_dec_and_mutex_lock' was exported
ERROR: modpost: vmlinux: local symbol 'down' was exported
ERROR: modpost: vmlinux: local symbol 'down_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'down_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'down_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'up' was exported
ERROR: modpost: vmlinux: local symbol '__init_rwsem' was exported
ERROR: modpost: vmlinux: local symbol 'down_read' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_interruptible' was exported
>> ERROR: modpost: vmlinux: local symbol 'down_read_idle' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'down_write' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'up_read' was exported
ERROR: modpost: vmlinux: local symbol 'up_write' was exported
ERROR: modpost: vmlinux: local symbol 'downgrade_write' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_nested' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_killable_nested' was exported
ERROR: modpost: vmlinux: local symbol '_down_write_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_non_owner' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_nested' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_killable_nested' was exported
ERROR: modpost: vmlinux: local symbol 'up_read_non_owner' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_init_rwsem' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_free_rwsem' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_down_read' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_is_read_locked' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_down_write' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_up_write' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_up_read' was exported
ERROR: modpost: vmlinux: local symbol 'warn_bogus_irq_restore' was exported
ERROR: modpost: vmlinux: local symbol '__devm_mutex_init' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_destroy' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_recursion' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_register_key' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_on_prepare' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_on' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_off' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_init_map_type' was exported
ERROR: modpost: vmlinux: local symbol '__lockdep_no_validate__' was exported
ERROR: modpost: vmlinux: local symbol '__lockdep_no_track__' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_set_lock_cmp_fn' was exported
ERROR: modpost: vmlinux: local symbol 'lock_set_class' was exported
ERROR: modpost: vmlinux: local symbol 'lock_downgrade' was exported
ERROR: modpost: vmlinux: local symbol 'read_lock_is_recursive' was exported
ERROR: modpost: vmlinux: local symbol 'lock_acquire' was exported
ERROR: modpost: vmlinux: local symbol 'lock_release' was exported
ERROR: modpost: vmlinux: local symbol 'lock_sync' was exported
ERROR: modpost: vmlinux: local symbol 'lock_is_held_type' was exported
ERROR: modpost: vmlinux: local symbol 'lock_pin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_repin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_unpin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_sequence' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_unregister_key' was exported
ERROR: modpost: vmlinux: local symbol 'debug_check_no_locks_freed' was exported
ERROR: modpost: vmlinux: local symbol 'debug_check_no_locks_held' was exported
ERROR: modpost: vmlinux: local symbol 'debug_show_all_locks' was exported
ERROR: modpost: vmlinux: local symbol 'debug_show_held_locks' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_rcu_suspicious' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_trylock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irq_disable' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irq_enable' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irqsave_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'in_lock_functions' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_base_init' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_rt_mutex_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_killable' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol '__rt_mutex_init' was exported
ERROR: modpost: vmlinux: local symbol '__raw_spin_lock_init' was exported
ERROR: modpost: vmlinux: local symbol '__rwlock_init' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_update_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_remove_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_notifier' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
