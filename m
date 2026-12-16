Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392131;
	b=doSyFvMYMZETcQRCkOyd0eACQIQp6zBw0TsSxtVLgwql/tbVOzEWPtwALQcPAR3mGXbP
	 OWecBGMkJqjXNPaf9NqbiBrIINxPdI26YBG9v7Dfj+EP8BXX7kEo1QYrUCayp6GQfcUaP
	 R4IrvGrxInInzPGcOPQM6/P7+rGFjV5j4l9LYQb/iZgHpQBgT8139ji9NoHIizVf5EXtr
	 CkFJsFcwnk9fjRg0J1Piu2Z9nl4rmhnHWpm8tsQZXRMvny1G8pRA170OtF6K3GfF2uOSS
	 ODNteLJXu6Xh+ZFjpX2Lu6SVoKE04PrCROt9fgzQxzbhGF94KbSwAg2FjXlZqD6RNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZS5mnGx9N8IBMHgcPEJWownU0BEVj8KqJ8SvdjtQRfs=;
	b=W54xOzlVzmVQn/1A8fg2V6n+Rpka7ONovGJQB/8bhgWpvpa/USuscyiBl6q3+BZ2JK3o
	 i9XYBXGWV7BWhO7yr3rzAXBsovpF6JD1vo+994jIQ7X0YOWT7tFAXqLCcz847+9v4sPMf
	 4q6pUFD3GwphbwRorcjmy5CRJTle6RYXA2DNZDUE4RUboQgjiqkq5jYjPFvPBparRQD3R
	 HOzW7gPLCI0ulRjDTc/HsAzxpbOFuCz09zCQIL/YJfe+lPTZ3D0LWq9Oy/qEDXpOecBvE
	 CeH1dl1hSuupDOeIXrzScSTO8lHnYTK0T/HwqogGDeTSHWEojxZ7FvegcdtIK82kwYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Y/TLXUX6";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FE5606A32E
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 03:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FE5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y/TLXUX6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797392131; x=1828928131;
  h=date:from:to:cc:subject:message-id;
  bh=ZS5mnGx9N8IBMHgcPEJWownU0BEVj8KqJ8SvdjtQRfs=;
  b=Y/TLXUX6Imc7gKdN0okdiNd60T03VgYCpYiDZcNuDJCSEPHH6F1/lAcw
   BSselveWcb1758bRnASSIu+H79M4fcby+m7T+O0EfONtQAVd823N7bJ1U
   v60w5ksVbaqQ19517lZyZaeknk2g9JNcdo59dnXm/Dc/gBs4lFvuLsuvQ
   pZl40nT2neKc2uYfquKMYsjTOErlWWLpOGvPkVAIiBOIbr1SIVJUKvwM5
   +rxryn2DSgCCXXm542gtGxhbULxouyvGfUfPsnYrhIOdTFmKZdM0zDdvU
   /lYdWkvgufVHGIIfmYE+khTvQUOGgZYgqmMaCFzvVYDVh0/rQlrikj4A1
   Q==;
X-CSE-ConnectionGUID: 1iF+LCumQyiI6q044qHzvA==
X-CSE-MsgGUID: HqYIU2XkR1K9KURf6bia3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488383"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488383"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:35:30 -0800
X-CSE-ConnectionGUID: nuKipnbyQLGY5fsd9IkZow==
X-CSE-MsgGUID: 7zqs2AviQguwAqsY93yDKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17690968"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 19:35:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdfnZ-000000003Vv-49Mo;
	Wed, 16 Dec 2026 03:35:25 +0000
Date: Wed, 16 Dec 2026 04:35:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [ceph-client:testing 32/43] fs/ceph/inode.c:1772
 ceph_fill_trace() error: we previously assumed 'rinfo->targeti.in' could be
 null (see line 1695)
Message-ID: <20261216042429.Gp9JAKqk-lkp@intel.com>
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
CC: ceph-devel@vger.kernel.org
TO: Zong Cao <zong.carry@gmail.com>
CC: Alex Markuze <amarkuze@redhat.com>

tree:   https://github.com/ceph/ceph-client.git testing
head:   52117d176e394dade7c2ef9d39db3d623f0d92cc
commit: f812377be58cebca97d020b7dad354bc3c71a477 [32/43] ceph: reject mismatched parent dir and unlock new reply dir inodes
:::::: branch date: 14 hours ago
:::::: commit date: 2 days ago
config: riscv-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216042429.Gp9JAKqk-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261216042429.Gp9JAKqk-lkp@intel.com/

smatch warnings:
fs/ceph/inode.c:1772 ceph_fill_trace() error: we previously assumed 'rinfo->targeti.in' could be null (see line 1695)
fs/ceph/inode.c:1861 ceph_fill_trace() error: we previously assumed 'rinfo->diri.in' could be null (see line 1692)

vim +1772 fs/ceph/inode.c

