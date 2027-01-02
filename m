Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881009;
	b=yb2SyitOo0YJWYpGLCUN2MU7dKDTsgzrscGGuy2OkY/6KZatfeUW0FCVBtPnlsfLaEHd
	 D73EysfPmeSymJ/voMK3rv9zBtNKt1vX+gulxarxh8q3OoGhdXA5jesJsF3L35xMUmA19
	 kIgxmWiau474rSKMG5kuxZbAXxqh8hwda9MpxziasXIfu9E5yKC14vuRCdM/DohYLWrXm
	 Y6e5HDwcWOWg5WwW02POsXMGd0URS0oC+uWWnR/4ZGAMGS0dd9qMZisfCdUrjfVhS545a
	 OCJtjtb4L+hrIPAyx/cDvU8gHFGQks71bMxB5cX4oMwzvoIyNMPTBOPR4OqMbSFOZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ka1P1iZXePzA1EAz4KtSqtbdaizLqtwWpsY9RAhB8+A=;
	b=l0qd43gP/SpFWqW+5MMgIDVSzy9QHHm05OBfjBVQX2i9T9XxkSOvXD0Fii55+PLmCiVz
	 z6/korq18ybcj3cFoIlhLzoQk6AP67NWHBwAUCOEO116xguFYJpVC10rsAl4JxatpvzDY
	 T7Pm1/hfXHy1PaxUAbp5UQERGc7XH5CTyHLeaWh8/x4NLcSioJcwwR0/4sPHd8HoG/SEo
	 y641OkCEEF9EOOEHTj0bCCxMF7/sHgLvfFqUWBNdRxbw20rwJsDeJlXnpHPDO7D2cm25u
	 VMcSnCPA0PpvIQxToelqr6QAT/uxWnHZjqtcIfEDv2JJZDCwj2zBp7ECRl0nmNulgnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=il1ICwyG;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FFE606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 09:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=il1ICwyG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798881009; x=1830417009;
  h=date:from:to:cc:subject:message-id;
  bh=QOihagKL7YOeWHlxAwBGFc5lGMe/MG+gh2VC7ceevZA=;
  b=il1ICwyGh+/Vj/DiKAizqpICPCXkDtZE4w+5fwVOQcuaf8RqXpRcdnD1
   vwCB/wFQ0eYe/X40Dc8QyvKlvRWXuNSh3ky9vHQl7XH/r6bfheaZ+2iZC
   wla28Y7BE1TdaRwHg5QEIKCi9R/ckwPlOKkkGIZLnSQMUiwMmbxB0SQor
   5Ki0c9Hn5Xc1bvSNXnnjYs9diw57zAt3Ly1GO/WnpmKtI57pqpDL4apEg
   r3LGyxoizYGUa0fgjWbg+FhPfHiG7FqyYcJi8tXM+f9fim3HqJQrMYfDK
   pHhpIAAPCxVwRf3Yjhpix6zK398wIfteQ7Uw3Wu2cxOnkWQ1PeGROX4cB
   g==;
X-CSE-ConnectionGUID: yDJreHhURMaoJ5ldmKV6eg==
X-CSE-MsgGUID: Wkw0TkieQDe/82hz//Ic5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2450275"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="2450275"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 01:10:08 -0800
X-CSE-ConnectionGUID: xBpXUtuxRGGbaQDbGeqAaA==
X-CSE-MsgGUID: KeBbcwKJRhyoYDlEB1ZThw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21690473"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Jan 2027 01:10:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjv7l-000000001DD-08BU;
	Sat, 02 Jan 2027 09:10:05 +0000
Date: Sat, 02 Jan 2027 10:09:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 20/612] fs/jffs2/fs.c:491
 jffs2_new_inode() warn: inconsistent returns '&f->sem'.
Message-ID: <20270102095839.UZQktW5B-lkp@intel.com>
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
commit: fa2d71f28dd627853564a772c8718b72db10e006 [20/612] err.h: Convert error-pointer helpers to macros
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: arm64-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102095839.UZQktW5B-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102095839.UZQktW5B-lkp@intel.com/

