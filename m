Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491747;
	b=4JkesuC4M5/VN6yIc4ggUFX+/LYrF2qdK4MGRUwyn3COgRp2axb/evqVpbSxq1rVwUa8
	 Er9kYxe9PbMozpSbKTbsqQMjVVTVcMASQ7Jbz6HitnYIny+oyb5+xmO0Bax0pCZfLn9fO
	 CwTIykQi0lA2+SRFB7MahfhgaAITmq71pu5VaeguJ0IQ0KjIplQeYNtzXxXT6zlNqMPIu
	 6V1VDqy73iCIKlM6aJyvP9zkZh43lpVxfLDuXVP+j7plBpuW9XwKn11ZIfSx+KgpcPrIF
	 vHe7y8DDNniAh5aXz2zSRXCBAoBXgJfiKCFJK15x9zF01WAJssvLqlsooRo6v3w+hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491747;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=yeuZUqJTZ2Rp0rZ/qf/2wfKUSVnPKrhWwsax0alzIBA=;
	b=dhbI5CdIaao8pVfSCvf45iVzotO/ikLF1Zmu0NoPxYI2OSrjfO+9zY9Qfk9i2/9ogABG
	 EFKkPwStFUcsMFZ0sMvZsffxOjB9TX8tX+5qX4y7U95EGKJUyFtkgowf9rOj69u7cmSJ2
	 2sFhVt9U7f8Uhh5T9npVJPGUZd8hDcALC950m6S/ILFnVJqCWP/LpDwiMks2W26jDxefi
	 dc7coN0Hv7eLiz8ziOwHEVVcvY8TYbJ8lfEnVEQZ/zn6L9UIoPVek+ugRHI1/6dyS5gv1
	 zKZPW/rvL5DgwhgoGt2X5SMC4+fGI2Ji6L793pITy3Auz6OdOUS9AAm1WnocDCyDW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6q4LghG;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42577606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 07:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42577606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6q4LghG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797491747; x=1829027747;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=yeuZUqJTZ2Rp0rZ/qf/2wfKUSVnPKrhWwsax0alzIBA=;
  b=Z6q4LghGmsOhxQm5reHbDWG5GHAoDfnKdBM4eJ9q9lo4ZEc5wOKwq0iQ
   htugXuIid/rZ4kUEw9cPshKrSTgdxzYxuUmL4utfL6KqOWHUOK7UzCcRJ
   B/PhkAwT/T6rKWugVqBjMSyqgUWtkqOcQuc5qdKsOEkV4CbK2ie/E/dpX
   bB90e4RgrF448tvnp0dzEmruDfQx1mzqblPMsVZQhe2mhtCVgrv/ZJ1c2
   tqHdlbsmexne3P0/eHx29aU0hEWbdx909k6EBXhh7Z/sWwCWuw1n8tF6d
   t4Db8bEE20gvReazPDHgdBYOvP3cEmJ5fbEwHUwpcjjSR6lVo2shkKXCy
   Q==;
X-CSE-ConnectionGUID: 1oZEUM3bRS+z/YthNoQMtQ==
X-CSE-MsgGUID: t+bH0chYRSmCELir1/eYvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6500080"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6500080"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:15:47 -0800
X-CSE-ConnectionGUID: FdWAOkvZSJCusik54/DKpw==
X-CSE-MsgGUID: 3+pcjhstQPqFsEVaIQ/bqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17539756"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 23:15:46 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5iJ-00000000Mb9-3dj6;
	Thu, 17 Dec 2026 07:15:43 +0000
Date: Thu, 17 Dec 2026 15:15:10 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read
 fsverity processing
Message-ID: <20261217150313.0PcG81B8-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261214144609.436320-4-hch@lst.de>
References: <20261214144609.436320-4-hch@lst.de>
TO: Christoph Hellwig <hch@lst.de>
TO: Eric Biggers <ebiggers@kernel.org>
TO: Christian Brauner <brauner@kernel.org>
CC: Al Viro <viro@zeniv.linux.org.uk>
CC: Jan Kara <jack@suse.cz>
CC: "Theodore Ts'o" <tytso@mit.edu>
CC: Andrey Albershteyn <aalbersh@kernel.org>
CC: linux-fsdevel@vger.kernel.org
CC: linux-ext4@vger.kernel.org
CC: fsverity@lists.linux.dev

Hi Christoph,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on fsverity/for-next fsverity/for-current brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261215]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Christoph-Hellwig/fs-use-fsverity_bio_complete_in_task-for-buffer_head-fsverity-processing/20261214-154541
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261214144609.436320-4-hch%40lst.de
patch subject: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read fsverity processing
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: x86_64-buildonly-randconfig-1000-20261215 (https://download.01.org/0day-ci/archive/20261217/20261217150313.0PcG81B8-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217150313.0PcG81B8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217150313.0PcG81B8-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/ext4/readpage.c: In function 'mpage_end_io':
>> fs/ext4/readpage.c:82:17: error: implicit declaration of function 'fsverity_bio_complete_in_task'; did you mean 'bio_complete_in_task'? [-Wimplicit-function-declaration]
      82 |                 fsverity_bio_complete_in_task(bio);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                 bio_complete_in_task


vim +82 fs/ext4/readpage.c

22cfe4b48ccb5a3 Eric Biggers            2019-07-22  64  
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  65  /*
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  66   * I/O completion handler for multipage BIOs.
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  67   *
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  68   * The mpage code never puts partial pages into a BIO (except for end-of-file).
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  69   * If a page does not map to a contiguous run of blocks then it simply falls
2c69e2057962b6b Matthew Wilcox (Oracle  2022-04-29  70)  * back to block_read_full_folio().
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  71   *
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  72   * Why is this?  If a page's completion depends on a number of different BIOs
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  73   * which can complete in any order (or at the same time) then determining the
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  74   * status of that page is hard.  See end_buffer_async_read() for the details.
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  75   * There is no point in duplicating all that complexity.
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  76   */
4246a0b63bd8f56 Christoph Hellwig       2015-07-20  77  static void mpage_end_io(struct bio *bio)
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  78  {
cc2d0cf518c56c9 Eric Biggers            2026-07-12  79  	if (IS_ENABLED(CONFIG_FS_VERITY) && bio->bi_private &&
cc2d0cf518c56c9 Eric Biggers            2026-07-12  80  	    !bio->bi_status) {
ffde7ccba4a29df Christoph Hellwig       2026-12-14  81  		bio->bi_end_io = ext4_verity_end_io;
ffde7ccba4a29df Christoph Hellwig       2026-12-14 @82  		fsverity_bio_complete_in_task(bio);
c9c7429c2e486f3 Michael Halcrow         2015-04-12  83  		return;
c9c7429c2e486f3 Michael Halcrow         2015-04-12  84  	}
22cfe4b48ccb5a3 Eric Biggers            2019-07-22  85  	__read_end_io(bio);
c9c7429c2e486f3 Michael Halcrow         2015-04-12  86  }
f64e02fe9bc6a35 Theodore Ts'o           2015-04-08  87  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
