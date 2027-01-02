Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868946;
	b=uk+JAi9qM9Z/aC24hl41aKLUY/vs5yKJtXN7qNVBTHdYgAj/EzyQXMY1Reoswv5lHMTl
	 KtefC1IaJXljXwocP+OENEZlWkWG2R3x7UuuW/C862joJVTmP33fFu/M2Vnv50l5KMQZQ
	 lnFQtVVDTN5/wdw65aZqmhmciE7JmAQYC3uRyCFfdlvycqYhHvuhA1dgmaTWXeHNm8QCL
	 kypSdLa00UB2fDvpPkP8Kn3J2c1VkYxKaY7Hpm7xIN+AShKxBdqp5pkf1abfgY/a+t5io
	 CWf3V6rr95nbe+25vbaJv6qatDG3MPhWvejRePpOf3VMxKhxEgopE/h4rpTP60cCILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868946;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=sIWNYPxYNXIXj4ahMRbj3sylBqxXhyF55nzAJc6mlt0=;
	b=lYvyzo3HsqmgKxqGxRQBjf6PcVm/yEnk8X5pjCXB1CcF1926aRuCAgTE76Ugjh+3+Cp+
	 ckyVfcih5XcSpT9fJcfY28esKOda7pBOKNp0XM4cBvVFkbMBs1rlhZ3vnee6MMn8MdGHe
	 9DRnYxxlkfW182ycv9bXs/ev3jh7r3fqAlTXoOnmPHNU82zUuFa453mqQCzVgBCco19JF
	 w0h7GRsdnSGxw/SY9kNUq+r6GZWxbGMq4K+nwQyezcYcflPNh7fEH8XJzYBH9KJq2du9F
	 a8Q3JmbIURuDZSSpCYjzb7KDDr9gopYKh82BAzmTOqOgXN/5xJkjkOOw+92pF9+106A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mtg3ygNn;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA38606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 05:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mtg3ygNn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798868945; x=1830404945;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sIWNYPxYNXIXj4ahMRbj3sylBqxXhyF55nzAJc6mlt0=;
  b=Mtg3ygNnDyX3Ammpuw++M/NfY5wm/1O6140eRBTjhhM5ElvU/4qCkbye
   8MfRdlDO5rFt68k5uy1GZahGS9bh98kzXUTptH5aHe4GzfOF0NWlpR1Ac
   RawH1Mkfh9jeWwwCYQYFByziyff4E2D1eIPwPAOM9PBL7dYRsQldop04l
   D79rGca0Ggc0RxayTK2Sd/HthjFhHzT5ptmPEVCpGX0/G1x8yy1/Bca8M
   tjdF0wtxdwV06NlOVlSpFqUCSsqqdbQU70VMPHJyywDRx9W7iz3WTjY7I
   M/tW27FD/DcNoalIPL1QwtKYiIRVYSRUZVreaEPS+naq1ZKFfaH3iUNds
   Q==;
X-CSE-ConnectionGUID: mo+Wfw2cTQSA6/x340TwXw==
X-CSE-MsgGUID: PKpm/FGfTVqWvw+5iMEmMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7636668"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7636668"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 21:49:05 -0800
X-CSE-ConnectionGUID: ZmMwv/ihRdiFHy3F+NTBzg==
X-CSE-MsgGUID: rTkhP12LTZ+VXBt48mKO9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22815090"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 21:49:03 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjrzB-0000000019b-1EUU;
	Sat, 02 Jan 2027 05:49:01 +0000
