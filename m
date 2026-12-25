Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218654;
	b=SBq0p271QFmUFfLOd/z9bYQR8ZRMP3a1YhqOgy2ioluKje0oSL76Wvuogq+RoKQucFXa
	 lmX2fzzAf5bPhtIqUjL6nyDfjhcS87BsfjY+GKBh5wVgkWPfQTZDgWZZ4Ny0BQpYVYBxG
	 5Xy5DPXRSNZyenIr/PN0CsFwGrZschMZmqPM3K5qsHnWOzgGsKl0XfEKmoIXfBp3BJVSu
	 NGrGc4PiUAACCrXIGDwuM6LYjKPhRD3HPEJ/2Pdlr3ZClkzHwEE/HsLcK0BSjsKmSx8wP
	 TfdDLkWDVOslNEttBB6Hh9/YWYufqYeTW+3MGkH11iOWSvSOSWj8Io8ihakcmKq7Vxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PaelfpoJm3gX6/dzpkCIoL3kWseIwTheW4u6PuFWxcs=;
	b=llFe2ZYhL2qTyyvUl33QgM+eW6v98pjm1bndjWgFNRJCXiESMIuIdgTih+FO3ZB4tPjL
	 2az1frrKDAThE0F8c0x566lHQhj3hWZWOs9+zLhJI2H32VHc1SAEnsJ4yfCeRDbYM+Y7J
	 NaOwMqNmt6qCIpMnvlw78q+hMR++xL/8grZqvnZz+bB7G8w58V1GG2R9NE4M/0Kyic8+X
	 WN313M8Kx+cn0eGeFKXYlO0SjJV61TRXx6FaPTVutsRYEKdZ3Mv3U9+HpUg6BdAfaq/XO
	 YrFhyAOi3yXHUZgJipWmFSoCTzb/AXZ27v4m8m1sJAS6pdBNQresUnOBc00Ja1LBrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuZP4h3b;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DC0606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuZP4h3b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798218654; x=1829754654;
  h=date:from:to:cc:subject:message-id;
  bh=PaelfpoJm3gX6/dzpkCIoL3kWseIwTheW4u6PuFWxcs=;
  b=FuZP4h3bh3PRG8U/N3q01VDGqwUKJiiX7g4fdsTL1wXeHqszgV3xLfgz
   XR0Ee8jRuXP14OOyiqRaKbsIrnbQguYtoW7farhypDYC1f6Bs4sFQyMVF
   cYkxa9Ve16RA7tlkbV4iDSXbZ8ZGzv+umk3l/c/KDt1RbSKPimPT7OdXW
   5rxaVAfCPe/XJw9zQ+H0tjwXVUOpC1oOuL5g6fLvkjnXdS+376GpWCgn9
   Sfo4dMO76dDnuFpefFA6ILj6EgVUPijPJ+6othhxmvYfkfX+5ihmBuSTG
   rOE4SK6NTDVAZtqoWRoahfeQL2Ko2K84wwUkO3ET3xXhyMl/EqKqVYAcn
   w==;
X-CSE-ConnectionGUID: /PhykeHRT5Weq8Txnj5y4w==
X-CSE-MsgGUID: +WUt8sCPTW2Ghzv9QFO4qw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7198292"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7198292"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:10:53 -0800
X-CSE-ConnectionGUID: klKCQO6/S8GFSM9nBYFBKg==
X-CSE-MsgGUID: 84QKm5aASdC4NxkEtZy33Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19699367"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 25 Dec 2026 09:10:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8oc-000000002VZ-0NYn;
	Fri, 25 Dec 2026 17:10:50 +0000
Date: Fri, 25 Dec 2026 18:10:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/smb/server/mgmt/user_session.c:149:6-37: opportunity for
 str_yes_no(chan -> conn -> posix_ext_supported)
