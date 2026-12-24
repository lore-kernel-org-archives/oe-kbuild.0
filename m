Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130171;
	b=A6o6Nh3x6x07hYga+9wTpwf2NhBBPJOxSS304byQ37RYKCfhVuF6PNWav8j43j3F5Kx+
	 u3k79lPW8rGhVict+R+Hub9sOzZz+7+nG6Wc+d8MEMDQruDdIi1TX9ohF3YxXHKDs6sUN
	 FzF56s15jMVoW76+fMtm6O7vYm0+d0et/Wgb93eO0eV1+/sD1fKO2hetO/y0bIDC+Wdpq
	 5+Lr8/1UNRBLdfDJ8XHMicbWMGAtssbSKeXDK5lknPSlW21qLyGZQnF4lXGnBgvtyPvxL
	 vlgSy7plyxGs9R+RY1zEgaxgDtNLl8+f9qCfzWOqXm7roK2IqP4OkpH6IzZEC/k90Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VySes7WkIuUSZtS0TkeH2ohu6t1n/3Nk7bkjWcbY2nk=;
	b=hmVyr46HOkTFqziqRrgOWg7b2qYdUEg+DM6trGEoDUniZp/NUID2JassI5rySIH2hx8g
	 iew66eDOzqOpc63fw1WAt69gnJ5XISXg7jJHHr+zvst+9TD02kF3Xr71BvUdNLwO+Wbuf
	 ZRknKAZzH7CzXG7MaZYOGZEkFaphbPml6fsAPbYK3azFnETH9mT+rjC+BBhxpL9kx0ZDq
	 1dB6hOlszZM2lU00KPfnx8nKqSfmDEHlMjA9s+9shI3vMzPIt1O7lAZ8R3RorMQFmEixr
	 ZftHtrxta5N806qsEwr92FVZtnRSZ8GRAzPgMLVc5KtfLGuKvI14e69AlLA38leuR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQirL+L1;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A7E606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 16:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQirL+L1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798130171; x=1829666171;
  h=date:from:to:cc:subject:message-id;
  bh=VySes7WkIuUSZtS0TkeH2ohu6t1n/3Nk7bkjWcbY2nk=;
  b=NQirL+L1bs04tKGwSbsPveIzJS36CZipHcedW4XSSVyfig2LfgSKLtSt
   PWD/sk7glQeL1aufkWbWOBWkrjNj671coVNGMW2AyAUWchXD5GAuin5X5
   b68rsutDK1eCB3iJB2NIpDVYSznsRr0kqztl1HuJFjSpFH3xBMF29L/6e
   qnugbZmkg1Gw/kIc6QOsUWlPpNjI0WWOhyd4okOoNdrVNw5cM3EdMXaG8
   r/IaGlDpgpYFGCy4t0bRnVMc0kmC14PQkQ8/6PKkks45XJwrxs7Jck2jz
   A5tbWr2+KhZqO9Bso1ovzSrnSRYC99K18J/uPa7F4m5eHGbio+JYCLmkn
   Q==;
X-CSE-ConnectionGUID: qB8tt7z1TXuaYeuQ5DSl0Q==
X-CSE-MsgGUID: popKkxhoQtu+LInn+n2/Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7211755"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7211755"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:36:10 -0800
X-CSE-ConnectionGUID: XXiB2q8FS3ySGdAUsG555w==
X-CSE-MsgGUID: suOo6SHQSJ+dBB6GRDDIvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19283260"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 08:36:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xglnP-000000001tv-0dEp;
	Thu, 24 Dec 2026 16:36:03 +0000
Date: Thu, 24 Dec 2026 17:35:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [axboe:io_uring-7.5 7/8] WARNING: modpost: vmlinux: section
 mismatch in reference: create_worker+0x54 (section: .text) -> ioc_exit
 (section: .exit.text)
