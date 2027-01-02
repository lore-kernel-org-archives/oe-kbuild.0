Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875306;
	b=m7Yuo3ylO+h/yzXO3R2YlV6PhKa+EKJdyI2gIyxqTdK8x/bRL1zqIKHc+RM/pUgfWEM+
	 xqlo/i7nsIRzkZEGRBqbmITchdV2uaSUvY7OlJMqnXBz/YSUI6r439Y7lfUi7MvbtSX1n
	 uinEGZ/USqM4RqBgmbT1neod2VULQJNfiROcRsDDHwYRdZEm2nWw8tI0+NTB8Vme2BWmU
	 SMM7wx0Vr+xOBbeyJrobqbpg41qKiX74mdETq5XEajvHLu8tQiEDYiNvKhFnGpPPfVmoI
	 4ini5IAyKYQITAEAj0IGD79ONfALjtiRHBhgtXlWn95bYfwamqo7XPSQ9j5emDD0tUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875306;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oPgq0w7IGOfRcnJAw0d6d2td1rpdR4RjHvjNbb+5744=;
	b=LIsI2zTdk7+GH59ie6Ef9eUQwDF6J8us7wg+cy10WHHJYOUMN03cHOSCeB1eVvpz2YG3
	 sNsRqEsVm9iUTOpPIVxBQgG51w16VD2wK69YYcAuo0bPcfif84HRxAvl9La1xhgDdUNBe
	 MRZtyW14GJ3c0Zy1qBloImlwgqPNyHt8jZfv+kNN/tLYR12FfPmyXIu6aXhJM+Vz5xvHz
	 xYc/FVEnecqFeQYMgFDLtaaouGBpDRP/gdnKSeWAb6sarlSBUb2klylDF/VWuCO1jWlqX
	 6HRFs/fzQr83nL24M5+dL/zLrgpiBrYxmX1kxdMGrN5PMZIX7y6IFPdNHTAD9R9tkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxbZG1xX;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A36606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 07:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxbZG1xX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798875306; x=1830411306;
  h=date:from:to:cc:subject:message-id;
  bh=oPgq0w7IGOfRcnJAw0d6d2td1rpdR4RjHvjNbb+5744=;
  b=BxbZG1xXkSPYWkzBBg3q7K979/Mvz9ptzYig3bIYDp/PcldO/lXUw392
   EYNupAn5GPr9Tva7ffGmuz5v73CdeG1KC3Dsx7ja0I8/IYAXxyJnw5sDQ
   7K3ahdj79WwUUpxXL9wTqTOPk2YFrkTMbBSti5+zB905PFYjNhD9mVA/f
   pTzWQFOVWLwFBSjWzLVcP11AG4ZKbU8MsyYzTXKHAZptS/KsVbKEzmvOI
   6twlKblbGV8pERLvnXnj37jzNjkVvREJryT2YfssRT/j8N6rBMxfqTTzp
   hNx9qtHHp5h95q72k0G8ebtQA1PMEUe8GDwMnLuk5Rma4TDawR6smGwNC
   g==;
X-CSE-ConnectionGUID: 4xd6ECQVTo6UXOgYvQAneA==
X-CSE-MsgGUID: Fd+onyCwR9amm7ey2W13mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7713145"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7713145"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:35:06 -0800
X-CSE-ConnectionGUID: PJAVUEBfQWC7L48vrq59rQ==
X-CSE-MsgGUID: hkDMq2a5SQST5iTHBFZa/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21506426"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 23:35:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtdm-000000001BP-3A7E;
	Sat, 02 Jan 2027 07:35:02 +0000
Date: Sat, 02 Jan 2027 08:34:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 509/612] fs/btrfs/volumes.c:3252
 btrfs_init_new_device() warn: variable dereferenced before check 'trans' (see
 line 3087)
Message-ID: <20270102082733.4DTT6k0x-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 1fbfa7df73009a4ac0f9bc6913a8c9217ad61135 [509/612] btrfs: Annotate extent buffer locking functions
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: arc-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102082733.4DTT6k0x-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102082733.4DTT6k0x-lkp@intel.com/

New smatch warnings:
fs/btrfs/volumes.c:3252 btrfs_init_new_device() warn: variable dereferenced before check 'trans' (see line 3087)

