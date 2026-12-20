Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787885;
	b=w0kkmYT5h+x9aUOtm81SR8/q15ChJCAkTBdyvhBfZ7nP5eHe7m9zPSeuC+fIpt7CtcJk
	 GSYRkMeQPGCFBmIYZL3SRUkoZQ87cYh1fHtpL8Ij88+i9aWUJ15yLDOf24seGUl+skl+O
	 fNFkXBkoiRJlGbEvuqwY/eZfXEcCadottdGor4gKqB6lfQpgGbb6+OslGGAc5tlrLP8yV
	 8RB6wSenzio80Myd2hyjvtmPeQjb76LLHZIGiRF6OkfaDszwD6ftOOXoDCjq2LWsxB0HR
	 IcrPs/7mP9ezz4UYFtwlLR2Sdjyc6l4dKiMUKm2ctHl2Nn44huriOGDZI0r8D5SAxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=pca2/UYFLK7RCX7xeXORjVyLSp7sSdee4ORq9FcmDlk=;
	b=ljXmUwCvQkfnyUybEnQN5q+7OmTE3yAHQFb9yF8t/NnuhAwHW3NnKLF6JJ21jijEa08o
	 ngnMyQ1G9N8pguplsELoQktBBqT5f8kqGRd0rw5/1oNnJ811Ccjr+LVG9rUHTJ29oaHMg
	 yZgx9J0JIWNLk5fKxqHbOtvnN7G/FzZS8NTMHjV6mqgiyblpBrQzvusyuxAecCXFbP1nA
	 xIOwnagwFpOaZaSMyXjFXsOX42NXTQWfZEMwrdd5Ta1pjGGAbjt0Q4mbReQFOrDxgjWQz
	 NPhotNo54wZ3M2oPjTA3ZEcB18TQC+XLSbVMsvmi5QPfFr3iDgldNbx1F/pcMD759XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNBwdSDx;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B024D606A32F
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 17:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B024D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNBwdSDx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797787885; x=1829323885;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=pca2/UYFLK7RCX7xeXORjVyLSp7sSdee4ORq9FcmDlk=;
  b=jNBwdSDxRcnxqh4h0SiNk4prVrjqFL4KG1IzIcDDxvV+ToSDavOMQ4yy
   HPvsSHvl4tX2ZiXmE4+wQv7cz7xUqwqkl+qMerSwwnJ8cGcjNeQBbJjm8
   LESmTzRC9zCU51uS9l82EZWwp5ko7MSm9zWL12DWyjLOI5lv6QOH916ab
   vHdbeB+6GXQsN2b3lYBGyqm6BhRx8ch2PtluBTx1yNCkgnGoojTVGvBab
   HI9EftPyiEK97zzqgqyHSB0ii31cfQkjEQ9NjPfSSiKpPONi8jYSC/S1u
   ihy2hB6DM2NVWgeABwERQwSlPNYb8mqOv3AUoRSywtWxJ28ZHDDtwAVmB
   Q==;
X-CSE-ConnectionGUID: SXj25PzXSxOv55Dd2gNvIg==
X-CSE-MsgGUID: arvvyQbCSRO0Mxs7JGgxAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6888509"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6888509"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 09:31:25 -0800
X-CSE-ConnectionGUID: ZcUWP4q8QZOdT13R5/YwfA==
X-CSE-MsgGUID: ZPl/H87DQ1epZuSz74Ub4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20170228"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 20 Dec 2026 09:31:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfKkj-0000000009W-08AQ;
	Sun, 20 Dec 2026 17:31:21 +0000
Date: Sun, 20 Dec 2026 18:31:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v5 14/51] ceph: don't wait for I_NEW inodes in readdir
 prepopulation
Message-ID: <20261220182601.LmDHs9ak-lkp@intel.com>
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
In-Reply-To: <20261218122526.3429257-15-max.kellermann@ionos.com>
References: <20261218122526.3429257-15-max.kellermann@ionos.com>
TO: Max Kellermann <max.kellermann@ionos.com>
TO: idryomov@gmail.com
TO: amarkuze@redhat.com
TO: xiubo.li@clyso.com
TO: ceph-devel@vger.kernel.org
TO: linux-kernel@vger.kernel.org
CC: Max Kellermann <max.kellermann@ionos.com>
CC: stable@vger.kernel.org

