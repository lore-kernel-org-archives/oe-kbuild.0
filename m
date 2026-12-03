Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338351;
	b=BYNpGdTXzAdilaAur8H/vwx09r1fWZfAD/KIvPEycpNKpFkmvkx6yoa47ThTxZJbiip0
	 0GppuziovRLFA5ZRd4rJIxYsdYKEOwVuIKp2HmsGt8eEJxPOWFNEKKEESOpEF/2+mr48r
	 XWoL17nFKMbeYIaU95Xnt52d9yuUXLF/KO/VBKOH0ZRH46uhAEbxLgpyVkP8YFuBmoVI+
	 DNokfTvii168mwKVCH+ZEaOKqn9Ds7/fWa03/3zSpALTLBmudNEu1ByfHhUKOIdJxrhOp
	 FiYyFA68e7jjMuOuPJHafAhT+W6iDyuvgUjXYJi9Z3EtebQU5ibtjxFhd1PkK0y6hcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338351;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1+VZIpqCZE12pAVsEdiLuW9tFnm/YE0RAOxa5aPYuyU=;
	b=Zi88Ju4nRo7CFAGwWm+YzzABNHrns0CKf/Ch5J6B+EncX6PgKl3yIcDnrrT6iiO6ppgW
	 0EBe1oLSd3k2tPkwyoWEwUFxBGUg3CjoLhj/sKos0ao9JZ+oQNOa+r1m9VhHMc7r1PHGt
	 Gu8nNy7DM6cOmmKAIz7HVbB7Q7wN01WjT/JeXVRzT+tyvycGy/nIaJsZ+/ere/ei3tb/d
	 1sLDwTtJ9Y81XWg5dTlRYVxPTFs32ys9VNhd9mRDwfzWYvLDf9ksaTrGsnXqiZLAst5Wg
	 7dtqKpXfavyv3Y3Odf2NN/59h5DNuLZkawkM0qB0jd2bZmwnjrGo6awwBd85/w6BfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/eba26/";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD979606A337
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD979606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/eba26/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796338351; x=1827874351;
  h=date:from:to:cc:subject:message-id;
  bh=1+VZIpqCZE12pAVsEdiLuW9tFnm/YE0RAOxa5aPYuyU=;
  b=M/eba26/7fQwz5Op81otgDtUNP98ExS9h3BTjI/bkvrE/fBhYAAnoY3C
   xmguTAJkuGjip8YMmBs8ApGtnDntRW3j1CfzL/dfuQN0SQdFxin09s4BP
   sdjhZnNwJ5DvpxBI6kOZ3sdg0eARAowCQeFW1DTix4oSJTbMc3+VmcTiE
   aHa19D33m38uNcgm4t4iYYIV8zZW7vuHz7zpsdjD4kihXy2qys+nUCwFr
   OO3NX6JvZDOMwbQgogQaVSIc2r6LdaGEf2lggNhLtu60xP2fQzlU7zPBY
   37ccBRo5zB+FYJ1GwBTqTIRKwHtxQTll5zoEVV/m9ERXD7q+hcRomCYxQ
   Q==;
X-CSE-ConnectionGUID: qmuXq6XbSh+qNPm2usLxMA==
X-CSE-MsgGUID: Hn2L25AXRCi1W6wsKIHLWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332385"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332385"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:52:29 -0800
X-CSE-ConnectionGUID: 4x3VdjZzT7uCv4NQxkKrXw==
X-CSE-MsgGUID: 0DtHc5ZDSKuUuJf2W4pRZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15577787"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 14:52:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFf8-0000000040N-0cUq;
	Thu, 03 Dec 2026 22:52:26 +0000
Date: Thu, 03 Dec 2026 23:52:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/smb/client/dir.c:1107:52: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203234845.2ZautP1d-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Paulo Alcantara <pc@manguebit.org>
CC: Steve French <stfrench@microsoft.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 3e7d63037a2b1715f70b7454630f3b2b8a922ec8 smb: client: add support for O_TMPFILE
date:   8 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 8 months ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203234845.2ZautP1d-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203234845.2ZautP1d-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3e7d63037a2b ("smb: client: add support for O_TMPFILE")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203234845.2ZautP1d-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/smb/client/dir.c:1107:52: sparse: sparse: Initializer entry defined twice
   fs/smb/client/dir.c:1107:52: sparse:   also defined here
   fs/smb/client/dir.c:1168:42: sparse: sparse: Initializer entry defined twice
   fs/smb/client/dir.c:1168:42: sparse:   also defined here

vim +1107 fs/smb/client/dir.c

