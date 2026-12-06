Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543322;
	b=BseuKgwMTzEORtIVc75lyBo1L4sMGl+ICTVfSz2EdBcJu2ySjPKkndxRoJaIhJhKVcKa
	 VA171B2XU2AzR+adiwzvvZaYpE4+lPeXd97g3C0o9osl3+L8CyXbrfotbWoguN1Q85wSj
	 pTqmFtR/nUeO9ka2IfAPO2/mNvxMeN3e006Et0mlOZn83GnqpQgYQ6NNHigQLNmfJfC6V
	 ZYJoDji0aJ4Vq0eP5REiEaI0xfSkJtxQmZVOVcM3u2caQnwKGqwpM4dPvALXmrxsrmNWM
	 Lo+kCmtSY7EgdpUVK/cksXVvOYGuy4ts38rb+RV4S/jyQ6tvukdAvClaTTDlrhQbhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=04PkTpeka62Cq2CxpwA9VrwsQS5BUWSN2IjxgNsrzFQ=;
	b=SA8eQN6wnavoiQtdwDtkgCStdNFqPxxc5tcENGEah8DNGV7nVpbbgXv+1SOnwn5SRIjK
	 BCr5PcJ3d64YAdREdUYFcG894Gb0JfrPNVR068xKBXzyYg37eqyzFftU+0b0LNSc0+vs/
	 axt4r0cTbX4s45EDPenaBXQOTMVLpBPGWhYJfvAS5I25QF7Jx70KUHQ6osHqDXYxXEAq7
	 P2edlHpvMri6nn6cBegdbBjc29IXENMK7vv32ToLYdJaW57GdushgnERtzIeIEAQb2J8U
	 ym2VDHMORU/dB9mKjFyD3kWOBM4D7+2yCVf4uJ2knivsYU3D4b96p9cL/0vVO6VDjyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="TVYis/jW";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26DB606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 07:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TVYis/jW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796543322; x=1828079322;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=04PkTpeka62Cq2CxpwA9VrwsQS5BUWSN2IjxgNsrzFQ=;
  b=TVYis/jWS1vj3tplFcrN9CyZfZnlcT4se984E4k8PVAdo/s8sKXfwjyN
   fwr1+mocfaH0u0ppcYPOVRzTNHIyHCfwXF5p8KkBRYJ1t6WjWlnlQQxMX
   GdmOr9mmw4Jxd+qbFOHxblfTEIpdq/s/A/uoQtqj+LSrt9iWX5rG00N22
   0NMZU+3M8o4prHB2ICSJzLAUiDJV4pK635sYU2pCc7KggMVwAkPO+6ZCw
   6jMQVQSLVHldB4v6hgGYr9OBeWf0IeJC77iIoKHhvNC2+QfyP5Xi61isA
   g2U5kDFTd3VcPauv29H4soMO8fg/QWyhjWtUjYHIaAuzC9CmW8L5UDumJ
   g==;
X-CSE-ConnectionGUID: FxgznOGXT/ONuj5iK1d92Q==
X-CSE-MsgGUID: TptcqVSuR8iEqAt8QGG1dQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5550170"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5550170"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 23:48:41 -0800
X-CSE-ConnectionGUID: tvrrJEnUQtSq0HMhGqm6Wg==
X-CSE-MsgGUID: v39keES8RW+6rMmpmgocoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14656786"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 05 Dec 2026 23:48:40 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa6z7-00000001nZl-2Q1w;
	Sun, 06 Dec 2026 07:48:37 +0000
