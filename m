Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102860;
	b=W+ZssAdQM2HYa9hCe2K7veefckjFLEcwnXV0/PvSyhdp2HCr6itgv2Twf990oAZcoDHV
	 oVm7YVh/k21yN/ZCrXrnvORfGo+040bAwhRf++ZgtBZzXFiEpe48Ta4bEhU4URBxtbD/R
	 Tonm6B1YOpcuzF55WAfVeNoX5b4cJXhxL0fTTcXBQIiTV3w/RWZ1fuNMvqhWHocfQi7Hl
	 b+70mtWYrLm8fn9CTmU5pa5NZuo+IQcbQdWFQ3dRS6uJIQ8tbwwfj2Z7IIJ25hkfe/Fef
	 /VWcZ9Y9UoPMWXjnvg8b1iRytDxt4r+KQ6fK8OA0iMBlGhun/NQdFM7eFSMhvNQIFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fyTBdYLLu2j96YIcdNxvZls0Vc3zo9+SdFL9F5tgVHo=;
	b=h0a0rjJt/4fR0Uf6lREB8BhTEvkYkjtpFZsfuxOpIfoPOMYg4pKm3oDp26mLfV5gf03E
	 ukp7jtit0Z0b9w9sO+h20HbgkzlVRrcEp+kPvf9g+vLMH0qbGg+bzr1BnF7yeV8dC3+YA
	 TbXieCV1OKB9kJfS4sQOe57xy5RXrit/MuDMpAbph0nvOqf7suYjkuUoftSTN3ANQt3mT
	 i4N+rGghMnXyCohkwhBjxRlkYiVf07f+QFAGAwEZOIpOUHWlfKKlgAIJflLAKON0/wqwS
	 8HsrF2VSMZQbv/DqOCY0lxBCW5DbDNCOdbVp3heB6rJkWGELpD+0XnlgsQxNLDdWttQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ln06fJ5l;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D71606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 09:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ln06fJ5l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798102859; x=1829638859;
  h=date:from:to:cc:subject:message-id;
  bh=fyTBdYLLu2j96YIcdNxvZls0Vc3zo9+SdFL9F5tgVHo=;
  b=ln06fJ5liOzFj19fWbZa3PKZm5pX5FF71PE46ktp4XWBI0/nue2fYKwx
   IK8+Z0blLyZlr6wKUheTLN35JiSyfeeWPi/l05lBSALFZIxIRsDddCKy5
   naEawGFL73WtfYvaY+P43b/hJqrqfucnBJiMNkld6M6hCgG78DKuvJFGM
   LS0OC4OAXALK5nGQHASAZnGgkA7e+QhrtTMjdkjsqBrx89qe5izyhMiFT
   VgMyHTW8PuPwxPslz4F2okDxYs2nBjBvZ/Xrfb3R3hO2dvFMakASvzOYP
   A4IrWCNTwAPNNFnGJtPWZWnkeNbYn3bLQrvl/3mdPv5aF9BEXbOJ27DpS
   A==;
X-CSE-ConnectionGUID: HtaWUi1EQkSuhfAR74Znwg==
X-CSE-MsgGUID: 91MfsLCdQ8mcApLsonY8JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="6824948"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="6824948"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:00:59 -0800
X-CSE-ConnectionGUID: +Gntm+EmQXaoGPMNonRGaw==
X-CSE-MsgGUID: dp30IMI4RCC/iIMExH/VTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19204090"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 01:00:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgegx-000000001ll-1bpP;
	Thu, 24 Dec 2026 09:00:55 +0000
Date: Thu, 24 Dec 2026 09:59:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [axboe:io_uring-7.5 6/8] WARNING: modpost: vmlinux: section
 mismatch in reference: release_resource+0x20 (section: .text) ->
 iolatency_init (section: .init.text)