3e7d63037a2b17 Paulo Alcantara 2026-04-07  1040  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1041  /*
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1042   * Create a hidden temporary CIFS file with delete-on-close bit set.
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1043   *
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1044   * The initial dentry state is unhashed-negative.  On success, dentry will
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1045   * become unhashed-positive by calling d_drop() & d_instantiate(), respectively.
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1046   */
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1047  int cifs_tmpfile(struct mnt_idmap *idmap, struct inode *dir,
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1048  		 struct file *file, umode_t mode)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1049  {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1050  	struct dentry *dentry = file->f_path.dentry;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1051  	struct cifs_sb_info *cifs_sb = CIFS_SB(dir);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1052  	size_t size = CIFS_TMPNAME_LEN + 1;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1053  	int retries = 0, max_retries = 16;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1054  	struct TCP_Server_Info *server;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1055  	struct cifs_pending_open open;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1056  	struct cifsFileInfo *cfile;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1057  	struct cifs_fid fid = {};
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1058  	struct tcon_link *tlink;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1059  	struct cifs_tcon *tcon;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1060  	unsigned int sbflags;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1061  	struct inode *inode;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1062  	char *path, *name;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1063  	unsigned int xid;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1064  	__u32 oplock;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1065  	int rc;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1066  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1067  	if (unlikely(cifs_forced_shutdown(cifs_sb)))
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1068  		return smb_EIO(smb_eio_trace_forced_shutdown);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1069  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1070  	tlink = cifs_sb_tlink(cifs_sb);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1071  	if (IS_ERR(tlink))
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1072  		return PTR_ERR(tlink);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1073  	tcon = tlink_tcon(tlink);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1074  	server = tcon->ses->server;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1075  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1076  	xid = get_xid();
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1077  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1078  	if (server->vals->protocol_id < SMB20_PROT_ID) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1079  		cifs_dbg(VFS | ONCE, "O_TMPFILE is supported only in SMB2+\n");
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1080  		rc = -EOPNOTSUPP;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1081  		goto out;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1082  	}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1083  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1084  	if (server->ops->new_lease_key)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1085  		server->ops->new_lease_key(&fid);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1086  	cifs_add_pending_open(&fid, tlink, &open);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1087  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1088  	path = alloc_parent_path(dentry, size - 1);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1089  	if (IS_ERR(path)) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1090  		cifs_del_pending_open(&open);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1091  		rc = PTR_ERR(path);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1092  		goto out;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1093  	}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1094  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1095  	name = path + strlen(path);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1096  	do {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1097  		scnprintf(name, size,
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1098  			  CIFS_TMPNAME_PREFIX "%0*x",
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1099  			  CIFS_TMPNAME_COUNTER_LEN,
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1100  			  atomic_inc_return(&cifs_tmpcounter));
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1101  		rc = __cifs_do_create(dir, dentry, path, xid, tlink,
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1102  				      file->f_flags, mode, &oplock,
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1103  				      &fid, NULL, &inode);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1104  		if (!rc) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1105  			set_nlink(inode, 0);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1106  			mark_inode_dirty(inode);
3e7d63037a2b17 Paulo Alcantara 2026-04-07 @1107  			d_mark_tmpfile_name(file, &QSTR_LEN(name, size - 1));
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1108  			d_instantiate(dentry, inode);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1109  			break;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1110  		}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1111  	} while (unlikely(rc == -EEXIST) && ++retries < max_retries);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1112  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1113  	kfree(path);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1114  	if (rc) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1115  		cifs_del_pending_open(&open);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1116  		goto out;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1117  	}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1118  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1119  	rc = finish_open(file, dentry, generic_file_open);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1120  	if (rc)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1121  		goto err_open;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1122  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1123  	sbflags = cifs_sb_flags(cifs_sb);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1124  	if ((file->f_flags & O_DIRECT) && (sbflags & CIFS_MOUNT_STRICT_IO)) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1125  		if (sbflags & CIFS_MOUNT_NO_BRL)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1126  			file->f_op = &cifs_file_direct_nobrl_ops;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1127  		else
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1128  			file->f_op = &cifs_file_direct_ops;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1129  	}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1130  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1131  	cfile = cifs_new_fileinfo(&fid, file, tlink, oplock, NULL);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1132  	if (!cfile) {
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1133  		rc = -ENOMEM;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1134  		goto err_open;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1135  	}
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1136  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1137  	rc = set_hidden_attr(xid, server, file);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1138  	if (rc)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1139  		goto out;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1140  
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1141  	fscache_use_cookie(cifs_inode_cookie(file_inode(file)),
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1142  			   file->f_mode & FMODE_WRITE);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1143  out:
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1144  	cifs_put_tlink(tlink);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1145  	free_xid(xid);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1146  	return rc;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1147  err_open:
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1148  	cifs_del_pending_open(&open);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1149  	if (server->ops->close)
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1150  		server->ops->close(xid, tcon, &fid);
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1151  	goto out;
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1152  }
3e7d63037a2b17 Paulo Alcantara 2026-04-07  1153  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