Message-ID: <20261225180851.L3mxpMfw-lkp@intel.com>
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
TO: Namjae Jeon <linkinjeon@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 7f9832651e6da5493f241438034376f5aff5e972 ksmbd: report session and open file details in procfs
date:   4 months ago
:::::: branch date: 24 hours ago
:::::: commit date: 4 months ago
config: i386-randconfig-2102-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225180851.L3mxpMfw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7f9832651e6d ("ksmbd: report session and open file details in procfs")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261225180851.L3mxpMfw-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/server/mgmt/user_session.c:149:6-37: opportunity for str_yes_no(chan -> conn -> posix_ext_supported)

vim +149 fs/smb/server/mgmt/user_session.c

7f9832651e6da54 Namjae Jeon       2026-06-28  102  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  103  static int show_proc_session(struct seq_file *m, void *v)
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  104  {
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  105  	struct ksmbd_session *sess;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  106  	struct ksmbd_tree_connect *tree_conn;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  107  	struct ksmbd_share_config *share_conf;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  108  	struct channel *chan;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  109  	unsigned long id;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  110  	int i = 0;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  111  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  112  	sess = (struct ksmbd_session *)m->private;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  113  	ksmbd_user_session_get(sess);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  114  
7f9832651e6da54 Namjae Jeon       2026-06-28  115  	seq_printf(m, "user:\t%s\n", session_user_name(sess));
7f9832651e6da54 Namjae Jeon       2026-06-28  116  	seq_printf(m, "account_type:\t%s\n",
7f9832651e6da54 Namjae Jeon       2026-06-28  117  		   session_account_type(sess));
7f9832651e6da54 Namjae Jeon       2026-06-28  118  	seq_printf(m, "id:\t%llu\n", sess->id);
7f9832651e6da54 Namjae Jeon       2026-06-28  119  	seq_printf(m, "state:\t%s\n", session_state_string(sess));
7f9832651e6da54 Namjae Jeon       2026-06-28  120  	seq_printf(m, "dialect:\t0x%04x\n", sess->dialect);
7f9832651e6da54 Namjae Jeon       2026-06-28  121  	seq_printf(m, "last_active_seconds:\t%lu\n",
7f9832651e6da54 Namjae Jeon       2026-06-28  122  		   jiffies_to_msecs(jiffies - sess->last_active) / MSEC_PER_SEC);
7f9832651e6da54 Namjae Jeon       2026-06-28  123  	seq_printf(m, "open_files:\t%u\n",
7f9832651e6da54 Namjae Jeon       2026-06-28  124  		   session_open_file_count(sess));
1f7dd03a88a8405 Namjae Jeon       2026-06-28  125  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  126  	i = 0;
0080608706b37c1 Namjae Jeon       2026-02-09  127  	down_read(&sess->chann_lock);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  128  	xa_for_each(&sess->ksmbd_chann_list, id, chan) {
1f7dd03a88a8405 Namjae Jeon       2026-06-28  129  		const char *name;
1f7dd03a88a8405 Namjae Jeon       2026-06-28  130  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  131  #if IS_ENABLED(CONFIG_IPV6)
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  132  		if (chan->conn->inet_addr)
7f9832651e6da54 Namjae Jeon       2026-06-28  133  			seq_printf(m, "client:\t%pI4\n",
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  134  					&chan->conn->inet_addr);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  135  		else
7f9832651e6da54 Namjae Jeon       2026-06-28  136  			seq_printf(m, "client:\t%pI6c\n",
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  137  					&chan->conn->inet6_addr);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  138  #else
7f9832651e6da54 Namjae Jeon       2026-06-28  139  		seq_printf(m, "client:\t%pI4\n",
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  140  				&chan->conn->inet_addr);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  141  #endif
7f9832651e6da54 Namjae Jeon       2026-06-28  142  		seq_puts(m, "capabilities:\t");
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  143  		ksmbd_proc_show_flag_names(m,
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  144  				ksmbd_sess_cap_const_names,
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  145  				ARRAY_SIZE(ksmbd_sess_cap_const_names),
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  146  				chan->conn->vals->req_capabilities);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  147  		seq_putc(m, '\n');
7f9832651e6da54 Namjae Jeon       2026-06-28  148  		seq_printf(m, "posix_extensions:\t%s\n",
7f9832651e6da54 Namjae Jeon       2026-06-28 @149  			   chan->conn->posix_ext_supported ? "yes" : "no");
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  150  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  151  		if (sess->sign) {
1f7dd03a88a8405 Namjae Jeon       2026-06-28  152  			unsigned int algorithm =
1f7dd03a88a8405 Namjae Jeon       2026-06-28  153  				le16_to_cpu(chan->conn->signing_algorithm);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  154  
1f7dd03a88a8405 Namjae Jeon       2026-06-28  155  			name = ksmbd_proc_const_name(ksmbd_signing_const_names,
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  156  						     ARRAY_SIZE(ksmbd_signing_const_names),
1f7dd03a88a8405 Namjae Jeon       2026-06-28  157  						     algorithm);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  158  			if (name)
7f9832651e6da54 Namjae Jeon       2026-06-28  159  				seq_printf(m, "signing:\t%s\n", name);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  160  			else
7f9832651e6da54 Namjae Jeon       2026-06-28  161  				seq_printf(m, "signing:\t0x%04x\n",
1f7dd03a88a8405 Namjae Jeon       2026-06-28  162  					   algorithm);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  163  		}
1f7dd03a88a8405 Namjae Jeon       2026-06-28  164  		if (sess->enc) {
1f7dd03a88a8405 Namjae Jeon       2026-06-28  165  			unsigned int cipher = le16_to_cpu(chan->conn->cipher_type);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  166  
1f7dd03a88a8405 Namjae Jeon       2026-06-28  167  			name = ksmbd_proc_const_name(ksmbd_cipher_const_names,
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  168  						     ARRAY_SIZE(ksmbd_cipher_const_names),
1f7dd03a88a8405 Namjae Jeon       2026-06-28  169  						     cipher);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  170  			if (name)
7f9832651e6da54 Namjae Jeon       2026-06-28  171  				seq_printf(m, "encryption:\t%s\n", name);
1f7dd03a88a8405 Namjae Jeon       2026-06-28  172  			else
7f9832651e6da54 Namjae Jeon       2026-06-28  173  				seq_printf(m, "encryption:\t0x%04x\n",
1f7dd03a88a8405 Namjae Jeon       2026-06-28  174  					   cipher);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  175  		}
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  176  		i++;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  177  	}
0080608706b37c1 Namjae Jeon       2026-02-09  178  	up_read(&sess->chann_lock);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  179  
7f9832651e6da54 Namjae Jeon       2026-06-28  180  	seq_printf(m, "channels:\t%d\n", i);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  181  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  182  	i = 0;
31b9028c77dc279 Namjae Jeon       2026-02-09  183  	down_read(&sess->tree_conns_lock);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  184  	xa_for_each(&sess->tree_conns, id, tree_conn) {
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  185  		share_conf = tree_conn->share_conf;
7f9832651e6da54 Namjae Jeon       2026-06-28  186  		seq_printf(m, "share:\t%s\n", share_conf->name);
7f9832651e6da54 Namjae Jeon       2026-06-28  187  		seq_printf(m, "tree_id:\t%d\n", tree_conn->id);
7f9832651e6da54 Namjae Jeon       2026-06-28  188  		seq_printf(m, "share_type:\t%s\n",
7f9832651e6da54 Namjae Jeon       2026-06-28  189  			   test_share_config_flag(share_conf, KSMBD_SHARE_FLAG_PIPE) ?
7f9832651e6da54 Namjae Jeon       2026-06-28  190  			   "pipe" : "disk");
7f9832651e6da54 Namjae Jeon       2026-06-28  191  		i++;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  192  	}
31b9028c77dc279 Namjae Jeon       2026-02-09  193  	up_read(&sess->tree_conns_lock);
7f9832651e6da54 Namjae Jeon       2026-06-28  194  	seq_printf(m, "tree_connects:\t%d\n", i);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  195  
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  196  	ksmbd_user_session_put(sess);
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  197  	return 0;
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  198  }
b38f99c1217ae04 Bahubali B Gumaji 2026-02-05  199  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
