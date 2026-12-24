Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131428;
	b=X/hEpjTCGz7Te/mNaVzNYk4XTyarX65cGpqnHLgGuc7vlfYNyz9FuYd4xv8FKje6VaiD
	 FAvzJ0pqt7nFh6yUuByF7HQlKzvbB9UKQABW121OaMV3iOh7E6LpJ1vFTndPqneNE+GBm
	 4Nx+RsCI2oJ7tjw89fZQa/TfTeJxQ4wbVbinvYmZhYde95Ps5JxdzKLvkpeSXwr63KkUq
	 +JgYD0OX8Y8FHdaFiSoEERcdGFRZ8F3glXdpJ/QE7LOPKsvl9eFPTMcYWspLm3UhnOpWS
	 h2r4bBOqiUsyVU0FVMEGZBH0FsDs9pacPN9kEjOP7+PpB9V5aIwNyL0++U6z8Gh+KeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=SosIyPZtuIJ+B+RXWcwdxV+R3P63tzZq6gNbw0X56nE=;
	b=OqoFEjsF3J0K58EYwr4jB1GuQaVdvEOZLjXEEuO59e61MVonVp2DDvp89MUYdfhcqA0s
	 /AusDbWR+B3OydU+Em48o6vD0RN6oNwsmKdgMEr1eg+xVvS0/uq/hvsXmhNB9EuAoykms
	 e1MFx+dKc1BNhwh1zeu8T2/MewYR64kcD+A2N1EtDB2yt7cglMXvo3sdhEcR78xFTS1LW
	 MFTLU6BBWU5DJrwFeyq+cOJdan/0Slg2pfV6MAVkbl+AmFWZ4fk975pDnomrDNifVeTbS
	 YLA2DLogmwD8Rso38LRfXl43vfUTuWXC4eQhYHf8CSQWHwcf4A7TS1o1Lqlh9gYlHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eX8UF65r;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3563606A320
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 16:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3563606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eX8UF65r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798131428; x=1829667428;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=SosIyPZtuIJ+B+RXWcwdxV+R3P63tzZq6gNbw0X56nE=;
  b=eX8UF65rwIEkqPwgtXUcTcusaP0VwhDdaarEMFn23siFLNQuFFNbHCWe
   ENSbOZNUe93HdeMK5mXxAm+emiXGh9VjPkLjKgyNfHmoA722gROfO6Hcn
   rtLvfRP06Yi/gigpu8ihFWmFK8/SdRBy5WyBNDXcMA2j0NG0rUHz+VBU3
   M3EDhW0EklJuAtBh54OHy3NzE2z99BtQZLXPnXW3mx1/Pl7AEk/5Pm/Mc
   iJ4YwZUx4NhkuUKb+v0mTUALzxDCbzWmjt2doCgrffIAj0LncndcOJzBC
   cgOoxkixRsIKe4+9Wmy7w0XPw0Oem3iKeQXZ0q5nb0swzsAF3MbqKjr5D
   A==;
X-CSE-ConnectionGUID: FiMs2VEKQkC1ygTpIzrdXA==
X-CSE-MsgGUID: S6DWok/ORe+1FANwS+tF5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7261605"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7261605"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:57:07 -0800
X-CSE-ConnectionGUID: Rx6bYa2xRGWaqxJTWjiQyw==
X-CSE-MsgGUID: SWhCikY+SEekdFAjY6ZTzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19587352"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 08:57:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgm7j-000000001uJ-1rGs;
	Thu, 24 Dec 2026 16:57:03 +0000
Date: Thu, 24 Dec 2026 17:56:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v3 4/4] btrfs: raid56: rebuild reads from a missing
 device in one go
Message-ID: <20261224174854.WpjP0Ik3-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261224100735.564359-5-caberliner@gmail.com>
References: <20261224100735.564359-5-caberliner@gmail.com>
TO: Christoph Berliner <caberliner@gmail.com>
TO: linux-btrfs@vger.kernel.org
CC: Qu Wenruo <wqu@suse.com>
CC: David Sterba <dsterba@suse.com>
CC: Chris Mason <chris.mason@fusionio.com>

