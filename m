Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781821;
	b=VWy5xhqI8nMcMmW4sr1XYe7Eu5HNgnhDRpN/qDjZ+oyYDhhpitRmgTC66K5CXc1bMCGR
	 h2SGMTf43gFWOkP4UrCwRhqVyEsJrWU4m7szSmyQb3raf8ro9vD6ix6WJnYGgc70ltrQQ
	 ZhHbOgcyGLXo7Dkr4aDh39j04jbG+0h/JtrvkQTI+4pxxoO5DArVurPibGA/ApiVRUgUU
	 Fj2X/cvxNsOatzOf7lGXwoMmX/UmWmo2I21FaOQad9D/J5s3gTOwf709TcP8f95IdVrYK
	 yjEh1U6zspADBJ/FMAoWQD9n8nQEZ2xq0Ee3dBFi0Lsiar7LBocVeAnvEvMZP3GHYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=/tVukMj7xsLXC2XISLE714iora7RoLAfHjniwVDwRLA=;
	b=0GEUM/A9G5UflwhiSJEux1mAxMhhLvFDPHAFv913ERBc6eUVTChoNgJRWKJj7+Ut+omH
	 fxIT5F8BYkQu1SV2ihFIJEJe+sK3MedzJYfNtSjDd084xZY3ESkAAy5zZpg381nWn2FJ7
	 k0IgN/WfcCpKRJQ1SRpf+gJjkf2GByv5w6vKFB5vb+hY93WYxXxZImmqGtJ2hvSvq3KE5
	 Yv1QTDs3bG7ZhrVz2/RnVs4z4vsdQXoQAPrxBkUN47oNIOGtbBcQvxCNm+6icaWnRWLbx
	 xLcfwtlC7+nZoOELWttuT6dF8+upcQ2R/+faNkal8ar3nVnkSIxlLoSpTln67m03+FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X2xj7rG7;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A428B606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 15:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A428B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X2xj7rG7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797781820; x=1829317820;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=/tVukMj7xsLXC2XISLE714iora7RoLAfHjniwVDwRLA=;
  b=X2xj7rG75GfMTWdXD/xLT5PlnSar6kteOSjKXRH8rltWqRtBa8GNxkEy
   JFe/Gz3XbvOx6yRwdeVQkCYtd5Toauul8CsvWOZKWsALX7s5Io4/BHhm3
   90X21MGjRcYXv4I+MR4gdeTfzLo1p57Zu43VkoOgv8Wuk7/ldJwi0SAVq
   k7lqom3rVspAOMPpCJR3Cn9qDWrQHxn3TOOAnEv6Amw6OFCidlJE8eZXB
   MqWiUZxy0Od/dXfK7rUnmthTGTEDNfbC8ph3OMKACAc8O16sp0MWLzW7U
   AheDidEwub8FBPW6g9is3fJ1zPHDyBxaII5M0o4D3q47R9/Xgtg5lSOXq
   g==;
X-CSE-ConnectionGUID: XPaPArz9QjWOcOZOu6GM/Q==
X-CSE-MsgGUID: upQp/4BLS+S0LTgl3M5ccQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6883890"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6883890"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 07:50:19 -0800
X-CSE-ConnectionGUID: gNswJWWIQwinKMTwzxkyvg==
X-CSE-MsgGUID: 7BjHc5upR8O3beidQFanoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18630258"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 20 Dec 2026 07:50:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfJAt-00000000087-17K0;
	Sun, 20 Dec 2026 15:50:15 +0000
Date: Sun, 20 Dec 2026 16:49:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v5 10/51] ceph: don't look up a new r_parent with
 ceph_get_inode()
Message-ID: <20261220164836.b4GCbNc4-lkp@intel.com>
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
In-Reply-To: <20261218122526.3429257-11-max.kellermann@ionos.com>
References: <20261218122526.3429257-11-max.kellermann@ionos.com>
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
patch link:    https://lore.kernel.org/r/20261218122526.3429257-11-max.kellermann%40ionos.com
patch subject: [PATCH v5 10/51] ceph: don't look up a new r_parent with ceph_get_inode()
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: powerpc64-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220164836.b4GCbNc4-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220164836.b4GCbNc4-lkp@intel.com/