Date: Sun, 6 Dec 2026 15:47:51 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Message-ID: <20261206153711.S2gETzKz-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Juri Lelli <juri.lelli@redhat.com>
TO: Vincent Guittot <vincent.guittot@linaro.org>
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Christian Brauner <brauner@kernel.org>
TO: Kees Cook <kees@kernel.org>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: willy@infradead.org
TO: mathieu.desnoyers@efficios.com
TO: David Laight <david.laight.linux@gmail.com>
TO: Linus Torvalds <torvalds@linux-foundation.org>
CC: LKML <linux-kernel@vger.kernel.org>
TO: akpm@linux-foundation.org
TO: Yafang Shao <laoar.shao@gmail.com>
TO: andrii.nakryiko@gmail.com
TO: arnaldo.melo@gmail.com
TO: Petr Mladek <pmladek@suse.com>
CC: kernel-dev@igalia.com
CC: linux-mm@kvack.org
CC: linux-api@vger.kernel.org
CC: linux-trace-kernel@vger.kernel.org
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-3-98244983d8b3%40igalia.com
patch subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: hexagon-randconfig-1001-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206153711.S2gETzKz-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206153711.S2gETzKz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206153711.S2gETzKz-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/hwtracing/stm/core.c:637:3: error: incompatible integer to pointer conversion initializing 'const char *' with an expression of type 'int' [-Wint-conversion]
     637 |                 strscpy_pad(comm, TASK_COMM_LEN);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/string.h:146:2: note: expanded from macro 'strscpy_pad'
     146 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/args.h:26:27: note: expanded from macro 'CONCATENATE'
      26 | #define CONCATENATE(a, b) __CONCAT(a, b)
         |                           ^
   include/linux/args.h:25:24: note: expanded from macro '__CONCAT'
      25 | #define __CONCAT(a, b) a ## b
         |                        ^
   <scratch space>:76:1: note: expanded from here
      76 | __strscpy_pad0
         | ^
   include/linux/string.h:83:2: note: expanded from macro '__strscpy_pad0'
      83 |         sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +        \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      84 |                                     __must_be_cstr(dst) + __must_be_cstr(src))
         |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/string.h:115:14: note: expanded from macro 'sized_strscpy_pad'
     115 |         const char *__src = (src);                                      \
         |                     ^       ~~~~~
   1 error generated.


vim +637 drivers/hwtracing/stm/core.c

7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  617  
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  618  static ssize_t stm_char_write(struct file *file, const char __user *buf,
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  619  			      size_t count, loff_t *ppos)
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  620  {
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  621  	struct stm_file *stmf = file->private_data;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  622  	struct stm_device *stm = stmf->stm;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  623  	char *kbuf;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  624  	int err;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  625  
f08b18266c7116 Alexander Shishkin 2015-12-22  626  	if (count + 1 > PAGE_SIZE)
f08b18266c7116 Alexander Shishkin 2015-12-22  627  		count = PAGE_SIZE - 1;
f08b18266c7116 Alexander Shishkin 2015-12-22  628  
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  629  	/*
cb6102bd99efe3 Alexander Shishkin 2018-10-05  630  	 * If no m/c have been assigned to this writer up to this
cb6102bd99efe3 Alexander Shishkin 2018-10-05  631  	 * point, try to use the task name and "default" policy entries.
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  632  	 */
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  633  	if (!stmf->output.nr_chans) {
cb6102bd99efe3 Alexander Shishkin 2018-10-05  634  		char comm[sizeof(current->comm)];
cb6102bd99efe3 Alexander Shishkin 2018-10-05  635  		char *ids[] = { comm, "default", NULL };
cb6102bd99efe3 Alexander Shishkin 2018-10-05  636  
29c2faa51b3ed9 André Almeida      2026-12-05 @637  		strscpy_pad(comm, TASK_COMM_LEN);
cb6102bd99efe3 Alexander Shishkin 2018-10-05  638  
cb6102bd99efe3 Alexander Shishkin 2018-10-05  639  		err = stm_assign_first_policy(stmf->stm, &stmf->output, ids, 1);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  640  		/*
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  641  		 * EBUSY means that somebody else just assigned this
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  642  		 * output, which is just fine for write()
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  643  		 */
cb6102bd99efe3 Alexander Shishkin 2018-10-05  644  		if (err)
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  645  			return err;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  646  	}
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  647  
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  648  	kbuf = kmalloc(count + 1, GFP_KERNEL);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  649  	if (!kbuf)
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  650  		return -ENOMEM;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  651  
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  652  	err = copy_from_user(kbuf, buf, count);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  653  	if (err) {
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  654  		kfree(kbuf);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  655  		return -EFAULT;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  656  	}
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  657  
8e0469a4f3e647 Alexander Shishkin 2016-06-28  658  	pm_runtime_get_sync(&stm->dev);
8e0469a4f3e647 Alexander Shishkin 2016-06-28  659  
ee27f44e1592d8 Mikhail Lappo      2024-04-29  660  	count = stm_write(stm, &stmf->output, 0, kbuf, count, NULL);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  661  
8e0469a4f3e647 Alexander Shishkin 2016-06-28  662  	pm_runtime_mark_last_busy(&stm->dev);
8e0469a4f3e647 Alexander Shishkin 2016-06-28  663  	pm_runtime_put_autosuspend(&stm->dev);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  664  	kfree(kbuf);
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  665  
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  666  	return count;
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  667  }
7bd1d4093c2fa3 Alexander Shishkin 2015-09-22  668  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