Hi Christoph,

kernel test robot noticed the following build warnings:

[auto build test WARNING on fbedd949320b4a18845522c7d594abe4f3c7e80f]

url:    https://github.com/intel-lab-lkp/linux/commits/Christoph-Berliner/btrfs-raid56-do-not-repair-data-reads-in-rmw_workers/20261224-110732
base:   fbedd949320b4a18845522c7d594abe4f3c7e80f
patch link:    https://lore.kernel.org/r/20261224100735.564359-5-caberliner%40gmail.com
patch subject: [PATCH v3 4/4] btrfs: raid56: rebuild reads from a missing device in one go
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: sh-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224174854.WpjP0Ik3-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261224174854.WpjP0Ik3-lkp@intel.com/

New smatch warnings:
fs/btrfs/volumes.c:7451 btrfs_map_block() error: we previously assumed 'mirror_num_ret' could be null (see line 7367)

Old smatch warnings:
fs/btrfs/volumes.c:1300 open_fs_devices() error: we previously assumed 'latest_dev' could be null (see line 1277)

vim +/mirror_num_ret +7451 fs/btrfs/volumes.c

a16fb8c6f61863f Johannes Thumshirn 2023-12-13  7311  
ed3764f726b2409 Qu Wenruo          2023-06-27  7312  /*
ed3764f726b2409 Qu Wenruo          2023-06-27  7313   * Map one logical range to one or more physical ranges.
ed3764f726b2409 Qu Wenruo          2023-06-27  7314   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7315   * @length:		(Mandatory) mapped length of this run.
ed3764f726b2409 Qu Wenruo          2023-06-27  7316   *			One logical range can be split into different segments
ed3764f726b2409 Qu Wenruo          2023-06-27  7317   *			due to factors like zones and RAID0/5/6/10 stripe
ed3764f726b2409 Qu Wenruo          2023-06-27  7318   *			boundaries.
ed3764f726b2409 Qu Wenruo          2023-06-27  7319   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7320   * @bioc_ret:		(Mandatory) returned btrfs_io_context structure.
ed3764f726b2409 Qu Wenruo          2023-06-27  7321   *			which has one or more physical ranges (btrfs_io_stripe)
ed3764f726b2409 Qu Wenruo          2023-06-27  7322   *			recorded inside.
ed3764f726b2409 Qu Wenruo          2023-06-27  7323   *			Caller should call btrfs_put_bioc() to free it after use.
ed3764f726b2409 Qu Wenruo          2023-06-27  7324   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7325   * @smap:		(Optional) single physical range optimization.
ed3764f726b2409 Qu Wenruo          2023-06-27  7326   *			If the map request can be fulfilled by one single
ed3764f726b2409 Qu Wenruo          2023-06-27  7327   *			physical range, and this is parameter is not NULL,
ed3764f726b2409 Qu Wenruo          2023-06-27  7328   *			then @bioc_ret would be NULL, and @smap would be
ed3764f726b2409 Qu Wenruo          2023-06-27  7329   *			updated.
ed3764f726b2409 Qu Wenruo          2023-06-27  7330   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7331   * @mirror_num_ret:	(Mandatory) returned mirror number if the original
ed3764f726b2409 Qu Wenruo          2023-06-27  7332   *			value is 0.
ed3764f726b2409 Qu Wenruo          2023-06-27  7333   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7334   *			Mirror number 0 means to choose any live mirrors.
ed3764f726b2409 Qu Wenruo          2023-06-27  7335   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7336   *			For non-RAID56 profiles, non-zero mirror_num means
ed3764f726b2409 Qu Wenruo          2023-06-27  7337   *			the Nth mirror. (e.g. mirror_num 1 means the first
ed3764f726b2409 Qu Wenruo          2023-06-27  7338   *			copy).
ed3764f726b2409 Qu Wenruo          2023-06-27  7339   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7340   *			For RAID56 profile, mirror 1 means rebuild from P and
ed3764f726b2409 Qu Wenruo          2023-06-27  7341   *			the remaining data stripes.
ed3764f726b2409 Qu Wenruo          2023-06-27  7342   *
ed3764f726b2409 Qu Wenruo          2023-06-27  7343   *			For RAID6 profile, mirror > 2 means mark another
ed3764f726b2409 Qu Wenruo          2023-06-27  7344   *			data/P stripe error and rebuild from the remaining
ed3764f726b2409 Qu Wenruo          2023-06-27  7345   *			stripes..
ed3764f726b2409 Qu Wenruo          2023-06-27  7346   */
cd4efd210edfb34 Christoph Hellwig  2023-05-31  7347  int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
103c19723c80bf7 Christoph Hellwig  2022-11-15  7348  		    u64 logical, u64 *length,
4c6646117912397 Qu Wenruo          2021-09-15  7349  		    struct btrfs_io_context **bioc_ret,
9fb2acc2fe07f15 Qu Wenruo          2023-09-17  7350  		    struct btrfs_io_stripe *smap, int *mirror_num_ret)
0b86a832a1f38ab Chris Mason        2008-03-24  7351  {
7dc66abb5a47778 Filipe Manana      2023-11-21  7352  	struct btrfs_chunk_map *map;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7353  	struct btrfs_io_geometry io_geom = { 0 };
f8a02dc6fd38da3 Christoph Hellwig  2023-01-21  7354  	u64 map_offset;
de11cc12df17337 Li Zefan           2011-12-01  7355  	int ret = 0;
5f50fa918f0c174 Qu Wenruo          2023-02-22  7356  	int num_copies;
4c6646117912397 Qu Wenruo          2021-09-15  7357  	struct btrfs_io_context *bioc = NULL;
472262f35a6b340 Stefan Behrens     2012-11-06  7358  	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
f24d25544f4fa03 David Sterba       2025-04-23  7359  	bool dev_replace_is_ongoing = false;
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7360  	bool commit_root_locked = false;
9fb620953b4145d Christoph Berliner 2026-12-24  7361  	bool remapped = false;
4ced85f81a7a67e Qu Wenruo          2023-02-07  7362  	u16 num_alloc_stripes;
f8a02dc6fd38da3 Christoph Hellwig  2023-01-21  7363  	u64 max_len;
89b798ad1b42b1d Nikolay Borisov    2019-06-03  7364  
4c6646117912397 Qu Wenruo          2021-09-15  7365  	ASSERT(bioc_ret);
0b3d4cd371edb6c Liu Bo             2017-03-14  7366  
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13 @7367  	io_geom.mirror_num = (mirror_num_ret ? *mirror_num_ret : 0);
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7368  	io_geom.num_stripes = 1;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7369  	io_geom.stripe_index = 0;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7370  	io_geom.op = op;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7371  
7dc66abb5a47778 Filipe Manana      2023-11-21  7372  	map = btrfs_get_chunk_map(fs_info, logical, *length);
7dc66abb5a47778 Filipe Manana      2023-11-21  7373  	if (IS_ERR(map))
7dc66abb5a47778 Filipe Manana      2023-11-21  7374  		return PTR_ERR(map);
420343131970fd2 Michal Rostecki    2021-01-27  7375  
18ba64992871153 Mark Harmstone     2026-01-07  7376  	if (map->type & BTRFS_BLOCK_GROUP_REMAPPED) {
18ba64992871153 Mark Harmstone     2026-01-07  7377  		u64 new_logical = logical;
18ba64992871153 Mark Harmstone     2026-01-07  7378  
18ba64992871153 Mark Harmstone     2026-01-07  7379  		ret = btrfs_translate_remap(fs_info, &new_logical, length);
18ba64992871153 Mark Harmstone     2026-01-07  7380  		if (ret)
54b9395b186a60d Mark Harmstone     2026-02-20  7381  			goto out;
18ba64992871153 Mark Harmstone     2026-01-07  7382  
18ba64992871153 Mark Harmstone     2026-01-07  7383  		if (new_logical != logical) {
18ba64992871153 Mark Harmstone     2026-01-07  7384  			btrfs_free_chunk_map(map);
18ba64992871153 Mark Harmstone     2026-01-07  7385  
18ba64992871153 Mark Harmstone     2026-01-07  7386  			map = btrfs_get_chunk_map(fs_info, new_logical, *length);
18ba64992871153 Mark Harmstone     2026-01-07  7387  			if (IS_ERR(map))
18ba64992871153 Mark Harmstone     2026-01-07  7388  				return PTR_ERR(map);
18ba64992871153 Mark Harmstone     2026-01-07  7389  
18ba64992871153 Mark Harmstone     2026-01-07  7390  			logical = new_logical;
9fb620953b4145d Christoph Berliner 2026-12-24  7391  			remapped = true;
18ba64992871153 Mark Harmstone     2026-01-07  7392  		}
18ba64992871153 Mark Harmstone     2026-01-07  7393  	}
18ba64992871153 Mark Harmstone     2026-01-07  7394  
0ae653fbec2b9fb Johannes Thumshirn 2024-08-13  7395  	num_copies = btrfs_chunk_map_num_copies(map);
f15fb3d41543244 Mark Harmstone     2026-02-20  7396  	if (io_geom.mirror_num > num_copies) {
f15fb3d41543244 Mark Harmstone     2026-02-20  7397  		ret = -EINVAL;
f15fb3d41543244 Mark Harmstone     2026-02-20  7398  		goto out;
f15fb3d41543244 Mark Harmstone     2026-02-20  7399  	}
0ae653fbec2b9fb Johannes Thumshirn 2024-08-13  7400  
7dc66abb5a47778 Filipe Manana      2023-11-21  7401  	map_offset = logical - map->start;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7402  	io_geom.raid56_full_stripe_start = (u64)-1;
e94dfb7a2935cb9 Johannes Thumshirn 2023-12-13  7403  	max_len = btrfs_max_io_len(map, map_offset, &io_geom);
7dc66abb5a47778 Filipe Manana      2023-11-21  7404  	*length = min_t(u64, map->chunk_len - map_offset, max_len);
68ab9825a6a9677 Johannes Thumshirn 2024-12-16  7405  	io_geom.use_rst = btrfs_need_stripe_tree_update(fs_info, map->type);
593060d756e0c23 Chris Mason        2008-03-25  7406  
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7407  	/*
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7408  	 * Relocation and scrub look up the raid stripe tree in its commit root.
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7409  	 * Hold off a transaction commit, which switches and frees that root,
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7410  	 * until the mapping is done. Take the lock before dev_replace->rwsem,
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7411  	 * as the csum lookup of a read does.
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7412  	 */
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7413  	if (io_geom.use_rst && op == BTRFS_MAP_READ && smap &&
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7414  	    smap->rst_search_commit_root) {
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7415  		down_read(&fs_info->commit_root_sem);
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7416  		commit_root_locked = true;
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7417  	}
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7418  
8cca35cb29f81eb Johannes Thumshirn 2024-09-10  7419  	if (dev_replace->replace_task != current)
cb5583dd52fab46 David Sterba       2018-09-07  7420  		down_read(&dev_replace->rwsem);
8cca35cb29f81eb Johannes Thumshirn 2024-09-10  7421  
472262f35a6b340 Stefan Behrens     2012-11-06  7422  	dev_replace_is_ongoing = btrfs_dev_replace_is_ongoing(dev_replace);
53176dde0acd8fa David Sterba       2018-04-05  7423  	/*
53176dde0acd8fa David Sterba       2018-04-05  7424  	 * Hold the semaphore for read during the whole operation, write is
53176dde0acd8fa David Sterba       2018-04-05  7425  	 * requested at commit time but must wait.
53176dde0acd8fa David Sterba       2018-04-05  7426  	 */
8cca35cb29f81eb Johannes Thumshirn 2024-09-10  7427  	if (!dev_replace_is_ongoing && dev_replace->replace_task != current)
cb5583dd52fab46 David Sterba       2018-09-07  7428  		up_read(&dev_replace->rwsem);
472262f35a6b340 Stefan Behrens     2012-11-06  7429  
b55b307785ad882 Johannes Thumshirn 2023-12-13  7430  	switch (map->type & BTRFS_BLOCK_GROUP_PROFILE_MASK) {
b55b307785ad882 Johannes Thumshirn 2023-12-13  7431  	case BTRFS_BLOCK_GROUP_RAID0:
30e8534b538e8e7 Johannes Thumshirn 2023-12-13  7432  		map_blocks_raid0(map, &io_geom);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7433  		break;
b55b307785ad882 Johannes Thumshirn 2023-12-13  7434  	case BTRFS_BLOCK_GROUP_RAID1:
b55b307785ad882 Johannes Thumshirn 2023-12-13  7435  	case BTRFS_BLOCK_GROUP_RAID1C3:
b55b307785ad882 Johannes Thumshirn 2023-12-13  7436  	case BTRFS_BLOCK_GROUP_RAID1C4:
5e36aba8377b78b Johannes Thumshirn 2023-12-13  7437  		map_blocks_raid1(fs_info, map, &io_geom, dev_replace_is_ongoing);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7438  		break;
b55b307785ad882 Johannes Thumshirn 2023-12-13  7439  	case BTRFS_BLOCK_GROUP_DUP:
5aeb15c8ca0d0cb Johannes Thumshirn 2023-12-13  7440  		map_blocks_dup(map, &io_geom);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7441  		break;
b55b307785ad882 Johannes Thumshirn 2023-12-13  7442  	case BTRFS_BLOCK_GROUP_RAID10:
8938f112b9c41aa Johannes Thumshirn 2023-12-13  7443  		map_blocks_raid10(fs_info, map, &io_geom, dev_replace_is_ongoing);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7444  		break;
b55b307785ad882 Johannes Thumshirn 2023-12-13  7445  	case BTRFS_BLOCK_GROUP_RAID5:
b55b307785ad882 Johannes Thumshirn 2023-12-13  7446  	case BTRFS_BLOCK_GROUP_RAID6:
9fb620953b4145d Christoph Berliner 2026-12-24  7447  		/* The bio of a remapped read still has the old logical. */
9fb620953b4145d Christoph Berliner 2026-12-24  7448  		if (!remapped && smap && smap->can_rebuild &&
9fb620953b4145d Christoph Berliner 2026-12-24  7449  		    raid56_need_rebuild(map, &io_geom)) {
9fb620953b4145d Christoph Berliner 2026-12-24  7450  			io_geom.mirror_num = 2;
9fb620953b4145d Christoph Berliner 2026-12-24 @7451  			*mirror_num_ret = 2;
9fb620953b4145d Christoph Berliner 2026-12-24  7452  		}
089221d3457b875 Johannes Thumshirn 2023-12-13  7453  		if (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)
089221d3457b875 Johannes Thumshirn 2023-12-13  7454  			map_blocks_raid56_write(map, &io_geom, logical, length);
089221d3457b875 Johannes Thumshirn 2023-12-13  7455  		else
089221d3457b875 Johannes Thumshirn 2023-12-13  7456  			map_blocks_raid56_read(map, &io_geom);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7457  		break;
b55b307785ad882 Johannes Thumshirn 2023-12-13  7458  	default:
593060d756e0c23 Chris Mason        2008-03-25  7459  		/*
6ded22c1bfe6a8a Qu Wenruo          2023-02-17  7460  		 * After this, stripe_nr is the number of stripes on this
47c5713f4737e46 David Sterba       2015-02-20  7461  		 * device we have to walk to find the data, and stripe_index is
47c5713f4737e46 David Sterba       2015-02-20  7462  		 * the number of our device in the stripe array
593060d756e0c23 Chris Mason        2008-03-25  7463  		 */
a16fb8c6f61863f Johannes Thumshirn 2023-12-13  7464  		map_blocks_single(map, &io_geom);
b55b307785ad882 Johannes Thumshirn 2023-12-13  7465  		break;
8790d502e4401a4 Chris Mason        2008-04-03  7466  	}
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7467  	if (io_geom.stripe_index >= map->num_stripes) {
5d163e0e68ce743 Jeff Mahoney       2016-09-20  7468  		btrfs_crit(fs_info,
5d163e0e68ce743 Jeff Mahoney       2016-09-20  7469  			   "stripe index math went horribly wrong, got stripe_index=%u, num_stripes=%u",
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7470  			   io_geom.stripe_index, map->num_stripes);
e042d1ec4417981 Josef Bacik        2016-04-12  7471  		ret = -EINVAL;
e042d1ec4417981 Josef Bacik        2016-04-12  7472  		goto out;
e042d1ec4417981 Josef Bacik        2016-04-12  7473  	}
593060d756e0c23 Chris Mason        2008-03-25  7474  
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7475  	num_alloc_stripes = io_geom.num_stripes;
1faf3885067d5be Qu Wenruo          2023-02-07  7476  	if (dev_replace_is_ongoing && dev_replace->tgtdev != NULL &&
1faf3885067d5be Qu Wenruo          2023-02-07  7477  	    op != BTRFS_MAP_READ)
1faf3885067d5be Qu Wenruo          2023-02-07  7478  		/*
1faf3885067d5be Qu Wenruo          2023-02-07  7479  		 * For replace case, we need to add extra stripes for extra
1faf3885067d5be Qu Wenruo          2023-02-07  7480  		 * duplicated stripes.
1faf3885067d5be Qu Wenruo          2023-02-07  7481  		 *
1faf3885067d5be Qu Wenruo          2023-02-07  7482  		 * For both WRITE and GET_READ_MIRRORS, we may have at most
1faf3885067d5be Qu Wenruo          2023-02-07  7483  		 * 2 more stripes (DUP types, otherwise 1).
1faf3885067d5be Qu Wenruo          2023-02-07  7484  		 */
1faf3885067d5be Qu Wenruo          2023-02-07  7485  		num_alloc_stripes += 2;
2c8cdd6ee4e7f63 Miao Xie           2014-11-14  7486  
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7487  	/*
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7488  	 * If this I/O maps to a single device, try to return the device and
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7489  	 * physical block information on the stack instead of allocating an
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7490  	 * I/O context structure.
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7491  	 */
63e5f9df7cac7a5 Johannes Thumshirn 2024-12-16  7492  	if (is_single_device_io(fs_info, smap, map, num_alloc_stripes, &io_geom)) {
6edf68223679be3 Johannes Thumshirn 2023-12-13  7493  		ret = set_io_stripe(fs_info, logical, length, smap, map, &io_geom);
4e7de35eb7d1a1d Christoph Hellwig  2023-06-27  7494  		if (mirror_num_ret)
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7495  			*mirror_num_ret = io_geom.mirror_num;
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7496  		*bioc_ret = NULL;
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7497  		goto out;
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7498  	}
03793cbbc80fe61 Christoph Hellwig  2022-08-06  7499  
02c372e1f016e51 Johannes Thumshirn 2023-09-14  7500  	bioc = alloc_btrfs_io_context(fs_info, logical, num_alloc_stripes);
4c6646117912397 Qu Wenruo          2021-09-15  7501  	if (!bioc) {
de11cc12df17337 Li Zefan           2011-12-01  7502  		ret = -ENOMEM;
de11cc12df17337 Li Zefan           2011-12-01  7503  		goto out;
de11cc12df17337 Li Zefan           2011-12-01  7504  	}
89335a001f18b14 Qu Wenruo          2026-10-21  7505  	bioc->stripe_len = map->stripe_len;
1faf3885067d5be Qu Wenruo          2023-02-07  7506  	bioc->map_type = map->type;
9c48bcec47c8dd3 Johannes Thumshirn 2024-12-16  7507  	bioc->use_rst = io_geom.use_rst;
608769a4e41ccec Nikolay Borisov    2020-07-02  7508  
18d758a2d81a97b Qu Wenruo          2023-02-17  7509  	/*
18d758a2d81a97b Qu Wenruo          2023-02-17  7510  	 * For RAID56 full map, we need to make sure the stripes[] follows the
18d758a2d81a97b Qu Wenruo          2023-02-17  7511  	 * rule that data stripes are all ordered, then followed with P and Q
18d758a2d81a97b Qu Wenruo          2023-02-17  7512  	 * (if we have).
18d758a2d81a97b Qu Wenruo          2023-02-17  7513  	 *
18d758a2d81a97b Qu Wenruo          2023-02-17  7514  	 * It's still mostly the same as other profiles, just with extra rotation.
18d758a2d81a97b Qu Wenruo          2023-02-17  7515  	 */
9fb2acc2fe07f15 Qu Wenruo          2023-09-17  7516  	if (map->type & BTRFS_BLOCK_GROUP_RAID56_MASK &&
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7517  	    (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)) {
18d758a2d81a97b Qu Wenruo          2023-02-17  7518  		/*
18d758a2d81a97b Qu Wenruo          2023-02-17  7519  		 * For RAID56 @stripe_nr is already the number of full stripes
18d758a2d81a97b Qu Wenruo          2023-02-17  7520  		 * before us, which is also the rotation value (needs to modulo
18d758a2d81a97b Qu Wenruo          2023-02-17  7521  		 * with num_stripes).
18d758a2d81a97b Qu Wenruo          2023-02-17  7522  		 *
18d758a2d81a97b Qu Wenruo          2023-02-17  7523  		 * In this case, we just add @stripe_nr with @i, then do the
18d758a2d81a97b Qu Wenruo          2023-02-17  7524  		 * modulo, to reduce one modulo call.
18d758a2d81a97b Qu Wenruo          2023-02-17  7525  		 */
7dc66abb5a47778 Filipe Manana      2023-11-21  7526  		bioc->full_stripe_logical = map->start +
d9d4ce9f297febc Johannes Thumshirn 2023-12-13  7527  			btrfs_stripe_nr_to_offset(io_geom.stripe_nr *
e4581e2ec636f7e Qu Wenruo          2026-10-21  7528  						  nr_data_stripes(map),
e4581e2ec636f7e Qu Wenruo          2026-10-21  7529  						  map->stripe_len);
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7530  		for (int i = 0; i < io_geom.num_stripes; i++) {
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7531  			struct btrfs_io_stripe *dst = &bioc->stripes[i];
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7532  			u32 stripe_index;
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7533  
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7534  			stripe_index = (i + io_geom.stripe_nr) % io_geom.num_stripes;
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7535  			dst->dev = map->stripes[stripe_index].dev;
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7536  			dst->physical =
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7537  				map->stripes[stripe_index].physical +
89f547c6cc61baa Johannes Thumshirn 2023-12-13  7538  				io_geom.stripe_offset +
e4581e2ec636f7e Qu Wenruo          2026-10-21  7539  				btrfs_stripe_nr_to_offset(io_geom.stripe_nr,
e4581e2ec636f7e Qu Wenruo          2026-10-21  7540  							  map->stripe_len);
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7541  		}
18d758a2d81a97b Qu Wenruo          2023-02-17  7542  	} else {
18d758a2d81a97b Qu Wenruo          2023-02-17  7543  		/*
18d758a2d81a97b Qu Wenruo          2023-02-17  7544  		 * For all other non-RAID56 profiles, just copy the target
18d758a2d81a97b Qu Wenruo          2023-02-17  7545  		 * stripe into the bioc.
18d758a2d81a97b Qu Wenruo          2023-02-17  7546  		 */
d2715d1db455e5e David Sterba       2024-05-20  7547  		for (int i = 0; i < io_geom.num_stripes; i++) {
6edf68223679be3 Johannes Thumshirn 2023-12-13  7548  			ret = set_io_stripe(fs_info, logical, length,
6edf68223679be3 Johannes Thumshirn 2023-12-13  7549  					    &bioc->stripes[i], map, &io_geom);
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7550  			if (ret < 0)
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7551  				break;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7552  			io_geom.stripe_index++;
608769a4e41ccec Nikolay Borisov    2020-07-02  7553  		}
593060d756e0c23 Chris Mason        2008-03-25  7554  	}
de11cc12df17337 Li Zefan           2011-12-01  7555  
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7556  	if (ret) {
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7557  		*bioc_ret = NULL;
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7558  		btrfs_put_bioc(bioc);
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7559  		goto out;
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7560  	}
10e27980f2ff66b Johannes Thumshirn 2023-09-14  7561  
8680e58761eba8e Christoph Hellwig  2023-05-31  7562  	if (op != BTRFS_MAP_READ)
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7563  		io_geom.max_errors = btrfs_chunk_max_errors(map);
de11cc12df17337 Li Zefan           2011-12-01  7564  
73c0f228250ff7f Liu Bo             2017-03-14  7565  	if (dev_replace_is_ongoing && dev_replace->tgtdev != NULL &&
8680e58761eba8e Christoph Hellwig  2023-05-31  7566  	    op != BTRFS_MAP_READ) {
3ef6adef12bccdf Johannes Thumshirn 2024-05-08  7567  		handle_ops_on_dev_replace(bioc, dev_replace, logical, &io_geom);
ad6d620e2a5704f Stefan Behrens     2012-11-06  7568  	}
472262f35a6b340 Stefan Behrens     2012-11-06  7569  
4c6646117912397 Qu Wenruo          2021-09-15  7570  	*bioc_ret = bioc;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7571  	bioc->num_stripes = io_geom.num_stripes;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7572  	bioc->max_errors = io_geom.max_errors;
fd747f2d5f9bdf1 Johannes Thumshirn 2023-12-13  7573  	bioc->mirror_num = io_geom.mirror_num;
ad6d620e2a5704f Stefan Behrens     2012-11-06  7574  
cea9e4452ebaf18 Chris Mason        2008-04-09  7575  out:
8cca35cb29f81eb Johannes Thumshirn 2024-09-10  7576  	if (dev_replace_is_ongoing && dev_replace->replace_task != current) {
53176dde0acd8fa David Sterba       2018-04-05  7577  		lockdep_assert_held(&dev_replace->rwsem);
53176dde0acd8fa David Sterba       2018-04-05  7578  		/* Unlock and let waiting writers proceed */
cb5583dd52fab46 David Sterba       2018-09-07  7579  		up_read(&dev_replace->rwsem);
73beece9ca07c00 Liu Bo             2015-07-17  7580  	}
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7581  	if (commit_root_locked)
c42ee4b358e8aff Miroslav Cimerman  2026-11-23  7582  		up_read(&fs_info->commit_root_sem);
7dc66abb5a47778 Filipe Manana      2023-11-21  7583  	btrfs_free_chunk_map(map);
de11cc12df17337 Li Zefan           2011-12-01  7584  	return ret;
0b86a832a1f38ab Chris Mason        2008-03-24  7585  }
0b86a832a1f38ab Chris Mason        2008-03-24  7586  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