New smatch warnings:
fs/ceph/mds_client.c:3515 create_request_message() error: we previously assumed 'req->r_dentry' could be null (see line 3323)

Old smatch warnings:
fs/ceph/mds_client.c:267 parse_reply_info_in() warn: missing unwind goto?
fs/ceph/mds_client.c:3537 create_request_message() error: we previously assumed 'req->r_old_dentry' could be null (see line 3345)

vim +3515 fs/ceph/mds_client.c

ce0d5bd3a6c176 Xiubo Li              2023-07-25  3275  
2f2dc053404feb Sage Weil             2009-10-06  3276  /*
2f2dc053404feb Sage Weil             2009-10-06  3277   * called under mdsc->mutex
2f2dc053404feb Sage Weil             2009-10-06  3278   */
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3279  static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
2f2dc053404feb Sage Weil             2009-10-06  3280  					       struct ceph_mds_request *req,
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3281  					       bool drop_cap_releases)
2f2dc053404feb Sage Weil             2009-10-06  3282  {
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3283  	int mds = session->s_mds;
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3284  	struct ceph_mds_client *mdsc = session->s_mdsc;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3285  	struct ceph_client *cl = mdsc->fsc->client;
2f2dc053404feb Sage Weil             2009-10-06  3286  	struct ceph_msg *msg;
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3287  	struct ceph_mds_request_head_legacy *lhead;
15f519e9f883b3 Alex Markuze          2025-08-12  3288  	struct ceph_path_info path_info1 = {0};
15f519e9f883b3 Alex Markuze          2025-08-12  3289  	struct ceph_path_info path_info2 = {0};
a5ffd7b6e91a12 Xiubo Li              2023-04-26  3290  	struct dentry *old_dentry = NULL;
60267ba35c744d Ilya Dryomov          2020-12-16  3291  	int len;
2f2dc053404feb Sage Weil             2009-10-06  3292  	u16 releases;
2f2dc053404feb Sage Weil             2009-10-06  3293  	void *p, *end;
2f2dc053404feb Sage Weil             2009-10-06  3294  	int ret;
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3295  	bool legacy = !(session->s_con.peer_features & CEPH_FEATURE_FS_BTIME);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3296  	u16 request_head_version = mds_supported_head_version(session);
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3297  	kuid_t caller_fsuid = req->r_cred->fsuid;
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3298  	kgid_t caller_fsgid = req->r_cred->fsgid;
15f519e9f883b3 Alex Markuze          2025-08-12  3299  	bool parent_locked = test_bit(CEPH_MDS_R_PARENT_LOCKED, &req->r_req_flags);
2f2dc053404feb Sage Weil             2009-10-06  3300  
197b7d792d6aea Xiubo Li              2023-06-09  3301  	ret = set_request_path_attr(mdsc, req->r_inode, req->r_dentry,
3dd69aabcef3d8 Jeff Layton           2017-01-31  3302  				    req->r_parent, req->r_path1, req->r_ino1.ino,
15f519e9f883b3 Alex Markuze          2025-08-12  3303  				    &path_info1, parent_locked);
2f2dc053404feb Sage Weil             2009-10-06  3304  	if (ret < 0) {
2f2dc053404feb Sage Weil             2009-10-06  3305  		msg = ERR_PTR(ret);
2f2dc053404feb Sage Weil             2009-10-06  3306  		goto out;
2f2dc053404feb Sage Weil             2009-10-06  3307  	}
2f2dc053404feb Sage Weil             2009-10-06  3308  
15f519e9f883b3 Alex Markuze          2025-08-12  3309  	/*
15f519e9f883b3 Alex Markuze          2025-08-12  3310  	 * When the parent directory's i_rwsem is *not* locked, req->r_parent may
15f519e9f883b3 Alex Markuze          2025-08-12  3311  	 * have become stale (e.g. after a concurrent rename) between the time the
15f519e9f883b3 Alex Markuze          2025-08-12  3312  	 * dentry was looked up and now.  If we detect that the stored r_parent
15f519e9f883b3 Alex Markuze          2025-08-12  3313  	 * does not match the inode number we just encoded for the request, switch
15f519e9f883b3 Alex Markuze          2025-08-12  3314  	 * to the correct inode so that the MDS receives a valid parent reference.
15f519e9f883b3 Alex Markuze          2025-08-12  3315  	 */
15f519e9f883b3 Alex Markuze          2025-08-12  3316  	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
15f519e9f883b3 Alex Markuze          2025-08-12  3317  	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
15f519e9f883b3 Alex Markuze          2025-08-12  3318  		struct inode *old_parent = req->r_parent;
7b1818c032a966 Max Kellermann        2026-12-18  3319  		struct inode *correct_dir = NULL;
7b1818c032a966 Max Kellermann        2026-12-18  3320  
7b1818c032a966 Max Kellermann        2026-12-18  3321  		/* no ceph_get_inode(), it may wait for I_NEW or create one */
7b1818c032a966 Max Kellermann        2026-12-18  3322  		rcu_read_lock();
7b1818c032a966 Max Kellermann        2026-12-18 @3323  		if (req->r_dentry)
7b1818c032a966 Max Kellermann        2026-12-18  3324  			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
7b1818c032a966 Max Kellermann        2026-12-18  3325  		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
7b1818c032a966 Max Kellermann        2026-12-18  3326  			correct_dir = igrab(correct_dir);
7b1818c032a966 Max Kellermann        2026-12-18  3327  		else
7b1818c032a966 Max Kellermann        2026-12-18  3328  			correct_dir = NULL;
7b1818c032a966 Max Kellermann        2026-12-18  3329  		rcu_read_unlock();
7b1818c032a966 Max Kellermann        2026-12-18  3330  		if (correct_dir) {
15f519e9f883b3 Alex Markuze          2025-08-12  3331  			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
15f519e9f883b3 Alex Markuze          2025-08-12  3332  			          ceph_ino(old_parent), path_info1.vino.ino);
15f519e9f883b3 Alex Markuze          2025-08-12  3333  			/*
15f519e9f883b3 Alex Markuze          2025-08-12  3334  			 * Transfer CEPH_CAP_PIN from the old parent to the new one.
15f519e9f883b3 Alex Markuze          2025-08-12  3335  			 * The pin was taken earlier in ceph_mdsc_submit_request().
15f519e9f883b3 Alex Markuze          2025-08-12  3336  			 */
15f519e9f883b3 Alex Markuze          2025-08-12  3337  			ceph_put_cap_refs(ceph_inode(old_parent), CEPH_CAP_PIN);
15f519e9f883b3 Alex Markuze          2025-08-12  3338  			iput(old_parent);
15f519e9f883b3 Alex Markuze          2025-08-12  3339  			req->r_parent = correct_dir;
15f519e9f883b3 Alex Markuze          2025-08-12  3340  			ceph_get_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
15f519e9f883b3 Alex Markuze          2025-08-12  3341  		}
15f519e9f883b3 Alex Markuze          2025-08-12  3342  	}
15f519e9f883b3 Alex Markuze          2025-08-12  3343  
1bcb344086f3ec Jeff Layton           2019-04-15  3344  	/* If r_old_dentry is set, then assume that its parent is locked */
a5ffd7b6e91a12 Xiubo Li              2023-04-26  3345  	if (req->r_old_dentry &&
a5ffd7b6e91a12 Xiubo Li              2023-04-26  3346  	    !(req->r_old_dentry->d_flags & DCACHE_DISCONNECTED))
a5ffd7b6e91a12 Xiubo Li              2023-04-26  3347  		old_dentry = req->r_old_dentry;
197b7d792d6aea Xiubo Li              2023-06-09  3348  	ret = set_request_path_attr(mdsc, NULL, old_dentry,
fd36a71762f3b0 Jeff Layton           2016-12-15  3349  				    req->r_old_dentry_dir,
2f2dc053404feb Sage Weil             2009-10-06  3350  				    req->r_path2, req->r_ino2.ino,
15f519e9f883b3 Alex Markuze          2025-08-12  3351  				    &path_info2, true);
2f2dc053404feb Sage Weil             2009-10-06  3352  	if (ret < 0) {
2f2dc053404feb Sage Weil             2009-10-06  3353  		msg = ERR_PTR(ret);
2f2dc053404feb Sage Weil             2009-10-06  3354  		goto out_free1;
2f2dc053404feb Sage Weil             2009-10-06  3355  	}
2f2dc053404feb Sage Weil             2009-10-06  3356  
24865e75c1a4e7 Jeff Layton           2021-01-14  3357  	req->r_altname = get_fscrypt_altname(req, &req->r_altname_len);
24865e75c1a4e7 Jeff Layton           2021-01-14  3358  	if (IS_ERR(req->r_altname)) {
24865e75c1a4e7 Jeff Layton           2021-01-14  3359  		msg = ERR_CAST(req->r_altname);
24865e75c1a4e7 Jeff Layton           2021-01-14  3360  		req->r_altname = NULL;
24865e75c1a4e7 Jeff Layton           2021-01-14  3361  		goto out_free2;
24865e75c1a4e7 Jeff Layton           2021-01-14  3362  	}
24865e75c1a4e7 Jeff Layton           2021-01-14  3363  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3364  	/*
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3365  	 * For old cephs without supporting the 32bit retry/fwd feature
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3366  	 * it will copy the raw memories directly when decoding the
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3367  	 * requests. While new cephs will decode the head depending the
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3368  	 * version member, so we need to make sure it will be compatible
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3369  	 * with them both.
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3370  	 */
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3371  	if (legacy)
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3372  		len = sizeof(struct ceph_mds_request_head_legacy);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3373  	else if (request_head_version == 1)
2f0805d7c08bea Liang Jie             2025-01-10  3374  		len = offsetofend(struct ceph_mds_request_head, args);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3375  	else if (request_head_version == 2)
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3376  		len = offsetofend(struct ceph_mds_request_head, ext_num_fwd);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3377  	else
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3378  		len = sizeof(struct ceph_mds_request_head);
2f2dc053404feb Sage Weil             2009-10-06  3379  
2d332d5bc42440 Jeff Layton           2020-07-27  3380  	/* filepaths */
2d332d5bc42440 Jeff Layton           2020-07-27  3381  	len += 2 * (1 + sizeof(u32) + sizeof(u64));
15f519e9f883b3 Alex Markuze          2025-08-12  3382  	len += path_info1.pathlen + path_info2.pathlen;
2d332d5bc42440 Jeff Layton           2020-07-27  3383  
2d332d5bc42440 Jeff Layton           2020-07-27  3384  	/* cap releases */
2f2dc053404feb Sage Weil             2009-10-06  3385  	len += sizeof(struct ceph_mds_request_release) *
2f2dc053404feb Sage Weil             2009-10-06  3386  		(!!req->r_inode_drop + !!req->r_dentry_drop +
2f2dc053404feb Sage Weil             2009-10-06  3387  		 !!req->r_old_inode_drop + !!req->r_old_dentry_drop);
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3388  
2f2dc053404feb Sage Weil             2009-10-06  3389  	if (req->r_dentry_drop)
15f519e9f883b3 Alex Markuze          2025-08-12  3390  		len += path_info1.pathlen;
2f2dc053404feb Sage Weil             2009-10-06  3391  	if (req->r_old_dentry_drop)
15f519e9f883b3 Alex Markuze          2025-08-12  3392  		len += path_info2.pathlen;
2f2dc053404feb Sage Weil             2009-10-06  3393  
2d332d5bc42440 Jeff Layton           2020-07-27  3394  	/* MClientRequest tail */
2d332d5bc42440 Jeff Layton           2020-07-27  3395  
2d332d5bc42440 Jeff Layton           2020-07-27  3396  	/* req->r_stamp */
2d332d5bc42440 Jeff Layton           2020-07-27  3397  	len += sizeof(struct ceph_timespec);
2d332d5bc42440 Jeff Layton           2020-07-27  3398  
2d332d5bc42440 Jeff Layton           2020-07-27  3399  	/* gid list */
2d332d5bc42440 Jeff Layton           2020-07-27  3400  	len += sizeof(u32) + (sizeof(u64) * req->r_cred->group_info->ngroups);
2d332d5bc42440 Jeff Layton           2020-07-27  3401  
2d332d5bc42440 Jeff Layton           2020-07-27  3402  	/* alternate name */
24865e75c1a4e7 Jeff Layton           2021-01-14  3403  	len += sizeof(u32) + req->r_altname_len;
2d332d5bc42440 Jeff Layton           2020-07-27  3404  
2d332d5bc42440 Jeff Layton           2020-07-27  3405  	/* fscrypt_auth */
2d332d5bc42440 Jeff Layton           2020-07-27  3406  	len += sizeof(u32); // fscrypt_auth
2d332d5bc42440 Jeff Layton           2020-07-27  3407  	if (req->r_fscrypt_auth)
2d332d5bc42440 Jeff Layton           2020-07-27  3408  		len += ceph_fscrypt_auth_len(req->r_fscrypt_auth);
2d332d5bc42440 Jeff Layton           2020-07-27  3409  
2d332d5bc42440 Jeff Layton           2020-07-27  3410  	/* fscrypt_file */
2d332d5bc42440 Jeff Layton           2020-07-27  3411  	len += sizeof(u32);
16be62fc8a5348 Jeff Layton           2022-08-25  3412  	if (test_bit(CEPH_MDS_R_FSCRYPT_FILE, &req->r_req_flags))
16be62fc8a5348 Jeff Layton           2022-08-25  3413  		len += sizeof(__le64);
2d332d5bc42440 Jeff Layton           2020-07-27  3414  
0d9c1ab3be4c01 Ilya Dryomov          2018-10-15  3415  	msg = ceph_msg_new2(CEPH_MSG_CLIENT_REQUEST, len, 1, GFP_NOFS, false);
a79832f26be370 Sage Weil             2010-04-01  3416  	if (!msg) {
a79832f26be370 Sage Weil             2010-04-01  3417  		msg = ERR_PTR(-ENOMEM);
2f2dc053404feb Sage Weil             2009-10-06  3418  		goto out_free2;
a79832f26be370 Sage Weil             2010-04-01  3419  	}
2f2dc053404feb Sage Weil             2009-10-06  3420  
6df058c025ce34 Sage Weil             2009-12-22  3421  	msg->hdr.tid = cpu_to_le64(req->r_tid);
6df058c025ce34 Sage Weil             2009-12-22  3422  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3423  	lhead = find_legacy_request_head(msg->front.iov_base,
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3424  					 session->s_con.peer_features);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3425  
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3426  	if ((req->r_mnt_idmap != &nop_mnt_idmap) &&
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3427  	    !test_bit(CEPHFS_FEATURE_HAS_OWNER_UIDGID, &session->s_features)) {
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3428  		WARN_ON_ONCE(!IS_CEPH_MDS_OP_NEWINODE(req->r_op));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3429  
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3430  		if (enable_unsafe_idmap) {
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3431  			pr_warn_once_client(cl,
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3432  				"idmapped mount is used and CEPHFS_FEATURE_HAS_OWNER_UIDGID"
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3433  				" is not supported by MDS. UID/GID-based restrictions may"
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3434  				" not work properly.\n");
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3435  
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3436  			caller_fsuid = from_vfsuid(req->r_mnt_idmap, &init_user_ns,
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3437  						   VFSUIDT_INIT(req->r_cred->fsuid));
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3438  			caller_fsgid = from_vfsgid(req->r_mnt_idmap, &init_user_ns,
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3439  						   VFSGIDT_INIT(req->r_cred->fsgid));
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3440  		} else {
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3441  			pr_err_ratelimited_client(cl,
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3442  				"idmapped mount is used and CEPHFS_FEATURE_HAS_OWNER_UIDGID"
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3443  				" is not supported by MDS. Fail request with -EIO.\n");
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3444  
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3445  			ret = -EIO;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3446  			goto out_err;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3447  		}
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3448  	}
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3449  
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3450  	/*
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3451  	 * The ceph_mds_request_head_legacy didn't contain a version field, and
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3452  	 * one was added when we moved the message version from 3->4.
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3453  	 */
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3454  	if (legacy) {
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3455  		msg->hdr.version = cpu_to_le16(3);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3456  		p = msg->front.iov_base + sizeof(*lhead);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3457  	} else if (request_head_version == 1) {
2f0805d7c08bea Liang Jie             2025-01-10  3458  		struct ceph_mds_request_head *nhead = msg->front.iov_base;
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3459  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3460  		msg->hdr.version = cpu_to_le16(4);
2f0805d7c08bea Liang Jie             2025-01-10  3461  		nhead->version = cpu_to_le16(1);
2f0805d7c08bea Liang Jie             2025-01-10  3462  		p = msg->front.iov_base + offsetofend(struct ceph_mds_request_head, args);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3463  	} else if (request_head_version == 2) {
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3464  		struct ceph_mds_request_head *nhead = msg->front.iov_base;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3465  
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3466  		msg->hdr.version = cpu_to_le16(6);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3467  		nhead->version = cpu_to_le16(2);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3468  
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3469  		p = msg->front.iov_base + offsetofend(struct ceph_mds_request_head, ext_num_fwd);
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3470  	} else {
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3471  		struct ceph_mds_request_head *nhead = msg->front.iov_base;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3472  		kuid_t owner_fsuid;
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3473  		kgid_t owner_fsgid;
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3474  
2d332d5bc42440 Jeff Layton           2020-07-27  3475  		msg->hdr.version = cpu_to_le16(6);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3476  		nhead->version = cpu_to_le16(CEPH_MDS_REQUEST_HEAD_VERSION);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3477  		nhead->struct_len = cpu_to_le32(sizeof(struct ceph_mds_request_head));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3478  
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3479  		if (IS_CEPH_MDS_OP_NEWINODE(req->r_op)) {
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3480  			owner_fsuid = from_vfsuid(req->r_mnt_idmap, &init_user_ns,
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3481  						VFSUIDT_INIT(req->r_cred->fsuid));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3482  			owner_fsgid = from_vfsgid(req->r_mnt_idmap, &init_user_ns,
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3483  						VFSGIDT_INIT(req->r_cred->fsgid));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3484  			nhead->owner_uid = cpu_to_le32(from_kuid(&init_user_ns, owner_fsuid));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3485  			nhead->owner_gid = cpu_to_le32(from_kgid(&init_user_ns, owner_fsgid));
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3486  		} else {
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3487  			nhead->owner_uid = cpu_to_le32(-1);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3488  			nhead->owner_gid = cpu_to_le32(-1);
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3489  		}
5ccd8530dd7ba9 Christian Brauner     2023-08-07  3490  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3491  		p = msg->front.iov_base + sizeof(*nhead);
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3492  	}
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3493  
2f2dc053404feb Sage Weil             2009-10-06  3494  	end = msg->front.iov_base + msg->front.iov_len;
2f2dc053404feb Sage Weil             2009-10-06  3495  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3496  	lhead->mdsmap_epoch = cpu_to_le32(mdsc->mdsmap->m_epoch);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3497  	lhead->op = cpu_to_le32(req->r_op);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3498  	lhead->caller_uid = cpu_to_le32(from_kuid(&init_user_ns,
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3499  						  caller_fsuid));
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3500  	lhead->caller_gid = cpu_to_le32(from_kgid(&init_user_ns,
673478b6e59b25 Alexander Mikhalitsyn 2023-08-07  3501  						  caller_fsgid));
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3502  	lhead->ino = cpu_to_le64(req->r_deleg_ino);
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3503  	lhead->args = req->r_args;
2f2dc053404feb Sage Weil             2009-10-06  3504  
15f519e9f883b3 Alex Markuze          2025-08-12  3505  	ceph_encode_filepath(&p, end, path_info1.vino.ino, path_info1.path);
15f519e9f883b3 Alex Markuze          2025-08-12  3506  	ceph_encode_filepath(&p, end, path_info2.vino.ino, path_info2.path);
2f2dc053404feb Sage Weil             2009-10-06  3507  
e979cf50395e24 Sage Weil             2010-07-15  3508  	/* make note of release offset, in case we need to replay */
e979cf50395e24 Sage Weil             2010-07-15  3509  	req->r_request_release_offset = p - msg->front.iov_base;
e979cf50395e24 Sage Weil             2010-07-15  3510  
2f2dc053404feb Sage Weil             2009-10-06  3511  	/* cap releases */
2f2dc053404feb Sage Weil             2009-10-06  3512  	releases = 0;
2f2dc053404feb Sage Weil             2009-10-06  3513  	if (req->r_inode_drop)
2f2dc053404feb Sage Weil             2009-10-06  3514  		releases += ceph_encode_inode_release(&p,
2b0143b5c986be David Howells         2015-03-17 @3515  		      req->r_inode ? req->r_inode : d_inode(req->r_dentry),
719a2514e9bf31 Yan, Zheng            2020-03-05  3516  		      mds, req->r_inode_drop, req->r_inode_unless,
719a2514e9bf31 Yan, Zheng            2020-03-05  3517  		      req->r_op == CEPH_MDS_OP_READDIR);
3fd945a79e147e Jeff Layton           2020-08-07  3518  	if (req->r_dentry_drop) {
3fd945a79e147e Jeff Layton           2020-08-07  3519  		ret = ceph_encode_dentry_release(&p, req->r_dentry,
3dd69aabcef3d8 Jeff Layton           2017-01-31  3520  				req->r_parent, mds, req->r_dentry_drop,
ca6c8ae0f7930d Jeff Layton           2016-12-15  3521  				req->r_dentry_unless);
3fd945a79e147e Jeff Layton           2020-08-07  3522  		if (ret < 0)
3fd945a79e147e Jeff Layton           2020-08-07  3523  			goto out_err;
3fd945a79e147e Jeff Layton           2020-08-07  3524  		releases += ret;
3fd945a79e147e Jeff Layton           2020-08-07  3525  	}
3fd945a79e147e Jeff Layton           2020-08-07  3526  	if (req->r_old_dentry_drop) {
3fd945a79e147e Jeff Layton           2020-08-07  3527  		ret = ceph_encode_dentry_release(&p, req->r_old_dentry,
ca6c8ae0f7930d Jeff Layton           2016-12-15  3528  				req->r_old_dentry_dir, mds,
ca6c8ae0f7930d Jeff Layton           2016-12-15  3529  				req->r_old_dentry_drop,
ca6c8ae0f7930d Jeff Layton           2016-12-15  3530  				req->r_old_dentry_unless);
3fd945a79e147e Jeff Layton           2020-08-07  3531  		if (ret < 0)
3fd945a79e147e Jeff Layton           2020-08-07  3532  			goto out_err;
3fd945a79e147e Jeff Layton           2020-08-07  3533  		releases += ret;
3fd945a79e147e Jeff Layton           2020-08-07  3534  	}
2f2dc053404feb Sage Weil             2009-10-06  3535  	if (req->r_old_inode_drop)
2f2dc053404feb Sage Weil             2009-10-06  3536  		releases += ceph_encode_inode_release(&p,
2b0143b5c986be David Howells         2015-03-17  3537  		      d_inode(req->r_old_dentry),
2f2dc053404feb Sage Weil             2009-10-06  3538  		      mds, req->r_old_inode_drop, req->r_old_inode_unless, 0);
6e6f09231a134e Yan, Zheng            2015-02-27  3539  
6e6f09231a134e Yan, Zheng            2015-02-27  3540  	if (drop_cap_releases) {
6e6f09231a134e Yan, Zheng            2015-02-27  3541  		releases = 0;
6e6f09231a134e Yan, Zheng            2015-02-27  3542  		p = msg->front.iov_base + req->r_request_release_offset;
6e6f09231a134e Yan, Zheng            2015-02-27  3543  	}
6e6f09231a134e Yan, Zheng            2015-02-27  3544  
ce0d5bd3a6c176 Xiubo Li              2023-07-25  3545  	lhead->num_releases = cpu_to_le16(releases);
2f2dc053404feb Sage Weil             2009-10-06  3546  
2d332d5bc42440 Jeff Layton           2020-07-27  3547  	encode_mclientrequest_tail(&p, req);
4f1ddb1ea874c7 Jeff Layton           2020-12-09  3548  
b682c6d41bc233 Xiubo Li              2020-06-30  3549  	if (WARN_ON_ONCE(p > end)) {
b682c6d41bc233 Xiubo Li              2020-06-30  3550  		ceph_msg_put(msg);
b682c6d41bc233 Xiubo Li              2020-06-30  3551  		msg = ERR_PTR(-ERANGE);
b682c6d41bc233 Xiubo Li              2020-06-30  3552  		goto out_free2;
b682c6d41bc233 Xiubo Li              2020-06-30  3553  	}
b682c6d41bc233 Xiubo Li              2020-06-30  3554  
2f2dc053404feb Sage Weil             2009-10-06  3555  	msg->front.iov_len = p - msg->front.iov_base;
2f2dc053404feb Sage Weil             2009-10-06  3556  	msg->hdr.front_len = cpu_to_le32(msg->front.iov_len);
2f2dc053404feb Sage Weil             2009-10-06  3557  
25e6bae356502c Yan, Zheng            2014-09-16  3558  	if (req->r_pagelist) {
25e6bae356502c Yan, Zheng            2014-09-16  3559  		struct ceph_pagelist *pagelist = req->r_pagelist;
25e6bae356502c Yan, Zheng            2014-09-16  3560  		ceph_msg_data_add_pagelist(msg, pagelist);
25e6bae356502c Yan, Zheng            2014-09-16  3561  		msg->hdr.data_len = cpu_to_le32(pagelist->length);
25e6bae356502c Yan, Zheng            2014-09-16  3562  	} else {
25e6bae356502c Yan, Zheng            2014-09-16  3563  		msg->hdr.data_len = 0;
ebf18f47093e96 Alex Elder            2013-03-04  3564  	}
02afca6ca00b79 Alex Elder            2013-02-14  3565  
2f2dc053404feb Sage Weil             2009-10-06  3566  	msg->hdr.data_off = cpu_to_le16(0);
2f2dc053404feb Sage Weil             2009-10-06  3567  
2f2dc053404feb Sage Weil             2009-10-06  3568  out_free2:
15f519e9f883b3 Alex Markuze          2025-08-12  3569  	ceph_mdsc_free_path_info(&path_info2);
2f2dc053404feb Sage Weil             2009-10-06  3570  out_free1:
15f519e9f883b3 Alex Markuze          2025-08-12  3571  	ceph_mdsc_free_path_info(&path_info1);
2f2dc053404feb Sage Weil             2009-10-06  3572  out:
2f2dc053404feb Sage Weil             2009-10-06  3573  	return msg;
3fd945a79e147e Jeff Layton           2020-08-07  3574  out_err:
3fd945a79e147e Jeff Layton           2020-08-07  3575  	ceph_msg_put(msg);
3fd945a79e147e Jeff Layton           2020-08-07  3576  	msg = ERR_PTR(ret);
3fd945a79e147e Jeff Layton           2020-08-07  3577  	goto out_free2;
2f2dc053404feb Sage Weil             2009-10-06  3578  }
2f2dc053404feb Sage Weil             2009-10-06  3579  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