Date: Sat, 2 Jan 2027 06:48:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v12] fuse: revoke extmap DAX mappings on device removal
Message-ID: <20270102064324.AWWqXDfM-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261224115811.91895-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224115811.91895-1-zhuruofan.zrf@alibaba-inc.com>
TO: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
TO: Miklos Szeredi <miklos@szeredi.hu>
TO: Amir Goldstein <amir73il@gmail.com>
TO: fuse-devel@lists.linux.dev
CC: Vishal Verma <vishal.verma@intel.com>
CC: Dave Jiang <dave.jiang@intel.com>
CC: Alison Schofield <alison.schofield@intel.com>
CC: John Groves <jgroves@micron.com>
CC: Matthew Wilcox <willy@infradead.org>
CC: Jan Kara <jack@suse.cz>
CC: nvdimm@lists.linux.dev
CC: linux-cxl@vger.kernel.org
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Ruofan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on mszeredi-fuse/for-next]
[also build test WARNING on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/fuse-revoke-extmap-DAX-mappings-on-device-removal/20261224-195811
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git for-next
patch link:    https://lore.kernel.org/r/20261224115811.91895-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH v12] fuse: revoke extmap DAX mappings on device removal
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102064324.AWWqXDfM-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102064324.AWWqXDfM-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/fuse/backing.c:130:1-20: fuse_backing_queue_dax_free() asserts &fuse_dax_free_lock is held but lacks __must_hold(&fuse_dax_free_lock) or __must_hold_shared(&fuse_dax_free_lock)
--
>> fs/fuse/ext_map.c:529:1-20: fuse_dax_need_wake() asserts &fc->dax_inodes_lock is held but lacks __must_hold(&fc->dax_inodes_lock) or __must_hold_shared(&fc->dax_inodes_lock)
>> fs/fuse/ext_map.c:640:1-20: fuse_ext_map_dax_commit_attach() asserts &fi->lock is held but lacks __must_hold(&fi->lock) or __must_hold_shared(&fi->lock); check prototype

vim +130 fs/fuse/backing.c

34203990900dba Ruofan Zhu 2026-12-24  124  
34203990900dba Ruofan Zhu 2026-12-24  125  static void fuse_backing_queue_dax_free(struct fuse_backing *fb,
34203990900dba Ruofan Zhu 2026-12-24  126  					bool revoke_dax)
34203990900dba Ruofan Zhu 2026-12-24  127  {
34203990900dba Ruofan Zhu 2026-12-24  128  	struct fuse_dax_backing *dax = fb->dax;
34203990900dba Ruofan Zhu 2026-12-24  129  
34203990900dba Ruofan Zhu 2026-12-24 @130  	lockdep_assert_held(&fuse_dax_free_lock);
34203990900dba Ruofan Zhu 2026-12-24  131  
34203990900dba Ruofan Zhu 2026-12-24  132  	WRITE_ONCE(fb->dax_error, true);
34203990900dba Ruofan Zhu 2026-12-24  133  	if (revoke_dax && refcount_inc_not_zero(&dax->fc->count)) {
34203990900dba Ruofan Zhu 2026-12-24  134  		dax->revoke_fc = dax->fc;
34203990900dba Ruofan Zhu 2026-12-24  135  	} else {
34203990900dba Ruofan Zhu 2026-12-24  136  		dax->revoke_fc = NULL;
34203990900dba Ruofan Zhu 2026-12-24  137  		/*
34203990900dba Ruofan Zhu 2026-12-24  138  		 * fc->count is already 0 (e.g. fuse_backing_files_free()
34203990900dba Ruofan Zhu 2026-12-24  139  		 * prior to call_rcu(&fc->rcu, delayed_release)); clear
34203990900dba Ruofan Zhu 2026-12-24  140  		 * dax->fc before returning so a concurrent
34203990900dba Ruofan Zhu 2026-12-24  141  		 * fuse_dax_notify_failure() under rcu_read_lock() never
34203990900dba Ruofan Zhu 2026-12-24  142  		 * dereferences a freed fuse_conn.
34203990900dba Ruofan Zhu 2026-12-24  143  		 */
34203990900dba Ruofan Zhu 2026-12-24  144  		WRITE_ONCE(dax->fc, NULL);
34203990900dba Ruofan Zhu 2026-12-24  145  	}
34203990900dba Ruofan Zhu 2026-12-24  146  
34203990900dba Ruofan Zhu 2026-12-24  147  	INIT_WORK(&dax->free_work, fuse_backing_dax_free_work);
34203990900dba Ruofan Zhu 2026-12-24  148  	list_add_tail(&dax->free_entry, &fuse_dax_free_list);
34203990900dba Ruofan Zhu 2026-12-24  149  	atomic_inc(&fuse_dax_free_count);
34203990900dba Ruofan Zhu 2026-12-24  150  	spin_unlock(&fuse_dax_free_lock);
34203990900dba Ruofan Zhu 2026-12-24  151  	fuse_ext_map_dax_queue_work(&dax->free_work);
34203990900dba Ruofan Zhu 2026-12-24  152  }
34203990900dba Ruofan Zhu 2026-12-24  153  #endif /* CONFIG_FS_DAX */
34203990900dba Ruofan Zhu 2026-12-24  154  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
