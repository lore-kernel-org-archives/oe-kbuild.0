Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793562;
	b=VawvURdeugA/pdBpHnpSARe0qSd0zMXW+viNo/r/IKy99d7Na9CCRhHuJYVsApvhw7Fm
	 sJURjI3Brkmx2LKOXPCaqZpkf/dsUDPrH5mn6UvN6qUDUOnAktNU5mQOk1NevNOKGDYEb
	 3T3vMmYUC/BBXZklgpAoIbrERoDO+ZabHyrfp2Xt/vo8P4LxFEf7zwYcpId4JwI98brnZ
	 3xo4pDeGhKYy31AetDB3G8GRwEiEltYbivTktndB44rrMuXSwUulRQryoaUhFJ2idZ23s
	 1V2lZVpf8+wtKz67Nkkx5nOZWvsAhJGjv3Q4odnIO3D17WH7OzS0S9y5W5gm7iwFUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CmV7TMiSJ1C9++b1Mu8+e18MxO1ALAMEklBMNsJAH+M=;
	b=y7ivBHzcSzAu2QnmhlhI1mCDNxM3sUaU5qAvD7Bint+KHIQnLsaekydflLygrcBb7QGw
	 o6aCxWP3n2jvyGm6Ofd8C7fOGfqjl4m+lTVyA6qEXjd38J76PYaXSwOjk05cRAuCrbyn+
	 Cea/cmKWtK/j7x6IH5TbmZ46BZ7kcILgHOSUohnL2zl190R15XX1uT70ooHqdKilal2WV
	 013/sb4S0Khm9Wb1O0mcLVQI1z/D0UOn2t87WempJLj3QA72QsAls06gm1la8TG2sIqex
	 LRmSOeJMHilH6ACw+MzscxAQ4isiCl4i9YJTOhjQPRV7FxYVmcsEKFYp7uz645HgFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N21onbwb;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6C2606A683
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 08:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6C2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N21onbwb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798793563; x=1830329563;
  h=date:from:to:cc:subject:message-id;
  bh=CmV7TMiSJ1C9++b1Mu8+e18MxO1ALAMEklBMNsJAH+M=;
  b=N21onbwbAojs3dgAGxRY3YYBQj2kFGTed6NW4z8HDgRfTwDJJ/L14qUX
   VYg3Y+mCllF9sKRbMUmsVJi3dfDMhVivObLIeROvQt/Ys3kcFWup094GZ
   37aX1LWV0vIz+EIo4BHwstomOD+Lv17OR6axmU7TQO0poKluECQOdJcgx
   EV2JvTPouFi/ye3Rj59W4cnytBqErjfwsMCLOjc+AsK/kWQfCCztkUGnK
   xBsqyBxQFV5RQjQM6Wfrl6Y/9TTzEwOH+CXGRblCYt2NVUPxGZMJ4f3im
   7w8XXAuxgFGwcsbVYPhXob/JDp4lkG/YO++0C4TP758l3HVBDSlCq7kMT
   g==;
X-CSE-ConnectionGUID: gGfMKKTKTXSkG4EPnG/b/Q==
X-CSE-MsgGUID: 6iz81LWBSMuAAr9yZebL3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7604086"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7604086"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:52:41 -0800
X-CSE-ConnectionGUID: CTliXbpoTjumNX671VMSmQ==
X-CSE-MsgGUID: zBnm1sO4QUaeQ96vj5G9tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21369894"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Jan 2027 00:52:39 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYNI-000000000sV-0paa;
	Fri, 01 Jan 2027 08:52:36 +0000
Date: Fri, 01 Jan 2027 09:51:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/ceph/snap.c:1089:7-18: WARNING: array_size is already
 used (line 1069) to compute the same size
Message-ID: <20270101094400.2vjukiOa-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: James Sawyer <james@jamessawyer.co.uk>
CC: Ilya Dryomov <idryomov@gmail.com>
CC: Xiubo Li <xiubo.li@clyso.com>
CC: Alex Markuze <amarkuze@redhat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 5359c8948f65adc2242a9a0bf984c9d0d4edb4f5 ceph: bound the split lists in a snap message before skipping them
date:   9 days ago
:::::: branch date: 9 hours ago
:::::: commit date: 9 days ago
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101094400.2vjukiOa-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5359c8948f65 ("ceph: bound the split lists in a snap message before skipping them")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101094400.2vjukiOa-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ceph/snap.c:1089:7-18: WARNING: array_size is already used (line 1069) to compute the same size
   fs/ceph/snap.c:1091:7-18: WARNING: array_size is already used (line 1070) to compute the same size