Message-ID: <20261224095715.u7SO87QT-lkp@intel.com>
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
:::::: Manual check reason: "loongarch: modpost section mismatch, likely toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Matyas Hurtik <matyas.hurtik@cdn77.com>
CC: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-7.5
head:   e7b9098db8b18fb4371855c8917f11a6a042a2d6
commit: 9a7d6da4783b4c4c66aba968ba07dd1e9c851c3b [6/8] io_uring: announce the local task_work that a run leaves behind
:::::: branch date: 30 hours ago
:::::: commit date: 30 hours ago
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224095715.u7SO87QT-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224095715.u7SO87QT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224095715.u7SO87QT-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: release_resource+0x20 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: remove_resource+0x20 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adjust_resource+0x28 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: devm_request_resource+0x60 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: insert_resource_expand_to_fit+0x30 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __request_region+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __request_region+0x180 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __release_region+0x4c (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: release_child_resources+0x20 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: request_resource_conflict+0x24 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: allocate_resource+0x74 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: allocate_resource+0x160 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: insert_resource_conflict+0x24 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __cond_resched_rwlock_write+0x64 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: torture_rwlock_write_lock+0x18 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __sync_rcu_exp_select_node_cpus+0x2d8 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_rcu_utilization+0x28 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_barrier.part.0+0xe0 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: update_process_times+0x7c (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: clockevents_unbind+0x44 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __ftrace_trace_stack+0x2d0 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: check_stack+0xe0 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: filter_pred_fn_call+0x7e4 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __trace_eprobe_create+0x7bc (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: page_cache_prev_miss+0xb8 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: vm_mmap+0xd0 (section: .text) -> kyber_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ksys_mmap_pgoff+0xb8 (section: .text) -> kyber_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __vmalloc_node_range_noprof+0x16c (section: .text) -> kyber_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_track_prepare+0x38 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: save_stack+0x7c (section: .text) -> ioc_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: unregister_binfmt+0x20 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __register_binfmt+0x30 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: add_master_key+0x100 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_remove_key+0xec (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: fscrypt_ioctl_get_key_status+0xe8 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: fscrypt_verify_key_added+0x6c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: setup_file_encryption_key.constprop.0+0x74 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: setup_file_encryption_key.constprop.0+0x118 (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: proc_register+0x138 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: remove_proc_entry+0x40 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __remove_proc_subtree+0x150 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: remove_proc_subtree+0x3c (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: proc_remove+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_insert_extent+0x14c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_cache_extent+0xbc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_remove_extent+0xa8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_clear_inode_es+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_remove_pending+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_insert_delayed_extent+0x16c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_buffered_write_iter+0x8c (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __ext4_iget+0xb24 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_new_inode_pa+0x330 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_discard_group_preallocations+0x2d8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_release_context+0x2fc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_discard_preallocations+0xb4 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mkdir+0xf4 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_init_journal_params+0x48 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_put_super+0x90 (section: .text) -> kyber_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __ext4_fill_super+0x880 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __ext4_fill_super+0x13b0 (section: .text) -> kyber_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_attr_store+0xe4 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: add_transaction_credits+0x190 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: start_this_handle+0x26c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_wait_updates+0xc0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_lock_updates+0x38 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_lock_updates+0xa0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_unlock_updates+0x54 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: journal_unmap_buffer+0x54 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x58 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x110 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x180 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x1b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x2d0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x3f0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x5b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x6d8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x8c8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x140c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: count_tags+0x44 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_one_pass+0x2c8 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0xa4 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0x148 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0x17c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_clear_err+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_ack_err+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_fc_begin_commit+0x94 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_start_commit+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kjournald2+0x94 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kjournald2+0x128 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kjournald2+0x194 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kjournald2+0x208 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_abort+0x38 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_mark_journal_empty+0xf4 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_destroy+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_destroy+0xf0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_destroy+0x204 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_log_start_commit+0x28 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_fc_end_commit+0x44 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_next_log_block+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_flush+0x38 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_flush+0x15c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_update_sb_log_tail+0xfc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_update_log_tail+0x88 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_load+0x284 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_init_transaction_limits+0x68 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: fuse_cache_write_iter+0xc8 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fuse_ext_map_write_iter+0x44 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: udf_reconfigure+0x50 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dtSplitUp+0x304 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: gfs2_evict_inode+0x2b4 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: f2fs_ioc_reserve_dev_alias+0x480 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __destroy_extent_node+0x74 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __shrink_extent_tree+0x134 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __update_extent_tree_range+0x1b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __drop_extent_tree+0x44 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: f2fs_init_read_extent_tree+0x19c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keyring_destroy+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keyring_instantiate+0x50 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: key_free_user_ns+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rsassa_pkcs1_create+0x254 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ecdsa_x962_create+0x194 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ecdsa_p1363_create+0x194 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pkcs7_parse_message+0x25c (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: blk_mq_alloc_queue+0xb4 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: AA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: AA_wlock+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_AA2+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_AA3+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_ABBA1+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_chaincache_ABBA1+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_ABBA3+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rlock_ABBA3+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBA_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBA_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBA_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCA_wlock+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