smatch warnings:
fs/jffs2/fs.c:491 jffs2_new_inode() warn: inconsistent returns '&f->sem'.

vim +491 fs/jffs2/fs.c

^1da177e4c3f415 Linus Torvalds    2005-04-16  420  
^1da177e4c3f415 Linus Torvalds    2005-04-16  421  /* jffs2_new_inode: allocate a new inode and inocache, add it to the hash,
^1da177e4c3f415 Linus Torvalds    2005-04-16  422     fill in the raw_inode while you're at it. */
d3fb612076eebec Al Viro           2011-07-23  423  struct inode *jffs2_new_inode (struct inode *dir_i, umode_t mode, struct jffs2_raw_inode *ri)
^1da177e4c3f415 Linus Torvalds    2005-04-16  424  {
^1da177e4c3f415 Linus Torvalds    2005-04-16  425  	struct inode *inode;
^1da177e4c3f415 Linus Torvalds    2005-04-16  426  	struct super_block *sb = dir_i->i_sb;
^1da177e4c3f415 Linus Torvalds    2005-04-16  427  	struct jffs2_sb_info *c;
^1da177e4c3f415 Linus Torvalds    2005-04-16  428  	struct jffs2_inode_info *f;
^1da177e4c3f415 Linus Torvalds    2005-04-16  429  	int ret;
^1da177e4c3f415 Linus Torvalds    2005-04-16  430  
0b2600f81cefcdf Jeff Layton       2026-03-04  431  	jffs2_dbg(1, "%s(): dir_i %llu, mode 0x%x\n",
9c261b33a9c417c Joe Perches       2012-02-15  432  		  __func__, dir_i->i_ino, mode);
^1da177e4c3f415 Linus Torvalds    2005-04-16  433  
^1da177e4c3f415 Linus Torvalds    2005-04-16  434  	c = JFFS2_SB_INFO(sb);
^1da177e4c3f415 Linus Torvalds    2005-04-16  435  
^1da177e4c3f415 Linus Torvalds    2005-04-16  436  	inode = new_inode(sb);
^1da177e4c3f415 Linus Torvalds    2005-04-16  437  
^1da177e4c3f415 Linus Torvalds    2005-04-16  438  	if (!inode)
^1da177e4c3f415 Linus Torvalds    2005-04-16  439  		return ERR_PTR(-ENOMEM);
^1da177e4c3f415 Linus Torvalds    2005-04-16  440  
^1da177e4c3f415 Linus Torvalds    2005-04-16  441  	f = JFFS2_INODE_INFO(inode);
^1da177e4c3f415 Linus Torvalds    2005-04-16  442  	jffs2_init_inode_info(f);
ced22070363ef50 David Woodhouse   2008-04-22  443  	mutex_lock(&f->sem);
^1da177e4c3f415 Linus Torvalds    2005-04-16  444  
^1da177e4c3f415 Linus Torvalds    2005-04-16  445  	memset(ri, 0, sizeof(*ri));
^1da177e4c3f415 Linus Torvalds    2005-04-16  446  	/* Set OS-specific defaults for new inodes */
0cfe53d3c3875e1 Eric W. Biederman 2012-02-07  447  	ri->uid = cpu_to_je16(from_kuid(&init_user_ns, current_fsuid()));
^1da177e4c3f415 Linus Torvalds    2005-04-16  448  
^1da177e4c3f415 Linus Torvalds    2005-04-16  449  	if (dir_i->i_mode & S_ISGID) {
0cfe53d3c3875e1 Eric W. Biederman 2012-02-07  450  		ri->gid = cpu_to_je16(i_gid_read(dir_i));
^1da177e4c3f415 Linus Torvalds    2005-04-16  451  		if (S_ISDIR(mode))
^1da177e4c3f415 Linus Torvalds    2005-04-16  452  			mode |= S_ISGID;
^1da177e4c3f415 Linus Torvalds    2005-04-16  453  	} else {
0cfe53d3c3875e1 Eric W. Biederman 2012-02-07  454  		ri->gid = cpu_to_je16(from_kgid(&init_user_ns, current_fsgid()));
^1da177e4c3f415 Linus Torvalds    2005-04-16  455  	}
9ed437c50d89eab David Woodhouse   2007-08-22  456  
9ed437c50d89eab David Woodhouse   2007-08-22  457  	/* POSIX ACLs have to be processed now, at least partly.
9ed437c50d89eab David Woodhouse   2007-08-22  458  	   The umask is only applied if there's no default ACL */
cfc8dc6f6f69ede KaiGai Kohei      2007-09-14  459  	ret = jffs2_init_acl_pre(dir_i, inode, &mode);
cfc8dc6f6f69ede KaiGai Kohei      2007-09-14  460  	if (ret) {
01887a3a2353f1c Wang Guoli        2014-02-12  461  		mutex_unlock(&f->sem);
9ed437c50d89eab David Woodhouse   2007-08-22  462  		make_bad_inode(inode);
9ed437c50d89eab David Woodhouse   2007-08-22  463  		iput(inode);
cfc8dc6f6f69ede KaiGai Kohei      2007-09-14  464  		return ERR_PTR(ret);
9ed437c50d89eab David Woodhouse   2007-08-22  465  	}
^1da177e4c3f415 Linus Torvalds    2005-04-16  466  	ret = jffs2_do_new_inode (c, f, mode, ri);
^1da177e4c3f415 Linus Torvalds    2005-04-16  467  	if (ret) {
01887a3a2353f1c Wang Guoli        2014-02-12  468  		mutex_unlock(&f->sem);
^1da177e4c3f415 Linus Torvalds    2005-04-16  469  		make_bad_inode(inode);
^1da177e4c3f415 Linus Torvalds    2005-04-16  470  		iput(inode);
^1da177e4c3f415 Linus Torvalds    2005-04-16  471  		return ERR_PTR(ret);
^1da177e4c3f415 Linus Torvalds    2005-04-16  472  	}
bfe8684869601da Miklos Szeredi    2011-10-28  473  	set_nlink(inode, 1);
^1da177e4c3f415 Linus Torvalds    2005-04-16  474  	inode->i_ino = je32_to_cpu(ri->ino);
^1da177e4c3f415 Linus Torvalds    2005-04-16  475  	inode->i_mode = jemode_to_cpu(ri->mode);
0cfe53d3c3875e1 Eric W. Biederman 2012-02-07  476  	i_gid_write(inode, je16_to_cpu(ri->gid));
0cfe53d3c3875e1 Eric W. Biederman 2012-02-07  477  	i_uid_write(inode, je16_to_cpu(ri->uid));
95af66c4979b08c Jeff Layton       2023-10-04  478  	simple_inode_init_ts(inode);
95af66c4979b08c Jeff Layton       2023-10-04  479  	ri->atime = ri->mtime = ri->ctime = cpu_to_je32(I_SEC(inode_get_mtime(inode)));
^1da177e4c3f415 Linus Torvalds    2005-04-16  480  
^1da177e4c3f415 Linus Torvalds    2005-04-16  481  	inode->i_blocks = 0;
^1da177e4c3f415 Linus Torvalds    2005-04-16  482  	inode->i_size = 0;
^1da177e4c3f415 Linus Torvalds    2005-04-16  483  
e72e6497e74811e David Woodhouse   2010-06-03  484  	if (insert_inode_locked(inode) < 0) {
01887a3a2353f1c Wang Guoli        2014-02-12  485  		mutex_unlock(&f->sem);
e72e6497e74811e David Woodhouse   2010-06-03  486  		make_bad_inode(inode);
e72e6497e74811e David Woodhouse   2010-06-03  487  		iput(inode);
e72e6497e74811e David Woodhouse   2010-06-03  488  		return ERR_PTR(-EINVAL);
e72e6497e74811e David Woodhouse   2010-06-03  489  	}
^1da177e4c3f415 Linus Torvalds    2005-04-16  490  
^1da177e4c3f415 Linus Torvalds    2005-04-16 @491  	return inode;
^1da177e4c3f415 Linus Torvalds    2005-04-16  492  }
^1da177e4c3f415 Linus Torvalds    2005-04-16  493  

:::::: The code at line 491 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