Message-ID: <20261224173035.Nj7a1VUq-lkp@intel.com>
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
TO: Yun Wang <arsenova@a7snv.com>
CC: Jens Axboe <axboe@kernel.dk>
CC: Pavel Begunkov <asml.silence@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-7.5
head:   e7b9098db8b18fb4371855c8917f11a6a042a2d6
commit: 70cd010f372233edf428b085b96a17b889ca88f0 [7/8] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224173035.Nj7a1VUq-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224173035.Nj7a1VUq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224173035.Nj7a1VUq-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: release_resource+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: remove_resource+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adjust_resource+0x28 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: devm_request_resource+0x60 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: insert_resource_expand_to_fit+0x30 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __request_region+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __request_region+0x180 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __release_region+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: release_child_resources+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: request_resource_conflict+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: allocate_resource+0x74 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: allocate_resource+0x160 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: insert_resource_conflict+0x24 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: create_worker+0x54 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __cond_resched_rwlock_write+0x64 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: torture_rwlock_write_lock+0x18 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: register_trace_event+0xc4 (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: parse_probe_arg_imm+0x90 (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: vmpressure_register_event+0x60 (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __fput+0x1bc (section: .text) -> ioc_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: get_anon_bdev+0x30 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: unregister_binfmt+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __register_binfmt+0x30 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: mnt_alloc_group_id+0x2c (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: do_eventfd+0x2d4 (section: .text) -> ioc_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: proc_alloc_inum+0x30 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: proc_register+0x138 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: remove_proc_entry+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __remove_proc_subtree+0x150 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: remove_proc_subtree+0x3c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: proc_remove+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_insert_extent+0x14c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_cache_extent+0xbc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_remove_extent+0xa8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_clear_inode_es+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_remove_pending+0x24 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_es_insert_delayed_extent+0x16c (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ext4_wait_for_tail_page_commit+0x110 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_new_inode_pa+0x330 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_discard_group_preallocations+0x2d8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_mb_release_context+0x2fc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_discard_preallocations+0xb4 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ext4_init_journal_params+0x48 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ext4_sync_fs+0x10c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: add_transaction_credits+0x190 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: start_this_handle+0x26c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_wait_updates+0xc0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_lock_updates+0x38 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_lock_updates+0xa0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_unlock_updates+0x54 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_stop+0x190 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: journal_unmap_buffer+0x54 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x110 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x180 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x1b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x2d0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x3f0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x5b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x6d8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x8c8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_commit_transaction+0x140c (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: jbd2_log_do_checkpoint+0x174 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0xa4 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0x148 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_log_wait_for_space+0x174 (section: .text) -> iolatency_init (section: .init.text)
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
>> WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_journal_force_commit+0x70 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: jbd2_complete_transaction+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_fc_end_commit+0x44 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_next_log_block+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_flush+0x38 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_flush+0x64 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_flush+0x15c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_update_sb_log_tail+0xfc (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __jbd2_update_log_tail+0x88 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: jbd2_journal_load+0x284 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ntfs_look_free_mft+0xb0 (section: .text) -> iolatency_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: send_forget_request+0xd4 (section: .text) -> iolatency_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: udf_reconfigure+0x50 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: f2fs_ioc_reserve_dev_alias+0x480 (section: .text) -> iolatency_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: f2fs_fill_super+0x9d4 (section: .text) -> kyber_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: move_data_block+0x3a8 (section: .text) -> deadline_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: __allocate_data_block+0xec (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_write_block+0x78 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __destroy_extent_node+0x74 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __shrink_extent_tree+0x134 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __update_extent_tree_range+0x1b8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __drop_extent_tree+0x44 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: f2fs_init_read_extent_tree+0x19c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivarfs_fill_super+0x110 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_init+0x168 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_entry_delete+0x48 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_entry_size+0x4c (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_entry_get+0x44 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_entry_set_get_size+0xa0 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: efivar_entry_set_get_size+0xf8 (section: .text) -> kyber_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: keyring_destroy+0x2c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keyring_instantiate+0x50 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: key_free_user_ns+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: asymmetric_lookup_restriction.part.0+0x3c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: blk_alloc_queue+0xb0 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: blk_mq_alloc_rq_map+0x58 (section: .text) -> deadline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: blk_alloc_ext_minor+0x28 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bsg_register_queue+0xf0 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bfq_handle_burst+0x110 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bfq_handle_burst+0x144 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bfq_handle_burst+0x174 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __bfq_get_bfqq_handle_split+0x120 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: trigger_custom_fallback_store+0x2c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: trigger_async_request_store+0x2c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: trigger_request_store+0x2c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __test_firmware_config_init+0x2c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: upload_register_store+0x38 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: config_name_store+0x4c (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ida_alloc_min.constprop.0+0x14 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ida_alloc.constprop.0+0x14 (section: .text) -> ioc_exit (section: .exit.text)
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
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCABC_wlock+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0xa0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABBCCDDA_wlock+0xac (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0xa0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBDDA_wlock+0xac (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x1c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x4c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0x7c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0xa0 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ABCDBCDA_wlock+0xac (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: double_unlock_wlock+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_123+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_123+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_123+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_132+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_132+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_132+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_213+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_213+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_213+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_231+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_231+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_231+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_312+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_312+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_312+0x70 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_321+0x10 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_321+0x40 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: W1R2_W2R3_W3R1_321+0x70 (section: .text) -> iolatency_init (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