vim +1089 fs/ceph/snap.c

963b61eb041e885 Sage Weil    2009-10-06  1016  
963b61eb041e885 Sage Weil    2009-10-06  1017  /*
963b61eb041e885 Sage Weil    2009-10-06  1018   * Handle a snap notification from the MDS.
963b61eb041e885 Sage Weil    2009-10-06  1019   *
963b61eb041e885 Sage Weil    2009-10-06  1020   * This can take two basic forms: the simplest is just a snap creation
963b61eb041e885 Sage Weil    2009-10-06  1021   * or deletion notification on an existing realm.  This should update the
963b61eb041e885 Sage Weil    2009-10-06  1022   * realm and its children.
963b61eb041e885 Sage Weil    2009-10-06  1023   *
963b61eb041e885 Sage Weil    2009-10-06  1024   * The more difficult case is realm creation, due to snap creation at a
963b61eb041e885 Sage Weil    2009-10-06  1025   * new point in the file hierarchy, or due to a rename that moves a file or
963b61eb041e885 Sage Weil    2009-10-06  1026   * directory into another realm.
963b61eb041e885 Sage Weil    2009-10-06  1027   */
963b61eb041e885 Sage Weil    2009-10-06  1028  void ceph_handle_snap(struct ceph_mds_client *mdsc,
2600d2dd5085ab6 Sage Weil    2010-02-22  1029  		      struct ceph_mds_session *session,
963b61eb041e885 Sage Weil    2009-10-06  1030  		      struct ceph_msg *msg)
963b61eb041e885 Sage Weil    2009-10-06  1031  {
38d46409c4639a1 Xiubo Li     2023-06-12  1032  	struct ceph_client *cl = mdsc->fsc->client;
3d14c5d2b6e15c2 Yehuda Sadeh 2010-04-06  1033  	struct super_block *sb = mdsc->fsc->sb;
2600d2dd5085ab6 Sage Weil    2010-02-22  1034  	int mds = session->s_mds;
963b61eb041e885 Sage Weil    2009-10-06  1035  	u64 split;
963b61eb041e885 Sage Weil    2009-10-06  1036  	int op;
963b61eb041e885 Sage Weil    2009-10-06  1037  	int trace_len;
963b61eb041e885 Sage Weil    2009-10-06  1038  	struct ceph_snap_realm *realm = NULL;
963b61eb041e885 Sage Weil    2009-10-06  1039  	void *p = msg->front.iov_base;
963b61eb041e885 Sage Weil    2009-10-06  1040  	void *e = p + msg->front.iov_len;
963b61eb041e885 Sage Weil    2009-10-06  1041  	struct ceph_mds_snap_head *h;
5359c8948f65adc James Sawyer 2026-12-10  1042  	u32 num_split_inos, num_split_realms;
5359c8948f65adc James Sawyer 2026-12-10  1043  	size_t split_len;
963b61eb041e885 Sage Weil    2009-10-06  1044  	__le64 *split_inos = NULL, *split_realms = NULL;
963b61eb041e885 Sage Weil    2009-10-06  1045  	int i;
963b61eb041e885 Sage Weil    2009-10-06  1046  	int locked_rwsem = 0;
a68e564adcaa69b Xiubo Li     2023-02-01  1047  	bool close_sessions = false;
963b61eb041e885 Sage Weil    2009-10-06  1048  
e3dfcab2080dc1f Xiubo Li     2022-12-21  1049  	if (!ceph_inc_mds_stopping_blocker(mdsc, session))
e3dfcab2080dc1f Xiubo Li     2022-12-21  1050  		return;
e3dfcab2080dc1f Xiubo Li     2022-12-21  1051  
963b61eb041e885 Sage Weil    2009-10-06  1052  	/* decode */
963b61eb041e885 Sage Weil    2009-10-06  1053  	if (msg->front.iov_len < sizeof(*h))
963b61eb041e885 Sage Weil    2009-10-06  1054  		goto bad;
963b61eb041e885 Sage Weil    2009-10-06  1055  	h = p;
963b61eb041e885 Sage Weil    2009-10-06  1056  	op = le32_to_cpu(h->op);
963b61eb041e885 Sage Weil    2009-10-06  1057  	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
963b61eb041e885 Sage Weil    2009-10-06  1058  					  * existing realm */
963b61eb041e885 Sage Weil    2009-10-06  1059  	num_split_inos = le32_to_cpu(h->num_split_inos);
963b61eb041e885 Sage Weil    2009-10-06  1060  	num_split_realms = le32_to_cpu(h->num_split_realms);
963b61eb041e885 Sage Weil    2009-10-06  1061  	trace_len = le32_to_cpu(h->trace_len);
963b61eb041e885 Sage Weil    2009-10-06  1062  	p += sizeof(*h);
963b61eb041e885 Sage Weil    2009-10-06  1063  
5359c8948f65adc James Sawyer 2026-12-10  1064  	/*
5359c8948f65adc James Sawyer 2026-12-10  1065  	 * Both paths below step over the two lists. size_add() and
5359c8948f65adc James Sawyer 2026-12-10  1066  	 * array_size() saturate, so bogus counts fail the room checks
5359c8948f65adc James Sawyer 2026-12-10  1067  	 * instead of wrapping.
5359c8948f65adc James Sawyer 2026-12-10  1068  	 */
5359c8948f65adc James Sawyer 2026-12-10 @1069  	split_len = size_add(array_size(num_split_inos, sizeof(u64)),
5359c8948f65adc James Sawyer 2026-12-10  1070  			     array_size(num_split_realms, sizeof(u64)));
5359c8948f65adc James Sawyer 2026-12-10  1071  
38d46409c4639a1 Xiubo Li     2023-06-12  1072  	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
38d46409c4639a1 Xiubo Li     2023-06-12  1073  	      ceph_snap_op_name(op), split, trace_len);
963b61eb041e885 Sage Weil    2009-10-06  1074  
963b61eb041e885 Sage Weil    2009-10-06  1075  	down_write(&mdsc->snap_rwsem);
963b61eb041e885 Sage Weil    2009-10-06  1076  	locked_rwsem = 1;
963b61eb041e885 Sage Weil    2009-10-06  1077  
963b61eb041e885 Sage Weil    2009-10-06  1078  	if (op == CEPH_SNAP_OP_SPLIT) {
963b61eb041e885 Sage Weil    2009-10-06  1079  		struct ceph_mds_snap_realm *ri;
963b61eb041e885 Sage Weil    2009-10-06  1080  
963b61eb041e885 Sage Weil    2009-10-06  1081  		/*
963b61eb041e885 Sage Weil    2009-10-06  1082  		 * A "split" breaks part of an existing realm off into
963b61eb041e885 Sage Weil    2009-10-06  1083  		 * a new realm.  The MDS provides a list of inodes
963b61eb041e885 Sage Weil    2009-10-06  1084  		 * (with caps) and child realms that belong to the new
963b61eb041e885 Sage Weil    2009-10-06  1085  		 * child.
963b61eb041e885 Sage Weil    2009-10-06  1086  		 */
5359c8948f65adc James Sawyer 2026-12-10  1087  		ceph_decode_need(&p, e, split_len, bad);
963b61eb041e885 Sage Weil    2009-10-06  1088  		split_inos = p;
963b61eb041e885 Sage Weil    2009-10-06 @1089  		p += sizeof(u64) * num_split_inos;
963b61eb041e885 Sage Weil    2009-10-06  1090  		split_realms = p;
963b61eb041e885 Sage Weil    2009-10-06  1091  		p += sizeof(u64) * num_split_realms;
963b61eb041e885 Sage Weil    2009-10-06  1092  		ceph_decode_need(&p, e, sizeof(*ri), bad);
963b61eb041e885 Sage Weil    2009-10-06  1093  		/* we will peek at realm info here, but will _not_
963b61eb041e885 Sage Weil    2009-10-06  1094  		 * advance p, as the realm update will occur below in
963b61eb041e885 Sage Weil    2009-10-06  1095  		 * ceph_update_snap_trace. */
963b61eb041e885 Sage Weil    2009-10-06  1096  		ri = p;
963b61eb041e885 Sage Weil    2009-10-06  1097  
963b61eb041e885 Sage Weil    2009-10-06  1098  		realm = ceph_lookup_snap_realm(mdsc, split);
963b61eb041e885 Sage Weil    2009-10-06  1099  		if (!realm) {
963b61eb041e885 Sage Weil    2009-10-06  1100  			realm = ceph_create_snap_realm(mdsc, split);
963b61eb041e885 Sage Weil    2009-10-06  1101  			if (IS_ERR(realm))
963b61eb041e885 Sage Weil    2009-10-06  1102  				goto out;
963b61eb041e885 Sage Weil    2009-10-06  1103  		}
963b61eb041e885 Sage Weil    2009-10-06  1104  
38d46409c4639a1 Xiubo Li     2023-06-12  1105  		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
963b61eb041e885 Sage Weil    2009-10-06  1106  		for (i = 0; i < num_split_inos; i++) {
963b61eb041e885 Sage Weil    2009-10-06  1107  			struct ceph_vino vino = {
963b61eb041e885 Sage Weil    2009-10-06  1108  				.ino = le64_to_cpu(split_inos[i]),
963b61eb041e885 Sage Weil    2009-10-06  1109  				.snap = CEPH_NOSNAP,
963b61eb041e885 Sage Weil    2009-10-06  1110  			};
963b61eb041e885 Sage Weil    2009-10-06  1111  			struct inode *inode = ceph_find_inode(sb, vino);
963b61eb041e885 Sage Weil    2009-10-06  1112  			struct ceph_inode_info *ci;
963b61eb041e885 Sage Weil    2009-10-06  1113  
963b61eb041e885 Sage Weil    2009-10-06  1114  			if (!inode)
963b61eb041e885 Sage Weil    2009-10-06  1115  				continue;
963b61eb041e885 Sage Weil    2009-10-06  1116  			ci = ceph_inode(inode);
963b61eb041e885 Sage Weil    2009-10-06  1117  
be655596b3de587 Sage Weil    2011-11-30  1118  			spin_lock(&ci->i_ceph_lock);
963b61eb041e885 Sage Weil    2009-10-06  1119  			if (!ci->i_snap_realm)
963b61eb041e885 Sage Weil    2009-10-06  1120  				goto skip_inode;
963b61eb041e885 Sage Weil    2009-10-06  1121  			/*
963b61eb041e885 Sage Weil    2009-10-06  1122  			 * If this inode belongs to a realm that was
963b61eb041e885 Sage Weil    2009-10-06  1123  			 * created after our new realm, we experienced
963b61eb041e885 Sage Weil    2009-10-06  1124  			 * a race (due to another split notifications
963b61eb041e885 Sage Weil    2009-10-06  1125  			 * arriving from a different MDS).  So skip
963b61eb041e885 Sage Weil    2009-10-06  1126  			 * this inode.
963b61eb041e885 Sage Weil    2009-10-06  1127  			 */
963b61eb041e885 Sage Weil    2009-10-06  1128  			if (ci->i_snap_realm->created >
963b61eb041e885 Sage Weil    2009-10-06  1129  			    le64_to_cpu(ri->created)) {
38d46409c4639a1 Xiubo Li     2023-06-12  1130  				doutc(cl, " leaving %p %llx.%llx in newer realm %llx %p\n",
ad5255c1ea9c64b Xiubo Li     2022-02-23  1131  				      inode, ceph_vinop(inode), ci->i_snap_realm->ino,
963b61eb041e885 Sage Weil    2009-10-06  1132  				      ci->i_snap_realm);
963b61eb041e885 Sage Weil    2009-10-06  1133  				goto skip_inode;
963b61eb041e885 Sage Weil    2009-10-06  1134  			}
38d46409c4639a1 Xiubo Li     2023-06-12  1135  			doutc(cl, " will move %p %llx.%llx to split realm %llx %p\n",
ad5255c1ea9c64b Xiubo Li     2022-02-23  1136  			      inode, ceph_vinop(inode), realm->ino, realm);
963b61eb041e885 Sage Weil    2009-10-06  1137  
ae00d4f37f4df56 Sage Weil    2010-09-16  1138  			ceph_get_snap_realm(mdsc, realm);
0ba92e1c5f7ce7e Jeff Layton  2021-08-02  1139  			ceph_change_snap_realm(inode, realm);
0ba92e1c5f7ce7e Jeff Layton  2021-08-02  1140  			spin_unlock(&ci->i_ceph_lock);
23c2c76ead541b3 Jeff Layton  2021-06-04  1141  			iput(inode);
963b61eb041e885 Sage Weil    2009-10-06  1142  			continue;
963b61eb041e885 Sage Weil    2009-10-06  1143  
963b61eb041e885 Sage Weil    2009-10-06  1144  skip_inode:
be655596b3de587 Sage Weil    2011-11-30  1145  			spin_unlock(&ci->i_ceph_lock);
23c2c76ead541b3 Jeff Layton  2021-06-04  1146  			iput(inode);
963b61eb041e885 Sage Weil    2009-10-06  1147  		}
963b61eb041e885 Sage Weil    2009-10-06  1148  
963b61eb041e885 Sage Weil    2009-10-06  1149  		/* we may have taken some of the old realm's children. */
963b61eb041e885 Sage Weil    2009-10-06  1150  		for (i = 0; i < num_split_realms; i++) {
963b61eb041e885 Sage Weil    2009-10-06  1151  			struct ceph_snap_realm *child =
982d6011bc30a26 Yan, Zheng   2014-12-23  1152  				__lookup_snap_realm(mdsc,
963b61eb041e885 Sage Weil    2009-10-06  1153  					   le64_to_cpu(split_realms[i]));
963b61eb041e885 Sage Weil    2009-10-06  1154  			if (!child)
963b61eb041e885 Sage Weil    2009-10-06  1155  				continue;
963b61eb041e885 Sage Weil    2009-10-06  1156  			adjust_snap_realm_parent(mdsc, child, realm->ino);
963b61eb041e885 Sage Weil    2009-10-06  1157  		}
4cafd0400bcb618 Xiubo Li     2023-05-18  1158  	} else {
4cafd0400bcb618 Xiubo Li     2023-05-18  1159  		/*
4cafd0400bcb618 Xiubo Li     2023-05-18  1160  		 * In the non-split case both 'num_split_inos' and
4cafd0400bcb618 Xiubo Li     2023-05-18  1161  		 * 'num_split_realms' should be 0, making this a no-op.
4cafd0400bcb618 Xiubo Li     2023-05-18  1162  		 * However the MDS happens to populate 'split_realms' list
4cafd0400bcb618 Xiubo Li     2023-05-18  1163  		 * in one of the UPDATE op cases by mistake.
4cafd0400bcb618 Xiubo Li     2023-05-18  1164  		 *
4cafd0400bcb618 Xiubo Li     2023-05-18  1165  		 * Skip both lists just in case to ensure that 'p' is
4cafd0400bcb618 Xiubo Li     2023-05-18  1166  		 * positioned at the start of realm info, as expected by
4cafd0400bcb618 Xiubo Li     2023-05-18  1167  		 * ceph_update_snap_trace().
5359c8948f65adc James Sawyer 2026-12-10  1168  		 *
5359c8948f65adc James Sawyer 2026-12-10  1169  		 * If the lists do not fit, leave p at the end of the
5359c8948f65adc James Sawyer 2026-12-10  1170  		 * message: ceph_update_snap_trace() then rejects the trace
5359c8948f65adc James Sawyer 2026-12-10  1171  		 * as corrupt and fences I/O, and the MDS sessions are
5359c8948f65adc James Sawyer 2026-12-10  1172  		 * closed below, as for any other corrupt trace.
4cafd0400bcb618 Xiubo Li     2023-05-18  1173  		 */
5359c8948f65adc James Sawyer 2026-12-10  1174  		if (ceph_has_room(&p, e, split_len))
5359c8948f65adc James Sawyer 2026-12-10  1175  			p += split_len;
5359c8948f65adc James Sawyer 2026-12-10  1176  		else
5359c8948f65adc James Sawyer 2026-12-10  1177  			p = e;
963b61eb041e885 Sage Weil    2009-10-06  1178  	}
963b61eb041e885 Sage Weil    2009-10-06  1179  
963b61eb041e885 Sage Weil    2009-10-06  1180  	/*
963b61eb041e885 Sage Weil    2009-10-06  1181  	 * update using the provided snap trace. if we are deleting a
963b61eb041e885 Sage Weil    2009-10-06  1182  	 * snap, we can avoid queueing cap_snaps.
963b61eb041e885 Sage Weil    2009-10-06  1183  	 */
a68e564adcaa69b Xiubo Li     2023-02-01  1184  	if (ceph_update_snap_trace(mdsc, p, e,
a68e564adcaa69b Xiubo Li     2023-02-01  1185  				   op == CEPH_SNAP_OP_DESTROY,
a68e564adcaa69b Xiubo Li     2023-02-01  1186  				   NULL)) {
a68e564adcaa69b Xiubo Li     2023-02-01  1187  		close_sessions = true;
a68e564adcaa69b Xiubo Li     2023-02-01  1188  		goto bad;
a68e564adcaa69b Xiubo Li     2023-02-01  1189  	}
963b61eb041e885 Sage Weil    2009-10-06  1190  
ae00d4f37f4df56 Sage Weil    2010-09-16  1191  	if (op == CEPH_SNAP_OP_SPLIT)
963b61eb041e885 Sage Weil    2009-10-06  1192  		/* we took a reference when we created the realm, above */
963b61eb041e885 Sage Weil    2009-10-06  1193  		ceph_put_snap_realm(mdsc, realm);
963b61eb041e885 Sage Weil    2009-10-06  1194  
963b61eb041e885 Sage Weil    2009-10-06  1195  	__cleanup_empty_realms(mdsc);
963b61eb041e885 Sage Weil    2009-10-06  1196  
963b61eb041e885 Sage Weil    2009-10-06  1197  	up_write(&mdsc->snap_rwsem);
963b61eb041e885 Sage Weil    2009-10-06  1198  
963b61eb041e885 Sage Weil    2009-10-06  1199  	flush_snaps(mdsc);
e3dfcab2080dc1f Xiubo Li     2022-12-21  1200  	ceph_dec_mds_stopping_blocker(mdsc);
963b61eb041e885 Sage Weil    2009-10-06  1201  	return;
963b61eb041e885 Sage Weil    2009-10-06  1202  
963b61eb041e885 Sage Weil    2009-10-06  1203  bad:
38d46409c4639a1 Xiubo Li     2023-06-12  1204  	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
9ec7cab14e6de73 Sage Weil    2009-12-14  1205  	ceph_msg_dump(msg);
963b61eb041e885 Sage Weil    2009-10-06  1206  out:
963b61eb041e885 Sage Weil    2009-10-06  1207  	if (locked_rwsem)
963b61eb041e885 Sage Weil    2009-10-06  1208  		up_write(&mdsc->snap_rwsem);
a68e564adcaa69b Xiubo Li     2023-02-01  1209  
e3dfcab2080dc1f Xiubo Li     2022-12-21  1210  	ceph_dec_mds_stopping_blocker(mdsc);
e3dfcab2080dc1f Xiubo Li     2022-12-21  1211  
a68e564adcaa69b Xiubo Li     2023-02-01  1212  	if (close_sessions)
a68e564adcaa69b Xiubo Li     2023-02-01  1213  		ceph_mdsc_close_sessions(mdsc);
963b61eb041e885 Sage Weil    2009-10-06  1214  	return;
963b61eb041e885 Sage Weil    2009-10-06  1215  }
75c9627efb7288e Yan, Zheng   2017-12-14  1216  

:::::: The code at line 1089 was first introduced by commit
:::::: 963b61eb041e8850807d95f8d7a4c6a454c45000 ceph: snapshot management

:::::: TO: Sage Weil <sage@newdream.net>
:::::: CC: Sage Weil <sage@newdream.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