Hi Max,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ceph-client/testing]
[cannot apply to ceph-client/for-linus linus/master v7.4-rc7 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Max-Kellermann/ceph-assert-mdsc-mutex-in-__verify_registered_session/20261218-132435
base:   https://github.com/ceph/ceph-client.git testing
patch link:    https://lore.kernel.org/r/20261218122526.3429257-15-max.kellermann%40ionos.com
patch subject: [PATCH v5 14/51] ceph: don't wait for I_NEW inodes in readdir prepopulation
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: powerpc64-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220182601.LmDHs9ak-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220182601.LmDHs9ak-lkp@intel.com/

New smatch warnings:
fs/ceph/inode.c:2133 readdir_prepopulate_inodes_only() warn: 'in' is an error pointer or valid
fs/ceph/inode.c:2342 ceph_readdir_prepopulate() warn: 'in' is an error pointer or valid

Old smatch warnings:
fs/ceph/inode.c:1867 ceph_fill_trace() error: we previously assumed 'rinfo->targeti.in' could be null (see line 1784)
fs/ceph/inode.c:1956 ceph_fill_trace() error: we previously assumed 'rinfo->diri.in' could be null (see line 1781)
fs/ceph/inode.c:2029 ceph_fill_trace() warn: variable dereferenced before check 'in' (see line 1929)

vim +/in +2133 fs/ceph/inode.c

355da1eb7a1f91 Sage Weil      2009-10-06  2111  
355da1eb7a1f91 Sage Weil      2009-10-06  2112  /*
355da1eb7a1f91 Sage Weil      2009-10-06  2113   * Prepopulate our cache with readdir results, leases, etc.
355da1eb7a1f91 Sage Weil      2009-10-06  2114   */
79f9f99ad1e3e1 Sage Weil      2013-01-29  2115  static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
79f9f99ad1e3e1 Sage Weil      2013-01-29  2116  					   struct ceph_mds_session *session)
79f9f99ad1e3e1 Sage Weil      2013-01-29  2117  {
79f9f99ad1e3e1 Sage Weil      2013-01-29  2118  	struct ceph_mds_reply_info_parsed *rinfo = &req->r_reply_info;
38d46409c4639a Xiubo Li       2023-06-12  2119  	struct ceph_client *cl = session->s_mdsc->fsc->client;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2120  	int i, err = 0;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2121  
79f9f99ad1e3e1 Sage Weil      2013-01-29  2122  	for (i = 0; i < rinfo->dir_nr; i++) {
2a5beea3f1b654 Yan, Zheng     2016-04-28  2123  		struct ceph_mds_reply_dir_entry *rde = rinfo->dir_entries + i;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2124  		struct ceph_vino vino;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2125  		struct inode *in;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2126  		int rc;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2127  
2a5beea3f1b654 Yan, Zheng     2016-04-28  2128  		vino.ino = le64_to_cpu(rde->inode.in->ino);
2a5beea3f1b654 Yan, Zheng     2016-04-28  2129  		vino.snap = le64_to_cpu(rde->inode.in->snapid);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2130  
6dfae1d699d57e Max Kellermann 2026-12-18  2131  		in = ceph_get_inode_nowait(req->r_dentry->d_sb, vino);
6dfae1d699d57e Max Kellermann 2026-12-18  2132  		/* being instantiated or freed elsewhere */
6dfae1d699d57e Max Kellermann 2026-12-18 @2133  		if (!in)
6dfae1d699d57e Max Kellermann 2026-12-18  2134  			continue;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2135  		if (IS_ERR(in)) {
79f9f99ad1e3e1 Sage Weil      2013-01-29  2136  			err = PTR_ERR(in);
11add64882a23c Alex Markuze   2026-11-22  2137  			doutc(cl, "badness got %d\n", err);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2138  			continue;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2139  		}
966c716018de1c Jeff Layton    2019-12-05  2140  		rc = ceph_fill_inode(in, NULL, &rde->inode, NULL, session,
57c219948245cb Jeff Layton    2019-12-04  2141  				     -1, &req->r_caps_reservation);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2142  		if (rc < 0) {
38d46409c4639a Xiubo Li       2023-06-12  2143  			pr_err_client(cl, "inode badness on %p got %d\n", in,
38d46409c4639a Xiubo Li       2023-06-12  2144  				      rc);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2145  			err = rc;
fa49168ea091b5 Mateusz Guzik  2025-10-09  2146  			if (inode_state_read_once(in) & I_NEW) {
893e456b2c0bae Jeff Layton    2019-12-11  2147  				ihold(in);
299f2cfb0384e5 Max Kellermann 2026-12-18  2148  				iget_failed(in);
893e456b2c0bae Jeff Layton    2019-12-11  2149  			}
fa49168ea091b5 Mateusz Guzik  2025-10-09  2150  		} else if (inode_state_read_once(in) & I_NEW) {
893e456b2c0bae Jeff Layton    2019-12-11  2151  			unlock_new_inode(in);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2152  		}
893e456b2c0bae Jeff Layton    2019-12-11  2153  
23c2c76ead541b Jeff Layton    2021-06-04  2154  		iput(in);
79f9f99ad1e3e1 Sage Weil      2013-01-29  2155  	}
79f9f99ad1e3e1 Sage Weil      2013-01-29  2156  
79f9f99ad1e3e1 Sage Weil      2013-01-29  2157  	return err;
79f9f99ad1e3e1 Sage Weil      2013-01-29  2158  }
79f9f99ad1e3e1 Sage Weil      2013-01-29  2159  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