Old smatch warnings:
fs/btrfs/volumes.c:1303 open_fs_devices() error: we previously assumed 'latest_dev' could be null (see line 1280)

vim +/trans +3252 fs/btrfs/volumes.c

1fbfa7df73009a4 Bart Van Assche    2026-11-02  3012  
da353f6b30bc02d David Sterba       2017-02-14  3013  int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *device_path)
788f20eb5affef5 Chris Mason        2008-04-28  3014  {
5112febbc772830 Jeff Mahoney       2016-06-21  3015  	struct btrfs_root *root = fs_info->dev_root;
788f20eb5affef5 Chris Mason        2008-04-28  3016  	struct btrfs_trans_handle *trans;
788f20eb5affef5 Chris Mason        2008-04-28  3017  	struct btrfs_device *device;
9ae061cf2a46980 Christian Brauner  2024-01-23  3018  	struct file *bdev_file;
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3019  	struct super_block *sb = fs_info->sb;
5da54bc13801d37 Anand Jain         2018-07-03  3020  	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
8ba7d5f5ba931be Genjian Zhang      2023-03-24  3021  	struct btrfs_fs_devices *seed_devices = NULL;
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3022  	const bool seeding_dev = fs_devices->seeding;
39379faaad79e3c Naohiro Aota       2018-07-27  3023  	u64 orig_super_total_bytes;
39379faaad79e3c Naohiro Aota       2018-07-27  3024  	u64 orig_super_num_devices;
788f20eb5affef5 Chris Mason        2008-04-28  3025  	int ret = 0;
788f20eb5affef5 Chris Mason        2008-04-28  3026  
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3027  	if (btrfs_fs_rdonly(fs_info) && !seeding_dev)
f8c5d0b443ff87c Liu Bo             2012-05-10  3028  		return -EROFS;
788f20eb5affef5 Chris Mason        2008-04-28  3029  
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3030  	/* Forbid freezing until the device is a committed member (or unwound). */
e63b08eea2ca3b4 Qu Wenruo          2026-10-25  3031  	bdev_file = btrfs_open_device_deny_freeze(fs_info, device_path);
9ae061cf2a46980 Christian Brauner  2024-01-23  3032  	if (IS_ERR(bdev_file))
9ae061cf2a46980 Christian Brauner  2024-01-23  3033  		return PTR_ERR(bdev_file);
a213501153fd66e Chris Mason        2008-06-25  3034  
9ae061cf2a46980 Christian Brauner  2024-01-23  3035  	if (!btrfs_check_device_zone_type(fs_info, file_bdev(bdev_file))) {
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3036  		btrfs_release_device_allow_freeze(bdev_file);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3037  		return -EINVAL;
b70f509774ad4b7 Naohiro Aota       2020-11-10  3038  	}
b70f509774ad4b7 Naohiro Aota       2020-11-10  3039  
3d1267475b94b3d Mark Harmstone     2025-09-02  3040  	if (bdev_nr_bytes(file_bdev(bdev_file)) <= BTRFS_DEVICE_RANGE_RESERVED) {
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3041  		btrfs_release_device_allow_freeze(bdev_file);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3042  		return -EINVAL;
3d1267475b94b3d Mark Harmstone     2025-09-02  3043  	}
3d1267475b94b3d Mark Harmstone     2025-09-02  3044  
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3045  	if (seeding_dev) {
2b82032c34ec405 Yan Zheng          2008-11-17  3046  		down_write(&sb->s_umount);
2b82032c34ec405 Yan Zheng          2008-11-17  3047  		mutex_lock(&uuid_mutex);
2b82032c34ec405 Yan Zheng          2008-11-17  3048  	}
2b82032c34ec405 Yan Zheng          2008-11-17  3049  
9ae061cf2a46980 Christian Brauner  2024-01-23  3050  	sync_blockdev(file_bdev(bdev_file));
a213501153fd66e Chris Mason        2008-06-25  3051  
f4cfa9bdd40c038 Nikolay Borisov    2020-07-22  3052  	rcu_read_lock();
f4cfa9bdd40c038 Nikolay Borisov    2020-07-22  3053  	list_for_each_entry_rcu(device, &fs_devices->devices, dev_list) {
9ae061cf2a46980 Christian Brauner  2024-01-23  3054  		if (device->bdev == file_bdev(bdev_file)) {
788f20eb5affef5 Chris Mason        2008-04-28  3055  			ret = -EEXIST;
f4cfa9bdd40c038 Nikolay Borisov    2020-07-22  3056  			rcu_read_unlock();
2b82032c34ec405 Yan Zheng          2008-11-17  3057  			goto error;
788f20eb5affef5 Chris Mason        2008-04-28  3058  		}
788f20eb5affef5 Chris Mason        2008-04-28  3059  	}
f4cfa9bdd40c038 Nikolay Borisov    2020-07-22  3060  	rcu_read_unlock();
788f20eb5affef5 Chris Mason        2008-04-28  3061  
bb21e30260a6721 Anand Jain         2022-11-07  3062  	device = btrfs_alloc_device(fs_info, NULL, NULL, device_path);
12bd2fc0d2f589f Ilya Dryomov       2013-08-23  3063  	if (IS_ERR(device)) {
788f20eb5affef5 Chris Mason        2008-04-28  3064  		/* we can safely leave the fs_devices entry around */
12bd2fc0d2f589f Ilya Dryomov       2013-08-23  3065  		ret = PTR_ERR(device);
2b82032c34ec405 Yan Zheng          2008-11-17  3066  		goto error;
788f20eb5affef5 Chris Mason        2008-04-28  3067  	}
788f20eb5affef5 Chris Mason        2008-04-28  3068  
5b316468983dfa9 Naohiro Aota       2020-11-10  3069  	device->fs_info = fs_info;
9ae061cf2a46980 Christian Brauner  2024-01-23  3070  	device->bdev_file = bdev_file;
9ae061cf2a46980 Christian Brauner  2024-01-23  3071  	device->bdev = file_bdev(bdev_file);
4889bc05a96e039 Anand Jain         2022-01-12  3072  	ret = lookup_bdev(device_path, &device->devt);
4889bc05a96e039 Anand Jain         2022-01-12  3073  	if (ret)
4889bc05a96e039 Anand Jain         2022-01-12  3074  		goto error_free_device;
5b316468983dfa9 Naohiro Aota       2020-11-10  3075  
16beac87e95e2fb Naohiro Aota       2021-11-11  3076  	ret = btrfs_get_dev_zone_info(device, false);
5b316468983dfa9 Naohiro Aota       2020-11-10  3077  	if (ret)
5b316468983dfa9 Naohiro Aota       2020-11-10  3078  		goto error_free_device;
5b316468983dfa9 Naohiro Aota       2020-11-10  3079  
a22285a6a323901 Yan, Zheng         2010-05-16  3080  	trans = btrfs_start_transaction(root, 0);
98d5dc13e7e74b7 Tsutomu Itoh       2011-01-20  3081  	if (IS_ERR(trans)) {
98d5dc13e7e74b7 Tsutomu Itoh       2011-01-20  3082  		ret = PTR_ERR(trans);
5b316468983dfa9 Naohiro Aota       2020-11-10  3083  		goto error_free_zone;
98d5dc13e7e74b7 Tsutomu Itoh       2011-01-20  3084  	}
98d5dc13e7e74b7 Tsutomu Itoh       2011-01-20  3085  
ebbede42d47dc77 Anand Jain         2017-12-04  3086  	set_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state);
2b82032c34ec405 Yan Zheng          2008-11-17 @3087  	device->generation = trans->transid;
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3088  	device->io_width = fs_info->sectorsize;
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3089  	device->io_align = fs_info->sectorsize;
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3090  	device->sector_size = fs_info->sectorsize;
cda00eba022d6a0 Christoph Hellwig  2021-10-18  3091  	device->total_bytes =
86ec15d00bf8580 Jan Kara           2023-09-27  3092  		round_down(bdev_nr_bytes(device->bdev), fs_info->sectorsize);
2cc3c559fb2fe8c Yan Zheng          2009-06-04  3093  	device->disk_total_bytes = device->total_bytes;
935e5cc935bcbf9 Miao Xie           2014-09-03  3094  	device->commit_total_bytes = device->total_bytes;
e12c96214d28f92 Anand Jain         2017-12-04  3095  	set_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &device->dev_state);
401e29c124eac2b Anand Jain         2017-12-04  3096  	clear_bit(BTRFS_DEV_STATE_REPLACE_TGT, &device->dev_state);
923546d3c3e367f Qu Wenruo          2026-04-07  3097  
923546d3c3e367f Qu Wenruo          2026-04-07  3098  	/*
923546d3c3e367f Qu Wenruo          2026-04-07  3099  	 * Increase dev_stats_ccnt so that corresponding DEV_STATS item can be
923546d3c3e367f Qu Wenruo          2026-04-07  3100  	 * created at the next transaction commit.
923546d3c3e367f Qu Wenruo          2026-04-07  3101  	 */
923546d3c3e367f Qu Wenruo          2026-04-07  3102  	atomic_inc(&device->dev_stats_ccnt);
c9648f9d3d14bb6 Filipe Manana      2026-11-22  3103  	device->dev_stats_valid = true;
788f20eb5affef5 Chris Mason        2008-04-28  3104  
2b82032c34ec405 Yan Zheng          2008-11-17  3105  	if (seeding_dev) {
849eae5e57a7031 Anand Jain         2021-11-09  3106  		/* GFP_KERNEL allocation must not be under device_list_mutex */
849eae5e57a7031 Anand Jain         2021-11-09  3107  		seed_devices = btrfs_init_sprout(fs_info);
849eae5e57a7031 Anand Jain         2021-11-09  3108  		if (IS_ERR(seed_devices)) {
849eae5e57a7031 Anand Jain         2021-11-09  3109  			ret = PTR_ERR(seed_devices);
d31c32f6745a646 Anand Jain         2017-09-28  3110  			btrfs_abort_transaction(trans, ret);
d31c32f6745a646 Anand Jain         2017-09-28  3111  			goto error_trans;
d31c32f6745a646 Anand Jain         2017-09-28  3112  		}
849eae5e57a7031 Anand Jain         2021-11-09  3113  	}
849eae5e57a7031 Anand Jain         2021-11-09  3114  
849eae5e57a7031 Anand Jain         2021-11-09  3115  	mutex_lock(&fs_devices->device_list_mutex);
849eae5e57a7031 Anand Jain         2021-11-09  3116  	if (seeding_dev) {
849eae5e57a7031 Anand Jain         2021-11-09  3117  		btrfs_setup_sprout(fs_info, seed_devices);
b7cb29e666fe79d Anand Jain         2021-08-24  3118  		btrfs_assign_next_active_device(fs_info->fs_devices->latest_dev,
b7cb29e666fe79d Anand Jain         2021-08-24  3119  						device);
2b82032c34ec405 Yan Zheng          2008-11-17  3120  	}
788f20eb5affef5 Chris Mason        2008-04-28  3121  
5da54bc13801d37 Anand Jain         2018-07-03  3122  	device->fs_devices = fs_devices;
e5e9a5206a171b2 Chris Mason        2009-06-10  3123  
34441361c4f52a5 David Sterba       2016-10-04  3124  	mutex_lock(&fs_info->chunk_mutex);
5da54bc13801d37 Anand Jain         2018-07-03  3125  	list_add_rcu(&device->dev_list, &fs_devices->devices);
5da54bc13801d37 Anand Jain         2018-07-03  3126  	list_add(&device->dev_alloc_list, &fs_devices->alloc_list);
5da54bc13801d37 Anand Jain         2018-07-03  3127  	fs_devices->num_devices++;
5da54bc13801d37 Anand Jain         2018-07-03  3128  	fs_devices->open_devices++;
5da54bc13801d37 Anand Jain         2018-07-03  3129  	fs_devices->rw_devices++;
5da54bc13801d37 Anand Jain         2018-07-03  3130  	fs_devices->total_devices++;
5da54bc13801d37 Anand Jain         2018-07-03  3131  	fs_devices->total_rw_bytes += device->total_bytes;
325cd4bafeb6cfb Zheng Yan          2008-09-05  3132  
a5ed45f8224f2c7 Nikolay Borisov    2017-05-11  3133  	atomic64_add(device->total_bytes, &fs_info->free_chunk_space);
2bf64758fd62907 Josef Bacik        2011-09-26  3134  
ecd92cfec534987 Damien Le Moal     2026-02-26  3135  	if (bdev_rot(device->bdev))
7f0432d0d8dc1d2 Johannes Thumshirn 2019-11-13  3136  		fs_devices->rotating = true;
c289811cc096c57 Chris Mason        2009-06-10  3137  
39379faaad79e3c Naohiro Aota       2018-07-27  3138  	orig_super_total_bytes = btrfs_super_total_bytes(fs_info->super_copy);
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3139  	btrfs_set_super_total_bytes(fs_info->super_copy,
39379faaad79e3c Naohiro Aota       2018-07-27  3140  		round_down(orig_super_total_bytes + device->total_bytes,
39379faaad79e3c Naohiro Aota       2018-07-27  3141  			   fs_info->sectorsize));
788f20eb5affef5 Chris Mason        2008-04-28  3142  
39379faaad79e3c Naohiro Aota       2018-07-27  3143  	orig_super_num_devices = btrfs_super_num_devices(fs_info->super_copy);
39379faaad79e3c Naohiro Aota       2018-07-27  3144  	btrfs_set_super_num_devices(fs_info->super_copy,
39379faaad79e3c Naohiro Aota       2018-07-27  3145  				    orig_super_num_devices + 1);
0d39376aa28eba6 Anand Jain         2014-06-03  3146  
2196d6e8a71fc90 Miao Xie           2014-09-03  3147  	/*
2196d6e8a71fc90 Miao Xie           2014-09-03  3148  	 * we've got more storage, clear any full flags on the space
2196d6e8a71fc90 Miao Xie           2014-09-03  3149  	 * infos
2196d6e8a71fc90 Miao Xie           2014-09-03  3150  	 */
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3151  	btrfs_clear_space_info_full(fs_info);
2196d6e8a71fc90 Miao Xie           2014-09-03  3152  
c84053d9f7f758c Qu Wenruo          2026-02-04  3153  	btrfs_update_per_profile_avail(fs_info);
34441361c4f52a5 David Sterba       2016-10-04  3154  	mutex_unlock(&fs_info->chunk_mutex);
ca10845a56856ff Josef Bacik        2020-09-01  3155  
ca10845a56856ff Josef Bacik        2020-09-01  3156  	/* Add sysfs device entry */
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3157  	ret = btrfs_sysfs_add_device(device);
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3158  	if (ret) {
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3159  		mutex_unlock(&fs_devices->device_list_mutex);
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3160  		goto error_unwind_device;
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3161  	}
ca10845a56856ff Josef Bacik        2020-09-01  3162  
5da54bc13801d37 Anand Jain         2018-07-03  3163  	mutex_unlock(&fs_devices->device_list_mutex);
788f20eb5affef5 Chris Mason        2008-04-28  3164  
2b82032c34ec405 Yan Zheng          2008-11-17  3165  	if (seeding_dev) {
34441361c4f52a5 David Sterba       2016-10-04  3166  		mutex_lock(&fs_info->chunk_mutex);
6f8e0fc77cd5534 David Sterba       2019-03-20  3167  		ret = init_first_rw_device(trans);
c84053d9f7f758c Qu Wenruo          2026-02-04  3168  		btrfs_update_per_profile_avail(fs_info);
34441361c4f52a5 David Sterba       2016-10-04  3169  		mutex_unlock(&fs_info->chunk_mutex);
a929904cf73b650 David Sterba       2025-09-17  3170  		if (unlikely(ret)) {
66642832f06a435 Jeff Mahoney       2016-06-10  3171  			btrfs_abort_transaction(trans, ret);
d31c32f6745a646 Anand Jain         2017-09-28  3172  			goto error_sysfs;
005d6427ac4f276 David Sterba       2012-09-18  3173  		}
2196d6e8a71fc90 Miao Xie           2014-09-03  3174  	}
2196d6e8a71fc90 Miao Xie           2014-09-03  3175  
8e87e8562744e23 Nikolay Borisov    2018-07-20  3176  	ret = btrfs_add_dev_item(trans, device);
a929904cf73b650 David Sterba       2025-09-17  3177  	if (unlikely(ret)) {
66642832f06a435 Jeff Mahoney       2016-06-10  3178  		btrfs_abort_transaction(trans, ret);
d31c32f6745a646 Anand Jain         2017-09-28  3179  		goto error_sysfs;
2196d6e8a71fc90 Miao Xie           2014-09-03  3180  	}
2196d6e8a71fc90 Miao Xie           2014-09-03  3181  
2196d6e8a71fc90 Miao Xie           2014-09-03  3182  	if (seeding_dev) {
5c466629e27a346 David Sterba       2019-03-20  3183  		ret = btrfs_finish_sprout(trans);
a929904cf73b650 David Sterba       2025-09-17  3184  		if (unlikely(ret)) {
66642832f06a435 Jeff Mahoney       2016-06-10  3185  			btrfs_abort_transaction(trans, ret);
d31c32f6745a646 Anand Jain         2017-09-28  3186  			goto error_sysfs;
005d6427ac4f276 David Sterba       2012-09-18  3187  		}
b2373f255cacdc1 Anand Jain         2014-06-03  3188  
8e5600818022bd3 Nikolay Borisov    2020-08-12  3189  		/*
8e5600818022bd3 Nikolay Borisov    2020-08-12  3190  		 * fs_devices now represents the newly sprouted filesystem and
849eae5e57a7031 Anand Jain         2021-11-09  3191  		 * its fsid has been changed by btrfs_sprout_splice().
8e5600818022bd3 Nikolay Borisov    2020-08-12  3192  		 */
8e5600818022bd3 Nikolay Borisov    2020-08-12  3193  		btrfs_sysfs_update_sprout_fsid(fs_devices);
005d6427ac4f276 David Sterba       2012-09-18  3194  	}
2b82032c34ec405 Yan Zheng          2008-11-17  3195  
3a45bb207ee2c55 Jeff Mahoney       2016-09-09  3196  	ret = btrfs_commit_transaction(trans);
a213501153fd66e Chris Mason        2008-06-25  3197  
2b82032c34ec405 Yan Zheng          2008-11-17  3198  	if (seeding_dev) {
2b82032c34ec405 Yan Zheng          2008-11-17  3199  		mutex_unlock(&uuid_mutex);
2b82032c34ec405 Yan Zheng          2008-11-17  3200  		up_write(&sb->s_umount);
788f20eb5affef5 Chris Mason        2008-04-28  3201  
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3202  		if (ret) { /* transaction commit */
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3203  			bdev_allow_freeze(file_bdev(bdev_file));
79787eaab46121d Jeff Mahoney       2012-03-12  3204  			return ret;
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3205  		}
79787eaab46121d Jeff Mahoney       2012-03-12  3206  
2ff7e61e0d30ff1 Jeff Mahoney       2016-06-22  3207  		ret = btrfs_relocate_sys_chunks(fs_info);
79787eaab46121d Jeff Mahoney       2012-03-12  3208  		if (ret < 0)
0b246afa62b0cf5 Jeff Mahoney       2016-06-22  3209  			btrfs_handle_fs_error(fs_info, ret,
5d163e0e68ce743 Jeff Mahoney       2016-09-20  3210  				    "Failed to relocate sys chunks after device initialization. This can be fixed using the \"btrfs balance\" command.");
671415b7db49f62 Miao Xie           2012-10-16  3211  		trans = btrfs_attach_transaction(root);
671415b7db49f62 Miao Xie           2012-10-16  3212  		if (IS_ERR(trans)) {
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3213  			if (PTR_ERR(trans) == -ENOENT) {
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3214  				bdev_allow_freeze(file_bdev(bdev_file));
671415b7db49f62 Miao Xie           2012-10-16  3215  				return 0;
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3216  			}
7132a262595a43a Anand Jain         2017-09-28  3217  			ret = PTR_ERR(trans);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3218  			btrfs_sysfs_remove_device(device);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3219  			unwind_new_device(fs_info, device, seed_devices,
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3220  					  orig_super_total_bytes,
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3221  					  orig_super_num_devices, true);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3222  			btrfs_destroy_dev_zone_info(device);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3223  			btrfs_free_device(device);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3224  			btrfs_release_device_allow_freeze(bdev_file);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3225  			return ret;
671415b7db49f62 Miao Xie           2012-10-16  3226  		}
3a45bb207ee2c55 Jeff Mahoney       2016-09-09  3227  		ret = btrfs_commit_transaction(trans);
2b82032c34ec405 Yan Zheng          2008-11-17  3228  	}
c9e9f97bdfb64d0 Ilya Dryomov       2012-01-16  3229  
7f551d969037cc1 Anand Jain         2020-05-05  3230  	/*
7f551d969037cc1 Anand Jain         2020-05-05  3231  	 * Now that we have written a new super block to this device, check all
7f551d969037cc1 Anand Jain         2020-05-05  3232  	 * other fs_devices list if device_path alienates any other scanned
7f551d969037cc1 Anand Jain         2020-05-05  3233  	 * device.
7f551d969037cc1 Anand Jain         2020-05-05  3234  	 * We can ignore the return value as it typically returns -EINVAL and
7f551d969037cc1 Anand Jain         2020-05-05  3235  	 * only succeeds if the device was an alien.
7f551d969037cc1 Anand Jain         2020-05-05  3236  	 */
4889bc05a96e039 Anand Jain         2022-01-12  3237  	btrfs_forget_devices(device->devt);
7f551d969037cc1 Anand Jain         2020-05-05  3238  
7f551d969037cc1 Anand Jain         2020-05-05  3239  	/* Update ctime/mtime for blkid or udev */
54fde91f52f515e Josef Bacik        2021-10-14  3240  	update_dev_time(device_path);
7f551d969037cc1 Anand Jain         2020-05-05  3241  
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3242  	bdev_allow_freeze(file_bdev(bdev_file));
2b82032c34ec405 Yan Zheng          2008-11-17  3243  	return ret;
79787eaab46121d Jeff Mahoney       2012-03-12  3244  
d31c32f6745a646 Anand Jain         2017-09-28  3245  error_sysfs:
53f8a74cbeffd45 Anand Jain         2020-09-05  3246  	btrfs_sysfs_remove_device(device);
20c14ad8a9a0f70 Adarsh Das         2026-10-07  3247  error_unwind_device:
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3248  	unwind_new_device(fs_info, device, seed_devices,
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3249  			  orig_super_total_bytes, orig_super_num_devices,
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3250  			  seeding_dev);
79787eaab46121d Jeff Mahoney       2012-03-12  3251  error_trans:
7132a262595a43a Anand Jain         2017-09-28 @3252  	if (trans)
3a45bb207ee2c55 Jeff Mahoney       2016-09-09  3253  		btrfs_end_transaction(trans);
5b316468983dfa9 Naohiro Aota       2020-11-10  3254  error_free_zone:
5b316468983dfa9 Naohiro Aota       2020-11-10  3255  	btrfs_destroy_dev_zone_info(device);
5c4cf6c91d717b7 David Sterba       2017-10-30  3256  error_free_device:
a425f9d4755a14f David Sterba       2018-03-20  3257  	btrfs_free_device(device);
2b82032c34ec405 Yan Zheng          2008-11-17  3258  error:
48b1cc0ac94d1ae Christian Brauner  2026-06-16  3259  	btrfs_release_device_allow_freeze(bdev_file);
1fbfa7df73009a4 Bart Van Assche    2026-11-02  3260  	if (seeding_dev) {
2b82032c34ec405 Yan Zheng          2008-11-17  3261  		mutex_unlock(&uuid_mutex);
2b82032c34ec405 Yan Zheng          2008-11-17  3262  		up_write(&sb->s_umount);
2b82032c34ec405 Yan Zheng          2008-11-17  3263  	}
c9e9f97bdfb64d0 Ilya Dryomov       2012-01-16  3264  	return ret;
788f20eb5affef5 Chris Mason        2008-04-28  3265  }
788f20eb5affef5 Chris Mason        2008-04-28  3266  

:::::: The code at line 3252 was first introduced by commit
:::::: 7132a262595a43abd483f1c5139afc038c67fbbb btrfs: error out if btrfs_attach_transaction() fails

:::::: TO: Anand Jain <anand.jain@oracle.com>
:::::: CC: David Sterba <dsterba@suse.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
