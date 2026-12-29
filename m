Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536415;
	b=YWBZEE889xKpKJuN/8ytdakIwYuvDc1AwVEU671uX8c9aMeBrRGWY9C286kSNs7eQ69w
	 1WG0TKoJhtZX/qz14Z7v7H4bkLMkTTp2nTHd+XZbNyZaCXW6UgvK8M7klWhrds53FWNGf
	 b35POkg9fwbXbbxzM+20VibMb2Zzl7KkuLAvx4zYwG0oA2qG9blXZQzRKGsWx60PIaRcc
	 0JEw43TChCcL+KCcp513YWF0sFBWqCDy3w1hfZBzSk3KkLjpYXpXWhVFxYTLr/g5Di8rP
	 BHqkGlrbmqhvzaOcD4A4IvhTia2mlMZ+TKak/bD86jFuHdRuJXBHyiTvbPIdzv+lR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=ICtqr9gzMCjEJdEEweH/NDGTbZlSuaGCag16pinKye4=;
	b=RHcjua9r7YCoo3scc6r3320zuhpWDBwBbglfrdhZzXPr+YW3O2QcbRosr4jdX55Izv/Y
	 M/kbo55bzVZ2oh5sX9/rN/nnRUB7A+j+puBk72ak3GcF6ftepDN7SH4LeNLwdNw9bNb3p
	 BKQtXJb0pstnc6z7y9MsI1jAy3OAQC0oEX+/Uwo+31wJ3a9eeMkgFYJlLDVWjqF/1fSSB
	 DsJb82xYqzsIuCkZJcPcrNZFeBbAmkE2csR1Hif3y2OZu+tXyB8zbSpzhbeJnuWDsnMVv
	 OsTW98tJP+bjrXYm+v+maAJVCtI5hYxUopQbzxt2H5SR+j2266hxoTbUm85ynKARf1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jWJjXXFL;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38567606A330
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 09:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38567606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jWJjXXFL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798536416; x=1830072416;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=ICtqr9gzMCjEJdEEweH/NDGTbZlSuaGCag16pinKye4=;
  b=jWJjXXFLc7BFCxz3qMhMrc2expfkzGGG0LeCKydkOGseGXneo+LWBZps
   Rz9iOZmqgQZSjA4AM6Yi65BZbvNBuyD5i6xf3zwq4BUURbwNC8gY8uxce
   wX+oCaeOXPpJeTVSPAjVu5dUsR7sxrDheDQm5qhM7tJDHtWwzato1ocuX
   nPwPjsTMrW41b6ykDl99hXoSjxWNZmLgBKK2KQCVdZx+ocgCJaDv44mjU
   I2Usb5PwlwQw6iNTdUYU4vclLZ6G09yjfoXu2Rj5g8eCgRkOPS4Be1/RT
   3wccIf7RHuOxwPTepr4IyFuh6sQID/I42uyg92y0BM5kQRmVbJ2sgEIY1
   A==;
X-CSE-ConnectionGUID: MmeHONXtQGyLfnuGB3m35A==
X-CSE-MsgGUID: IYNHm7ooSMC44ucwrCsp+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7405072"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7405072"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:26:55 -0800
X-CSE-ConnectionGUID: vxOSK9WfRbGvP2MLE7UZ0g==
X-CSE-MsgGUID: wR4obTSoRweYst62WdDZJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22371579"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 01:26:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiTTn-0000000049j-0hFh;
	Tue, 29 Dec 2026 09:26:51 +0000
Date: Tue, 29 Dec 2026 10:26:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <20261229102012.bMUstmyW-lkp@intel.com>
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
In-Reply-To: <20261229002024.733512-2-danilabutsuk@yandex.ru>
References: <20261229002024.733512-2-danilabutsuk@yandex.ru>
TO: Butsuk Danila <danilabutsuk@yandex.ru>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Rasmus Villemoes <linux@rasmusvillemoes.dk>
CC: linux-kernel@vger.kernel.org
CC: Butsuk Danila <vacuum.infinitum@gmail.com>

Hi Butsuk,

kernel test robot noticed the following build warnings:

[auto build test WARNING on akpm-mm/mm-everything]
[also build test WARNING on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Butsuk-Danila/container_of-expand-ptr-once-and-preserve-const-in-container_of_const/20261229-072023
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261229002024.733512-2-danilabutsuk%40yandex.ru
patch subject: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: m68k-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229102012.bMUstmyW-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229102012.bMUstmyW-lkp@intel.com/

New smatch warnings:
net/mptcp/protocol.c:4548 mptcp_bind() warn: 'ssk' can also be NULL

Old smatch warnings:
arch/m68k/include/asm/io_no.h:50 __cf_internalio() warn: always true condition '(addr <= 3758096384 + 536870912 - 1) => (0-u32max <= u32max)'
net/mptcp/protocol.c:4421 mptcp_connect() warn: 'ssk' can also be NULL
net/mptcp/protocol.c:4584 mptcp_listen() warn: 'ssk' can also be NULL
net/mptcp/protocol.c:4590 mptcp_listen() warn: 'ssk' can also be NULL

vim +/ssk +4548 net/mptcp/protocol.c

f870fa0b5768842 Mat Martineau 2020-01-21  4527  
0e50474fa514822 Kees Cook     2025-11-03  4528  static int mptcp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int addr_len)
2303f994b3e1870 Peter Krystad 2020-01-21  4529  {
2303f994b3e1870 Peter Krystad 2020-01-21  4530  	struct mptcp_sock *msk = mptcp_sk(sock->sk);
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4531  	struct sock *ssk, *sk = sock->sk;
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4532  	int err = -EINVAL;
2303f994b3e1870 Peter Krystad 2020-01-21  4533  
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4534  	lock_sock(sk);
3f326a821b99812 Paolo Abeni   2023-08-11  4535  	ssk = __mptcp_nmpc_sk(msk);
3f326a821b99812 Paolo Abeni   2023-08-11  4536  	if (IS_ERR(ssk)) {
3f326a821b99812 Paolo Abeni   2023-08-11  4537  		err = PTR_ERR(ssk);
2303f994b3e1870 Peter Krystad 2020-01-21  4538  		goto unlock;
2303f994b3e1870 Peter Krystad 2020-01-21  4539  	}
2303f994b3e1870 Peter Krystad 2020-01-21  4540  
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4541  	if (sk->sk_family == AF_INET)
449f68f8fffa2c4 Kees Cook     2025-11-03  4542  		err = inet_bind_sk(ssk, uaddr, addr_len);
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4543  #if IS_ENABLED(CONFIG_MPTCP_IPV6)
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4544  	else if (sk->sk_family == AF_INET6)
449f68f8fffa2c4 Kees Cook     2025-11-03  4545  		err = inet6_bind_sk(ssk, uaddr, addr_len);
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4546  #endif
cf7da0d66cc1a2a Peter Krystad 2020-01-21  4547  	if (!err)
8cf2ebdc0078a84 Paolo Abeni   2023-08-11 @4548  		mptcp_copy_inaddrs(sk, ssk);
2303f994b3e1870 Peter Krystad 2020-01-21  4549  
2303f994b3e1870 Peter Krystad 2020-01-21  4550  unlock:
8cf2ebdc0078a84 Paolo Abeni   2023-08-11  4551  	release_sock(sk);
2303f994b3e1870 Peter Krystad 2020-01-21  4552  	return err;
2303f994b3e1870 Peter Krystad 2020-01-21  4553  }
2303f994b3e1870 Peter Krystad 2020-01-21  4554  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