355da1eb7a1f91c Sage Weil          2009-10-06  1658  
355da1eb7a1f91c Sage Weil          2009-10-06  1659  /*
355da1eb7a1f91c Sage Weil          2009-10-06  1660   * Incorporate results into the local cache.  This is either just
355da1eb7a1f91c Sage Weil          2009-10-06  1661   * one inode, or a directory, dentry, and possibly linked-to inode (e.g.,
355da1eb7a1f91c Sage Weil          2009-10-06  1662   * after a lookup).
355da1eb7a1f91c Sage Weil          2009-10-06  1663   *
355da1eb7a1f91c Sage Weil          2009-10-06  1664   * A reply may contain
355da1eb7a1f91c Sage Weil          2009-10-06  1665   *         a directory inode along with a dentry.
355da1eb7a1f91c Sage Weil          2009-10-06  1666   *  and/or a target inode
355da1eb7a1f91c Sage Weil          2009-10-06  1667   *
355da1eb7a1f91c Sage Weil          2009-10-06  1668   * Called with snap_rwsem (read).
355da1eb7a1f91c Sage Weil          2009-10-06  1669   */
f5a03b080450784 Jeff Layton        2017-01-31  1670  int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
355da1eb7a1f91c Sage Weil          2009-10-06  1671  {
f5a03b080450784 Jeff Layton        2017-01-31  1672  	struct ceph_mds_session *session = req->r_session;
355da1eb7a1f91c Sage Weil          2009-10-06  1673  	struct ceph_mds_reply_info_parsed *rinfo = &req->r_reply_info;
355da1eb7a1f91c Sage Weil          2009-10-06  1674  	struct inode *in = NULL;
f5d55f03973f79a Jeff Layton        2017-01-27  1675  	struct ceph_vino tvino, dvino;
5995d90d2d19f33 Xiubo Li           2023-06-12  1676  	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
38d46409c4639a1 Xiubo Li           2023-06-12  1677  	struct ceph_client *cl = fsc->client;
bec324f33d1ed34 Alex Markuze       2025-08-12  1678  	struct inode *parent_dir = NULL;
355da1eb7a1f91c Sage Weil          2009-10-06  1679  	int err = 0;
355da1eb7a1f91c Sage Weil          2009-10-06  1680  
11add64882a23ce Alex Markuze       2026-11-22  1681  	doutc(cl, "%p is_dentry %d is_target %d\n", req,
355da1eb7a1f91c Sage Weil          2009-10-06  1682  	      rinfo->head->is_dentry, rinfo->head->is_target);
355da1eb7a1f91c Sage Weil          2009-10-06  1683  
355da1eb7a1f91c Sage Weil          2009-10-06  1684  	if (!rinfo->head->is_target && !rinfo->head->is_dentry) {
11add64882a23ce Alex Markuze       2026-11-22  1685  		doutc(cl, "reply is empty!\n");
3dd69aabcef3d83 Jeff Layton        2017-01-31  1686  		if (rinfo->head->result == 0 && req->r_parent)
167c9e352deb7e2 Sage Weil          2010-05-14  1687  			ceph_invalidate_dir_request(req);
355da1eb7a1f91c Sage Weil          2009-10-06  1688  		return 0;
355da1eb7a1f91c Sage Weil          2009-10-06  1689  	}
355da1eb7a1f91c Sage Weil          2009-10-06  1690  
355da1eb7a1f91c Sage Weil          2009-10-06  1691  	if (rinfo->head->is_dentry) {
f812377be58cebc Zong Cao           2026-12-08 @1692  		if (rinfo->diri.in) {
f812377be58cebc Zong Cao           2026-12-08  1693  			dvino.ino = le64_to_cpu(rinfo->diri.in->ino);
f812377be58cebc Zong Cao           2026-12-08  1694  			dvino.snap = le64_to_cpu(rinfo->diri.in->snapid);
f812377be58cebc Zong Cao           2026-12-08 @1695  			if (unlikely(rinfo->head->is_target &&
f812377be58cebc Zong Cao           2026-12-08  1696  				     rinfo->targeti.in &&
f812377be58cebc Zong Cao           2026-12-08  1697  				     le64_to_cpu(rinfo->targeti.in->ino) == dvino.ino &&
f812377be58cebc Zong Cao           2026-12-08  1698  				     le64_to_cpu(rinfo->targeti.in->snapid) == dvino.snap)) {
f812377be58cebc Zong Cao           2026-12-08  1699  				err = -EIO;
f812377be58cebc Zong Cao           2026-12-08  1700  				goto done;
f812377be58cebc Zong Cao           2026-12-08  1701  			}
f812377be58cebc Zong Cao           2026-12-08  1702  			if (unlikely(req->r_parent &&
f812377be58cebc Zong Cao           2026-12-08  1703  				     test_bit(CEPH_MDS_R_PARENT_LOCKED,
f812377be58cebc Zong Cao           2026-12-08  1704  					      &req->r_req_flags) &&
f812377be58cebc Zong Cao           2026-12-08  1705  				     !test_bit(CEPH_MDS_R_ABORTED,
f812377be58cebc Zong Cao           2026-12-08  1706  					       &req->r_req_flags) &&
f812377be58cebc Zong Cao           2026-12-08  1707  				     !ceph_vino_matches_parent(req->r_parent,
f812377be58cebc Zong Cao           2026-12-08  1708  							       dvino))) {
f812377be58cebc Zong Cao           2026-12-08  1709  				err = -EIO;
f812377be58cebc Zong Cao           2026-12-08  1710  				goto done;
f812377be58cebc Zong Cao           2026-12-08  1711  			}
f812377be58cebc Zong Cao           2026-12-08  1712  		}
f812377be58cebc Zong Cao           2026-12-08  1713  
bec324f33d1ed34 Alex Markuze       2025-08-12  1714  		/*
bec324f33d1ed34 Alex Markuze       2025-08-12  1715  		 * r_parent may be stale, in cases when R_PARENT_LOCKED is not set,
bec324f33d1ed34 Alex Markuze       2025-08-12  1716  		 * so we need to get the correct inode
bec324f33d1ed34 Alex Markuze       2025-08-12  1717  		 */
bec324f33d1ed34 Alex Markuze       2025-08-12  1718  		parent_dir = ceph_get_reply_dir(sb, req->r_parent, rinfo);
bec324f33d1ed34 Alex Markuze       2025-08-12  1719  		if (unlikely(IS_ERR(parent_dir))) {
bec324f33d1ed34 Alex Markuze       2025-08-12  1720  			err = PTR_ERR(parent_dir);
bec324f33d1ed34 Alex Markuze       2025-08-12  1721  			goto done;
bec324f33d1ed34 Alex Markuze       2025-08-12  1722  		}
bec324f33d1ed34 Alex Markuze       2025-08-12  1723  		if (parent_dir) {
4a1c5434792df72 Alex Markuze       2026-02-10  1724  			ceph_inode_set_subvolume(parent_dir,
4a1c5434792df72 Alex Markuze       2026-02-10  1725  						 rinfo->diri.subvolume_id);
bec324f33d1ed34 Alex Markuze       2025-08-12  1726  			err = ceph_fill_inode(parent_dir, NULL, &rinfo->diri,
966c716018de1c0 Jeff Layton        2019-12-05  1727  					      rinfo->dirfrag, session, -1,
5b1daecd59f95eb Sage Weil          2010-01-25  1728  					      &req->r_caps_reservation);
5b1daecd59f95eb Sage Weil          2010-01-25  1729  			if (err < 0)
19913b4eac4a230 Yan, Zheng         2014-03-06  1730  				goto done;
f812377be58cebc Zong Cao           2026-12-08  1731  			if (parent_dir != req->r_parent &&
f812377be58cebc Zong Cao           2026-12-08  1732  			    (inode_state_read_once(parent_dir) & I_NEW))
f812377be58cebc Zong Cao           2026-12-08  1733  				unlock_new_inode(parent_dir);
6c5e50fa614fea5 Sage Weil          2012-08-21  1734  		} else {
6c5e50fa614fea5 Sage Weil          2012-08-21  1735  			WARN_ON_ONCE(1);
6c5e50fa614fea5 Sage Weil          2012-08-21  1736  		}
19913b4eac4a230 Yan, Zheng         2014-03-06  1737  
bec324f33d1ed34 Alex Markuze       2025-08-12  1738  		if (parent_dir && req->r_op == CEPH_MDS_OP_LOOKUPNAME &&
74c9e6bf4c888e4 Yan, Zheng         2018-09-28  1739  		    test_bit(CEPH_MDS_R_PARENT_LOCKED, &req->r_req_flags) &&
74c9e6bf4c888e4 Yan, Zheng         2018-09-28  1740  		    !test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
855290962c55812 Jeff Layton        2020-08-10  1741  			bool is_nokey = false;
19913b4eac4a230 Yan, Zheng         2014-03-06  1742  			struct qstr dname;
19913b4eac4a230 Yan, Zheng         2014-03-06  1743  			struct dentry *dn, *parent;
855290962c55812 Jeff Layton        2020-08-10  1744  			struct fscrypt_str oname = FSTR_INIT(NULL, 0);
bec324f33d1ed34 Alex Markuze       2025-08-12  1745  			struct ceph_fname fname = { .dir	= parent_dir,
855290962c55812 Jeff Layton        2020-08-10  1746  						    .name	= rinfo->dname,
855290962c55812 Jeff Layton        2020-08-10  1747  						    .ctext	= rinfo->altname,
855290962c55812 Jeff Layton        2020-08-10  1748  						    .name_len	= rinfo->dname_len,
855290962c55812 Jeff Layton        2020-08-10  1749  						    .ctext_len	= rinfo->altname_len };
19913b4eac4a230 Yan, Zheng         2014-03-06  1750  
19913b4eac4a230 Yan, Zheng         2014-03-06  1751  			BUG_ON(!rinfo->head->is_target);
19913b4eac4a230 Yan, Zheng         2014-03-06  1752  			BUG_ON(req->r_dentry);
19913b4eac4a230 Yan, Zheng         2014-03-06  1753  
bec324f33d1ed34 Alex Markuze       2025-08-12  1754  			parent = d_find_any_alias(parent_dir);
19913b4eac4a230 Yan, Zheng         2014-03-06  1755  			BUG_ON(!parent);
19913b4eac4a230 Yan, Zheng         2014-03-06  1756  
bec324f33d1ed34 Alex Markuze       2025-08-12  1757  			err = ceph_fname_alloc_buffer(parent_dir, &oname);
855290962c55812 Jeff Layton        2020-08-10  1758  			if (err < 0) {
855290962c55812 Jeff Layton        2020-08-10  1759  				dput(parent);
855290962c55812 Jeff Layton        2020-08-10  1760  				goto done;
855290962c55812 Jeff Layton        2020-08-10  1761  			}
855290962c55812 Jeff Layton        2020-08-10  1762  
855290962c55812 Jeff Layton        2020-08-10  1763  			err = ceph_fname_to_usr(&fname, NULL, &oname, &is_nokey);
855290962c55812 Jeff Layton        2020-08-10  1764  			if (err < 0) {
855290962c55812 Jeff Layton        2020-08-10  1765  				dput(parent);
bec324f33d1ed34 Alex Markuze       2025-08-12  1766  				ceph_fname_free_buffer(parent_dir, &oname);
855290962c55812 Jeff Layton        2020-08-10  1767  				goto done;
855290962c55812 Jeff Layton        2020-08-10  1768  			}
855290962c55812 Jeff Layton        2020-08-10  1769  			dname.name = oname.name;
855290962c55812 Jeff Layton        2020-08-10  1770  			dname.len = oname.len;
8387ff2577eb9ed Linus Torvalds     2016-06-10  1771  			dname.hash = full_name_hash(parent, dname.name, dname.len);
f5d55f03973f79a Jeff Layton        2017-01-27 @1772  			tvino.ino = le64_to_cpu(rinfo->targeti.in->ino);
f5d55f03973f79a Jeff Layton        2017-01-27  1773  			tvino.snap = le64_to_cpu(rinfo->targeti.in->snapid);
19913b4eac4a230 Yan, Zheng         2014-03-06  1774  retry_lookup:
19913b4eac4a230 Yan, Zheng         2014-03-06  1775  			dn = d_lookup(parent, &dname);
11add64882a23ce Alex Markuze       2026-11-22  1776  			doutc(cl, "d_lookup on parent=%p name=%.*s got %p\n",
11add64882a23ce Alex Markuze       2026-11-22  1777  			      parent, dname.len, dname.name, dn);
19913b4eac4a230 Yan, Zheng         2014-03-06  1778  
19913b4eac4a230 Yan, Zheng         2014-03-06  1779  			if (!dn) {
19913b4eac4a230 Yan, Zheng         2014-03-06  1780  				dn = d_alloc(parent, &dname);
11add64882a23ce Alex Markuze       2026-11-22  1781  				doutc(cl, "d_alloc %p '%.*s' = %p\n", parent,
11add64882a23ce Alex Markuze       2026-11-22  1782  				      dname.len, dname.name, dn);
d37b1d9943d5138 Markus Elfring     2017-08-20  1783  				if (!dn) {
19913b4eac4a230 Yan, Zheng         2014-03-06  1784  					dput(parent);
bec324f33d1ed34 Alex Markuze       2025-08-12  1785  					ceph_fname_free_buffer(parent_dir, &oname);
19913b4eac4a230 Yan, Zheng         2014-03-06  1786  					err = -ENOMEM;
19913b4eac4a230 Yan, Zheng         2014-03-06  1787  					goto done;
19913b4eac4a230 Yan, Zheng         2014-03-06  1788  				}
855290962c55812 Jeff Layton        2020-08-10  1789  				if (is_nokey) {
855290962c55812 Jeff Layton        2020-08-10  1790  					spin_lock(&dn->d_lock);
855290962c55812 Jeff Layton        2020-08-10  1791  					dn->d_flags |= DCACHE_NOKEY_NAME;
855290962c55812 Jeff Layton        2020-08-10  1792  					spin_unlock(&dn->d_lock);
855290962c55812 Jeff Layton        2020-08-10  1793  				}
ad5cb123fd0e4d9 Al Viro            2016-10-28  1794  				err = 0;
2b0143b5c986be1 David Howells      2015-03-17  1795  			} else if (d_really_is_positive(dn) &&
f5d55f03973f79a Jeff Layton        2017-01-27  1796  				   (ceph_ino(d_inode(dn)) != tvino.ino ||
f5d55f03973f79a Jeff Layton        2017-01-27  1797  				    ceph_snap(d_inode(dn)) != tvino.snap)) {
11add64882a23ce Alex Markuze       2026-11-22  1798  				doutc(cl, " dn %p points to wrong inode %p\n",
2b0143b5c986be1 David Howells      2015-03-17  1799  				      dn, d_inode(dn));
bec324f33d1ed34 Alex Markuze       2025-08-12  1800  				ceph_dir_clear_ordered(parent_dir);
19913b4eac4a230 Yan, Zheng         2014-03-06  1801  				d_delete(dn);
19913b4eac4a230 Yan, Zheng         2014-03-06  1802  				dput(dn);
19913b4eac4a230 Yan, Zheng         2014-03-06  1803  				goto retry_lookup;
19913b4eac4a230 Yan, Zheng         2014-03-06  1804  			}
bec324f33d1ed34 Alex Markuze       2025-08-12  1805  			ceph_fname_free_buffer(parent_dir, &oname);
19913b4eac4a230 Yan, Zheng         2014-03-06  1806  
19913b4eac4a230 Yan, Zheng         2014-03-06  1807  			req->r_dentry = dn;
19913b4eac4a230 Yan, Zheng         2014-03-06  1808  			dput(parent);
19913b4eac4a230 Yan, Zheng         2014-03-06  1809  		}
5b1daecd59f95eb Sage Weil          2010-01-25  1810  	}
5b1daecd59f95eb Sage Weil          2010-01-25  1811  
86b58d13134ef14 Yan, Zheng         2013-12-05  1812  	if (rinfo->head->is_target) {
bca9fc14c70fcbb Jeff Layton        2020-11-12  1813  		/* Should be filled in by handle_reply */
bca9fc14c70fcbb Jeff Layton        2020-11-12  1814  		BUG_ON(!req->r_target_inode);
86b58d13134ef14 Yan, Zheng         2013-12-05  1815  
bca9fc14c70fcbb Jeff Layton        2020-11-12  1816  		in = req->r_target_inode;
4a1c5434792df72 Alex Markuze       2026-02-10  1817  		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
19040032347870e Tal Zussman        2026-09-02  1818  		err = ceph_fill_inode(in, req->r_locked_folio, &rinfo->targeti,
966c716018de1c0 Jeff Layton        2019-12-05  1819  				NULL, session,
bc2de10dc4da503 Jeff Layton        2017-02-01  1820  				(!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags) &&
3bb48b4142bbf72 Jeff Layton        2019-12-02  1821  				 !test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) &&
bc2de10dc4da503 Jeff Layton        2017-02-01  1822  				 rinfo->head->result == 0) ?  req->r_fmode : -1,
86b58d13134ef14 Yan, Zheng         2013-12-05  1823  				&req->r_caps_reservation);
86b58d13134ef14 Yan, Zheng         2013-12-05  1824  		if (err < 0) {
38d46409c4639a1 Xiubo Li           2023-06-12  1825  			pr_err_client(cl, "badness %p %llx.%llx\n", in,
38d46409c4639a1 Xiubo Li           2023-06-12  1826  				      ceph_vinop(in));
bca9fc14c70fcbb Jeff Layton        2020-11-12  1827  			req->r_target_inode = NULL;
fa49168ea091b5e Mateusz Guzik      2025-10-09  1828  			if (inode_state_read_once(in) & I_NEW)
893e456b2c0bae6 Jeff Layton        2019-12-11  1829  				discard_new_inode(in);
68cbb8056a4c24c Jeff Layton        2020-11-12  1830  			else
68cbb8056a4c24c Jeff Layton        2020-11-12  1831  				iput(in);
86b58d13134ef14 Yan, Zheng         2013-12-05  1832  			goto done;
86b58d13134ef14 Yan, Zheng         2013-12-05  1833  		}
fa49168ea091b5e Mateusz Guzik      2025-10-09  1834  		if (inode_state_read_once(in) & I_NEW)
893e456b2c0bae6 Jeff Layton        2019-12-11  1835  			unlock_new_inode(in);
86b58d13134ef14 Yan, Zheng         2013-12-05  1836  	}
86b58d13134ef14 Yan, Zheng         2013-12-05  1837  
9358c6d4c0264b1 Sage Weil          2010-03-30  1838  	/*
9358c6d4c0264b1 Sage Weil          2010-03-30  1839  	 * ignore null lease/binding on snapdir ENOENT, or else we
9358c6d4c0264b1 Sage Weil          2010-03-30  1840  	 * will have trouble splicing in the virtual snapdir later
9358c6d4c0264b1 Sage Weil          2010-03-30  1841  	 */
3dd69aabcef3d83 Jeff Layton        2017-01-31  1842  	if (rinfo->head->is_dentry &&
bc2de10dc4da503 Jeff Layton        2017-02-01  1843              !test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags) &&
3dd69aabcef3d83 Jeff Layton        2017-01-31  1844  	    test_bit(CEPH_MDS_R_PARENT_LOCKED, &req->r_req_flags) &&
9358c6d4c0264b1 Sage Weil          2010-03-30  1845  	    (rinfo->head->is_target || strncmp(req->r_dentry->d_name.name,
3d14c5d2b6e15c2 Yehuda Sadeh       2010-04-06  1846  					       fsc->mount_options->snapdir_name,
9358c6d4c0264b1 Sage Weil          2010-03-30  1847  					       req->r_dentry->d_name.len))) {
355da1eb7a1f91c Sage Weil          2009-10-06  1848  		/*
355da1eb7a1f91c Sage Weil          2009-10-06  1849  		 * lookup link rename   : null -> possibly existing inode
355da1eb7a1f91c Sage Weil          2009-10-06  1850  		 * mknod symlink mkdir  : null -> new inode
355da1eb7a1f91c Sage Weil          2009-10-06  1851  		 * unlink               : linked -> null
355da1eb7a1f91c Sage Weil          2009-10-06  1852  		 */
3dd69aabcef3d83 Jeff Layton        2017-01-31  1853  		struct inode *dir = req->r_parent;
355da1eb7a1f91c Sage Weil          2009-10-06  1854  		struct dentry *dn = req->r_dentry;
355da1eb7a1f91c Sage Weil          2009-10-06  1855  		bool have_dir_cap, have_lease;
355da1eb7a1f91c Sage Weil          2009-10-06  1856  
355da1eb7a1f91c Sage Weil          2009-10-06  1857  		BUG_ON(!dn);
355da1eb7a1f91c Sage Weil          2009-10-06  1858  		BUG_ON(!dir);
2b0143b5c986be1 David Howells      2015-03-17  1859  		BUG_ON(d_inode(dn->d_parent) != dir);
f5d55f03973f79a Jeff Layton        2017-01-27  1860  
f5d55f03973f79a Jeff Layton        2017-01-27 @1861  		dvino.ino = le64_to_cpu(rinfo->diri.in->ino);
f5d55f03973f79a Jeff Layton        2017-01-27  1862  		dvino.snap = le64_to_cpu(rinfo->diri.in->snapid);
f5d55f03973f79a Jeff Layton        2017-01-27  1863  
f812377be58cebc Zong Cao           2026-12-08  1864  		if (unlikely(ceph_ino(dir) != dvino.ino ||
f812377be58cebc Zong Cao           2026-12-08  1865  			     ceph_snap(dir) != dvino.snap)) {
f812377be58cebc Zong Cao           2026-12-08  1866  			err = -EIO;
f812377be58cebc Zong Cao           2026-12-08  1867  			goto done;
f812377be58cebc Zong Cao           2026-12-08  1868  		}
355da1eb7a1f91c Sage Weil          2009-10-06  1869  
355da1eb7a1f91c Sage Weil          2009-10-06  1870  		/* do we have a lease on the whole dir? */
355da1eb7a1f91c Sage Weil          2009-10-06  1871  		have_dir_cap =
355da1eb7a1f91c Sage Weil          2009-10-06  1872  			(le32_to_cpu(rinfo->diri.in->cap.caps) &
355da1eb7a1f91c Sage Weil          2009-10-06  1873  			 CEPH_CAP_FILE_SHARED);
355da1eb7a1f91c Sage Weil          2009-10-06  1874  
355da1eb7a1f91c Sage Weil          2009-10-06  1875  		/* do we have a dn lease? */
355da1eb7a1f91c Sage Weil          2009-10-06  1876  		have_lease = have_dir_cap ||
2f90b852e3ae738 Sage Weil          2011-07-26  1877  			le32_to_cpu(rinfo->dlease->duration_ms);
355da1eb7a1f91c Sage Weil          2009-10-06  1878  		if (!have_lease)
11add64882a23ce Alex Markuze       2026-11-22  1879  			doutc(cl, "no dentry lease or dir cap\n");
355da1eb7a1f91c Sage Weil          2009-10-06  1880  
355da1eb7a1f91c Sage Weil          2009-10-06  1881  		/* rename? */
355da1eb7a1f91c Sage Weil          2009-10-06  1882  		if (req->r_old_dentry && req->r_op == CEPH_MDS_OP_RENAME) {
0a8a70f96fe1bd3 Yan, Zheng         2014-04-14  1883  			struct inode *olddir = req->r_old_dentry_dir;
0a8a70f96fe1bd3 Yan, Zheng         2014-04-14  1884  			BUG_ON(!olddir);
0a8a70f96fe1bd3 Yan, Zheng         2014-04-14  1885  
11add64882a23ce Alex Markuze       2026-11-22  1886  			doutc(cl, " src %p '%pd' dst %p '%pd'\n",
11add64882a23ce Alex Markuze       2026-11-22  1887  			      req->r_old_dentry, req->r_old_dentry, dn, dn);
11add64882a23ce Alex Markuze       2026-11-22  1888  			doutc(cl, "doing d_move %p -> %p\n", req->r_old_dentry, dn);
c10f5e12bafde7f Sage Weil          2010-04-16  1889  
fdd4e15838e59c3 Yan, Zheng         2015-06-16  1890  			/* d_move screws up sibling dentries' offsets */
fdd4e15838e59c3 Yan, Zheng         2015-06-16  1891  			ceph_dir_clear_ordered(dir);
fdd4e15838e59c3 Yan, Zheng         2015-06-16  1892  			ceph_dir_clear_ordered(olddir);
fdd4e15838e59c3 Yan, Zheng         2015-06-16  1893  
355da1eb7a1f91c Sage Weil          2009-10-06  1894  			d_move(req->r_old_dentry, dn);
11add64882a23ce Alex Markuze       2026-11-22  1895  			doutc(cl, " src %p '%pd' dst %p '%pd'\n",
11add64882a23ce Alex Markuze       2026-11-22  1896  			      req->r_old_dentry, req->r_old_dentry, dn, dn);
81a6cf2d30eac5d Sage Weil          2010-05-14  1897  
c4a29f26d50bea6 Sage Weil          2009-12-21  1898  			/* ensure target dentry is invalidated, despite
c4a29f26d50bea6 Sage Weil          2009-12-21  1899  			   rehashing bug in vfs_rename_dir */
81a6cf2d30eac5d Sage Weil          2010-05-14  1900  			ceph_invalidate_dentry_lease(dn);
81a6cf2d30eac5d Sage Weil          2010-05-14  1901  
11add64882a23ce Alex Markuze       2026-11-22  1902  			doutc(cl, "dn %p gets new offset %lld\n",
38d46409c4639a1 Xiubo Li           2023-06-12  1903  			      req->r_old_dentry,
1cd3935bedccf59 Sage Weil          2010-05-03  1904  			      ceph_dentry(req->r_old_dentry)->offset);
81a6cf2d30eac5d Sage Weil          2010-05-14  1905  
2bf996ac4832664 Yan, Zheng         2018-10-25  1906  			/* swap r_dentry and r_old_dentry in case that
2bf996ac4832664 Yan, Zheng         2018-10-25  1907  			 * splice_dentry() gets called later. This is safe
2bf996ac4832664 Yan, Zheng         2018-10-25  1908  			 * because no other place will use them */
2bf996ac4832664 Yan, Zheng         2018-10-25  1909  			req->r_dentry = req->r_old_dentry;
2bf996ac4832664 Yan, Zheng         2018-10-25  1910  			req->r_old_dentry = dn;
2bf996ac4832664 Yan, Zheng         2018-10-25  1911  			dn = req->r_dentry;
355da1eb7a1f91c Sage Weil          2009-10-06  1912  		}
355da1eb7a1f91c Sage Weil          2009-10-06  1913  
355da1eb7a1f91c Sage Weil          2009-10-06  1914  		/* null dentry? */
355da1eb7a1f91c Sage Weil          2009-10-06  1915  		if (!rinfo->head->is_target) {
11add64882a23ce Alex Markuze       2026-11-22  1916  			doutc(cl, "null dentry\n");
2b0143b5c986be1 David Howells      2015-03-17  1917  			if (d_really_is_positive(dn)) {
11add64882a23ce Alex Markuze       2026-11-22  1918  				doutc(cl, "d_delete %p\n", dn);
5495c2d04f85da0 Yan, Zheng         2017-11-27  1919  				ceph_dir_clear_ordered(dir);
355da1eb7a1f91c Sage Weil          2009-10-06  1920  				d_delete(dn);
80d025ffede8896 Jeff Layton        2017-01-26  1921  			} else if (have_lease) {
af59562a5b3d34f Xiubo Li           2026-07-23  1922  				if (d_unhashed(dn) &&
af59562a5b3d34f Xiubo Li           2026-07-23  1923  				    ceph_snap(dir) == CEPH_NOSNAP)
f8b31710e46c852 Al Viro            2016-03-07  1924  					d_add(dn, NULL);
7ffe4fcea789552 Xiubo Li           2022-03-30  1925  			}
7ffe4fcea789552 Xiubo Li           2022-03-30  1926  
7ffe4fcea789552 Xiubo Li           2022-03-30  1927  			if (!d_unhashed(dn) && have_lease)
543212b3a4a4abe Yan, Zheng         2019-05-22  1928  				update_dentry_lease(dir, dn,
543212b3a4a4abe Yan, Zheng         2019-05-22  1929  						    rinfo->dlease, session,
543212b3a4a4abe Yan, Zheng         2019-05-22  1930  						    req->r_request_started);
355da1eb7a1f91c Sage Weil          2009-10-06  1931  			goto done;
355da1eb7a1f91c Sage Weil          2009-10-06  1932  		}
355da1eb7a1f91c Sage Weil          2009-10-06  1933  
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1934  		if (unlikely(!in)) {
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1935  			err = -EINVAL;
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1936  			goto done;
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1937  		}
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1938  
355da1eb7a1f91c Sage Weil          2009-10-06  1939  		/* attach proper inode */
2b0143b5c986be1 David Howells      2015-03-17  1940  		if (d_really_is_negative(dn)) {
70db4f3629b3476 Yan, Zheng         2014-10-21  1941  			ceph_dir_clear_ordered(dir);
86b58d13134ef14 Yan, Zheng         2013-12-05  1942  			ihold(in);
2bf996ac4832664 Yan, Zheng         2018-10-25  1943  			err = splice_dentry(&req->r_dentry, in);
2bf996ac4832664 Yan, Zheng         2018-10-25  1944  			if (err < 0)
355da1eb7a1f91c Sage Weil          2009-10-06  1945  				goto done;
2bf996ac4832664 Yan, Zheng         2018-10-25  1946  			dn = req->r_dentry;  /* may have spliced */
2b0143b5c986be1 David Howells      2015-03-17  1947  		} else if (d_really_is_positive(dn) && d_inode(dn) != in) {
11add64882a23ce Alex Markuze       2026-11-22  1948  			doutc(cl, " %p links to %p %llx.%llx, not %llx.%llx\n",
2b0143b5c986be1 David Howells      2015-03-17  1949  			      dn, d_inode(dn), ceph_vinop(d_inode(dn)),
86b58d13134ef14 Yan, Zheng         2013-12-05  1950  			      ceph_vinop(in));
200fd27c8fa2ba8 Yan, Zheng         2016-03-17  1951  			d_invalidate(dn);
355da1eb7a1f91c Sage Weil          2009-10-06  1952  			have_lease = false;
355da1eb7a1f91c Sage Weil          2009-10-06  1953  		}
355da1eb7a1f91c Sage Weil          2009-10-06  1954  
f5d55f03973f79a Jeff Layton        2017-01-27  1955  		if (have_lease) {
543212b3a4a4abe Yan, Zheng         2019-05-22  1956  			update_dentry_lease(dir, dn,
543212b3a4a4abe Yan, Zheng         2019-05-22  1957  					    rinfo->dlease, session,
543212b3a4a4abe Yan, Zheng         2019-05-22  1958  					    req->r_request_started);
f5d55f03973f79a Jeff Layton        2017-01-27  1959  		}
11add64882a23ce Alex Markuze       2026-11-22  1960  		doutc(cl, " final dn %p\n", dn);
bc2de10dc4da503 Jeff Layton        2017-02-01  1961  	} else if ((req->r_op == CEPH_MDS_OP_LOOKUPSNAP ||
bc2de10dc4da503 Jeff Layton        2017-02-01  1962  		    req->r_op == CEPH_MDS_OP_MKSNAP) &&
1f08529c84cfeca Al Viro            2019-10-29  1963  	           test_bit(CEPH_MDS_R_PARENT_LOCKED, &req->r_req_flags) &&
bc2de10dc4da503 Jeff Layton        2017-02-01  1964  		   !test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
3dd69aabcef3d83 Jeff Layton        2017-01-31  1965  		struct inode *dir = req->r_parent;
355da1eb7a1f91c Sage Weil          2009-10-06  1966  
355da1eb7a1f91c Sage Weil          2009-10-06  1967  		/* fill out a snapdir LOOKUPSNAP dentry */
0a8a70f96fe1bd3 Yan, Zheng         2014-04-14  1968  		BUG_ON(!dir);
0a8a70f96fe1bd3 Yan, Zheng         2014-04-14  1969  		BUG_ON(ceph_snap(dir) != CEPH_SNAPDIR);
2bf996ac4832664 Yan, Zheng         2018-10-25  1970  		BUG_ON(!req->r_dentry);
11add64882a23ce Alex Markuze       2026-11-22  1971  		doutc(cl, " linking snapped dir %p to dn %p\n", in,
38d46409c4639a1 Xiubo Li           2023-06-12  1972  		      req->r_dentry);
70db4f3629b3476 Yan, Zheng         2014-10-21  1973  		ceph_dir_clear_ordered(dir);
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1974  
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1975  		if (unlikely(!in)) {
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1976  			err = -EINVAL;
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1977  			goto done;
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1978  		}
98a2850de49c10a Viacheslav Dubeyko 2025-08-28  1979  
86b58d13134ef14 Yan, Zheng         2013-12-05  1980  		ihold(in);
2bf996ac4832664 Yan, Zheng         2018-10-25  1981  		err = splice_dentry(&req->r_dentry, in);
2bf996ac4832664 Yan, Zheng         2018-10-25  1982  		if (err < 0)
355da1eb7a1f91c Sage Weil          2009-10-06  1983  			goto done;
543212b3a4a4abe Yan, Zheng         2019-05-22  1984  	} else if (rinfo->head->is_dentry && req->r_dentry) {
0039aebfe87129f Yan Zhen           2024-09-05  1985  		/* parent inode is not locked, be careful */
cdde7c43513de7d Jeff Layton        2017-01-27  1986  		struct ceph_vino *ptvino = NULL;
cdde7c43513de7d Jeff Layton        2017-01-27  1987  		dvino.ino = le64_to_cpu(rinfo->diri.in->ino);
cdde7c43513de7d Jeff Layton        2017-01-27  1988  		dvino.snap = le64_to_cpu(rinfo->diri.in->snapid);
cdde7c43513de7d Jeff Layton        2017-01-27  1989  		if (rinfo->head->is_target) {
cdde7c43513de7d Jeff Layton        2017-01-27  1990  			tvino.ino = le64_to_cpu(rinfo->targeti.in->ino);
cdde7c43513de7d Jeff Layton        2017-01-27  1991  			tvino.snap = le64_to_cpu(rinfo->targeti.in->snapid);
cdde7c43513de7d Jeff Layton        2017-01-27  1992  			ptvino = &tvino;
cdde7c43513de7d Jeff Layton        2017-01-27  1993  		}
543212b3a4a4abe Yan, Zheng         2019-05-22  1994  		update_dentry_lease_careful(req->r_dentry, rinfo->dlease,
543212b3a4a4abe Yan, Zheng         2019-05-22  1995  					    session, req->r_request_started,
543212b3a4a4abe Yan, Zheng         2019-05-22  1996  					    rinfo->dname, rinfo->dname_len,
543212b3a4a4abe Yan, Zheng         2019-05-22  1997  					    &dvino, ptvino);
355da1eb7a1f91c Sage Weil          2009-10-06  1998  	}
355da1eb7a1f91c Sage Weil          2009-10-06  1999  done:
f812377be58cebc Zong Cao           2026-12-08  2000  	if (unlikely(err < 0 && req->r_target_inode &&
f812377be58cebc Zong Cao           2026-12-08  2001  		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
f812377be58cebc Zong Cao           2026-12-08  2002  		iget_failed(req->r_target_inode);
f812377be58cebc Zong Cao           2026-12-08  2003  		req->r_target_inode = NULL;
f812377be58cebc Zong Cao           2026-12-08  2004  	}
bec324f33d1ed34 Alex Markuze       2025-08-12  2005  	/* Drop extra ref from ceph_get_reply_dir() if it returned a new inode */
f812377be58cebc Zong Cao           2026-12-08  2006  	if (!IS_ERR_OR_NULL(parent_dir) &&
f812377be58cebc Zong Cao           2026-12-08  2007  	    unlikely(parent_dir != req->r_parent)) {
f812377be58cebc Zong Cao           2026-12-08  2008  		if (inode_state_read_once(parent_dir) & I_NEW)
f812377be58cebc Zong Cao           2026-12-08  2009  			iget_failed(parent_dir);
f812377be58cebc Zong Cao           2026-12-08  2010  		else
bec324f33d1ed34 Alex Markuze       2025-08-12  2011  			iput(parent_dir);
f812377be58cebc Zong Cao           2026-12-08  2012  	}
11add64882a23ce Alex Markuze       2026-11-22  2013  	doutc(cl, "done err=%d\n", err);
355da1eb7a1f91c Sage Weil          2009-10-06  2014  	return err;
355da1eb7a1f91c Sage Weil          2009-10-06  2015  }
355da1eb7a1f91c Sage Weil          2009-10-06  2016  

:::::: The code at line 1772 was first introduced by commit
:::::: f5d55f03973f79a008bf8635452849f8ef589c23 ceph: vet the target and parent inodes before updating dentry lease

:::::: TO: Jeff Layton <jlayton@redhat.com>
:::::: CC: Ilya Dryomov <idryomov@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
