Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235022;
	b=S/s95v3jro0qK2kYLfhD5n/ASIIjylkOMK87X+8fc8U7bk5+RsbXFYcO0fa+q5bZh30O
	 4248kkgLv6qm1s2t6bOLHQetO9cpWPGu/oppBToaDAu7zcgpaX6Mk34BR6bAKo0iY4Iis
	 nhnkpVjwyxCyy711sdiWLQ/cPXKKYadzPNBbX7tib9+tjpJdfcFetOpqe+A4wY9aqsl2i
	 tjpofjYPJDxcfIjbJA7k7LvuvxRU17baMzKimtLJc5la+ULeXOSO7GiTpl6BENACLxbt8
	 MMYPvm3/MDYXENYHQFXfKk0Vest+vNNsVfhckPidQv363gY0Jcv0kMn8+SXrnxEYxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3bIiWlpVQVfO5J3cJM7o8QpNY6F2sMJrk4LH2awhn0Y=;
	b=bxKDg4PHWY+LuRZ1p5gpt1uUYW/DU09G8KIz9WJE5TMBfOBp9zzOHy0v9Wd44OfHztcn
	 sMYnTW+P10hPnpuH9ZUZ9SeSMsmJGYBzk4wfL9YFCqkYeM+HvPs+HsX+Tbs+yyh3kDLkl
	 OC8KcoN38lx6XcRCPeVoQBXCKKjWnHMtZ73sfaFOYAtgvMOz+eLX/XRCnvZphOdiW9zKb
	 JurJRpsN7HoG2Nh6j0GyqPNU0Te9BbnARSsUwxWgHhyBNvEy/bqsgbwx4wk/9iItzsipq
	 KNV9UNwVrfEBJEb6btnKK/z0cLC3DWAlpRiWvz0V074AG5JJ1ackCot4Btp9kcs2bSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=in2U+Mj5;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E0F606A682
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 18:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E0F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=in2U+Mj5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235021; x=1827771021;
  h=date:from:to:cc:subject:message-id;
  bh=3bIiWlpVQVfO5J3cJM7o8QpNY6F2sMJrk4LH2awhn0Y=;
  b=in2U+Mj5qimzePMRbkIJ5ML4QFH1JStN3u3b1mUsrdLeu0fvhHxz6jK8
   Ivj4IdGhtPPG9MZODjHMfLVVoD8zjv6MjKX0UK+MZpH5bwmT7R0MGiZPo
   UPP0XtDS1+T70+GQyxkrHEBWpN7Ngx47OIF0MDSRVl32Agf9U1lSYqSjL
   UlaxiOdHNlxh+jw+VWV9EvqB7PxCalSKq0W6xbUeklYATOTpZMgku4oae
   XXN0aMQCBz4Fl7WTH1jUzBz5OQLw4BpxPpVd30agjo7hWcjD7/qc41Y8H
   IyfDjmA78sxYsBX7eOIjJLQyOJ7dy/dkf4KGBxnLOlXCxr2g6ZCJGLFiN
   w==;
X-CSE-ConnectionGUID: uXUanqGGTyOzkVr+iqyA4A==
X-CSE-MsgGUID: 2TnTPAe+SXSR7v3yaw69Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5136491"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5136491"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:10:20 -0800
X-CSE-ConnectionGUID: e8bSIKm/SBimKEk5NiFM9g==
X-CSE-MsgGUID: 1J0paYOkQWidcvXSarmZtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13454082"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 02 Dec 2026 10:10:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYomW-0000000037a-37Vu;
	Wed, 02 Dec 2026 18:10:16 +0000
Date: Wed, 02 Dec 2026 19:10:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android14-6.1 7/7]
 mm/process_vm_access.c:236 process_vm_rw_core() warn: possible memory leak of
 'process_pages'
Message-ID: <20261202190608.lZosVsuA-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   fc6cc9bb3255e34c5d0fc8a0da0f010f85be2ba6
commit: aaca318a3a2010b5b727b1383fa45f379f3eb1dc [7/7] minmax: allow min()/max()/clamp() if the arguments have the same signedness.
:::::: branch date: 16 hours ago
:::::: commit date: 2 years, 4 months ago
config: i386-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202190608.lZosVsuA-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261202190608.lZosVsuA-lkp@intel.com/

smatch warnings:
mm/process_vm_access.c:236 process_vm_rw_core() warn: possible memory leak of 'process_pages'

vim +/process_pages +236 mm/process_vm_access.c

fcf634098c00dd Christopher Yeoh 2011-10-31  136  
fcf634098c00dd Christopher Yeoh 2011-10-31  137  /**
fcf634098c00dd Christopher Yeoh 2011-10-31  138   * process_vm_rw_core - core of reading/writing pages from task specified
fcf634098c00dd Christopher Yeoh 2011-10-31  139   * @pid: PID of process to read/write from/to
4bafbec7bf60ed Al Viro          2014-02-05  140   * @iter: where to copy to/from locally
fcf634098c00dd Christopher Yeoh 2011-10-31  141   * @rvec: iovec array specifying where to copy to/from in the other process
fcf634098c00dd Christopher Yeoh 2011-10-31  142   * @riovcnt: size of rvec array
fcf634098c00dd Christopher Yeoh 2011-10-31  143   * @flags: currently unused
fcf634098c00dd Christopher Yeoh 2011-10-31  144   * @vm_write: 0 if reading from other process, 1 if writing to other process
a5d09bed7ff7e4 Mike Rapoport    2018-02-06  145   *
fcf634098c00dd Christopher Yeoh 2011-10-31  146   * Returns the number of bytes read/written or error code. May
fcf634098c00dd Christopher Yeoh 2011-10-31  147   *  return less bytes than expected if an error occurs during the copying
fcf634098c00dd Christopher Yeoh 2011-10-31  148   *  process.
fcf634098c00dd Christopher Yeoh 2011-10-31  149   */
9f78bdfabf0de0 Al Viro          2014-02-05  150  static ssize_t process_vm_rw_core(pid_t pid, struct iov_iter *iter,
fcf634098c00dd Christopher Yeoh 2011-10-31  151  				  const struct iovec *rvec,
fcf634098c00dd Christopher Yeoh 2011-10-31  152  				  unsigned long riovcnt,
fcf634098c00dd Christopher Yeoh 2011-10-31  153  				  unsigned long flags, int vm_write)
fcf634098c00dd Christopher Yeoh 2011-10-31  154  {
fcf634098c00dd Christopher Yeoh 2011-10-31  155  	struct task_struct *task;
fcf634098c00dd Christopher Yeoh 2011-10-31  156  	struct page *pp_stack[PVM_MAX_PP_ARRAY_COUNT];
fcf634098c00dd Christopher Yeoh 2011-10-31  157  	struct page **process_pages = pp_stack;
fcf634098c00dd Christopher Yeoh 2011-10-31  158  	struct mm_struct *mm;
fcf634098c00dd Christopher Yeoh 2011-10-31  159  	unsigned long i;
fcf634098c00dd Christopher Yeoh 2011-10-31  160  	ssize_t rc = 0;
fcf634098c00dd Christopher Yeoh 2011-10-31  161  	unsigned long nr_pages = 0;
fcf634098c00dd Christopher Yeoh 2011-10-31  162  	unsigned long nr_pages_iov;
fcf634098c00dd Christopher Yeoh 2011-10-31  163  	ssize_t iov_len;
9acc1a0f9af244 Al Viro          2014-02-05  164  	size_t total_len = iov_iter_count(iter);
fcf634098c00dd Christopher Yeoh 2011-10-31  165  
fcf634098c00dd Christopher Yeoh 2011-10-31  166  	/*
fcf634098c00dd Christopher Yeoh 2011-10-31  167  	 * Work out how many pages of struct pages we're going to need
fcf634098c00dd Christopher Yeoh 2011-10-31  168  	 * when eventually calling get_user_pages
fcf634098c00dd Christopher Yeoh 2011-10-31  169  	 */
fcf634098c00dd Christopher Yeoh 2011-10-31  170  	for (i = 0; i < riovcnt; i++) {
fcf634098c00dd Christopher Yeoh 2011-10-31  171  		iov_len = rvec[i].iov_len;
fcf634098c00dd Christopher Yeoh 2011-10-31  172  		if (iov_len > 0) {
fcf634098c00dd Christopher Yeoh 2011-10-31  173  			nr_pages_iov = ((unsigned long)rvec[i].iov_base
fcf634098c00dd Christopher Yeoh 2011-10-31  174  					+ iov_len)
fcf634098c00dd Christopher Yeoh 2011-10-31  175  				/ PAGE_SIZE - (unsigned long)rvec[i].iov_base
fcf634098c00dd Christopher Yeoh 2011-10-31  176  				/ PAGE_SIZE + 1;
fcf634098c00dd Christopher Yeoh 2011-10-31  177  			nr_pages = max(nr_pages, nr_pages_iov);
fcf634098c00dd Christopher Yeoh 2011-10-31  178  		}
fcf634098c00dd Christopher Yeoh 2011-10-31  179  	}
fcf634098c00dd Christopher Yeoh 2011-10-31  180  
fcf634098c00dd Christopher Yeoh 2011-10-31  181  	if (nr_pages == 0)
fcf634098c00dd Christopher Yeoh 2011-10-31  182  		return 0;
fcf634098c00dd Christopher Yeoh 2011-10-31  183  
fcf634098c00dd Christopher Yeoh 2011-10-31  184  	if (nr_pages > PVM_MAX_PP_ARRAY_COUNT) {
fcf634098c00dd Christopher Yeoh 2011-10-31  185  		/* For reliability don't try to kmalloc more than
fcf634098c00dd Christopher Yeoh 2011-10-31  186  		   2 pages worth */
fcf634098c00dd Christopher Yeoh 2011-10-31  187  		process_pages = kmalloc(min_t(size_t, PVM_MAX_KMALLOC_PAGES,
fcf634098c00dd Christopher Yeoh 2011-10-31  188  					      sizeof(struct pages *)*nr_pages),
fcf634098c00dd Christopher Yeoh 2011-10-31  189  					GFP_KERNEL);
fcf634098c00dd Christopher Yeoh 2011-10-31  190  
fcf634098c00dd Christopher Yeoh 2011-10-31  191  		if (!process_pages)
fcf634098c00dd Christopher Yeoh 2011-10-31  192  			return -ENOMEM;
fcf634098c00dd Christopher Yeoh 2011-10-31  193  	}
fcf634098c00dd Christopher Yeoh 2011-10-31  194  
fcf634098c00dd Christopher Yeoh 2011-10-31  195  	/* Get process information */
2ee0826085d1c0 Mike Rapoport    2018-02-06  196  	task = find_get_task_by_vpid(pid);
fcf634098c00dd Christopher Yeoh 2011-10-31  197  	if (!task) {
fcf634098c00dd Christopher Yeoh 2011-10-31  198  		rc = -ESRCH;
fcf634098c00dd Christopher Yeoh 2011-10-31  199  		goto free_proc_pages;
fcf634098c00dd Christopher Yeoh 2011-10-31  200  	}
fcf634098c00dd Christopher Yeoh 2011-10-31  201  
caaee6234d05a5 Jann Horn        2016-01-20  202  	mm = mm_access(task, PTRACE_MODE_ATTACH_REALCREDS);
8cdb878dcb359f Christopher Yeoh 2012-02-02  203  	if (!mm || IS_ERR(mm)) {
8cdb878dcb359f Christopher Yeoh 2012-02-02  204  		rc = IS_ERR(mm) ? PTR_ERR(mm) : -ESRCH;
8cdb878dcb359f Christopher Yeoh 2012-02-02  205  		/*
8d09db80ef404d Bernd Edlinger   2020-03-20  206  		 * Explicitly map EACCES to EPERM as EPERM is a more
8cdb878dcb359f Christopher Yeoh 2012-02-02  207  		 * appropriate error code for process_vw_readv/writev
8cdb878dcb359f Christopher Yeoh 2012-02-02  208  		 */
8cdb878dcb359f Christopher Yeoh 2012-02-02  209  		if (rc == -EACCES)
fcf634098c00dd Christopher Yeoh 2011-10-31  210  			rc = -EPERM;
fcf634098c00dd Christopher Yeoh 2011-10-31  211  		goto put_task_struct;
fcf634098c00dd Christopher Yeoh 2011-10-31  212  	}
fcf634098c00dd Christopher Yeoh 2011-10-31  213  
9acc1a0f9af244 Al Viro          2014-02-05  214  	for (i = 0; i < riovcnt && iov_iter_count(iter) && !rc; i++)
fcf634098c00dd Christopher Yeoh 2011-10-31  215  		rc = process_vm_rw_single_vec(
fcf634098c00dd Christopher Yeoh 2011-10-31  216  			(unsigned long)rvec[i].iov_base, rvec[i].iov_len,
9acc1a0f9af244 Al Viro          2014-02-05  217  			iter, process_pages, mm, task, vm_write);
9acc1a0f9af244 Al Viro          2014-02-05  218  
9acc1a0f9af244 Al Viro          2014-02-05  219  	/* copied = space before - space after */
9acc1a0f9af244 Al Viro          2014-02-05  220  	total_len -= iov_iter_count(iter);
9acc1a0f9af244 Al Viro          2014-02-05  221  
fcf634098c00dd Christopher Yeoh 2011-10-31  222  	/* If we have managed to copy any data at all then
fcf634098c00dd Christopher Yeoh 2011-10-31  223  	   we return the number of bytes copied. Otherwise
fcf634098c00dd Christopher Yeoh 2011-10-31  224  	   we return the error code */
9acc1a0f9af244 Al Viro          2014-02-05  225  	if (total_len)
9acc1a0f9af244 Al Viro          2014-02-05  226  		rc = total_len;
fcf634098c00dd Christopher Yeoh 2011-10-31  227  
fcf634098c00dd Christopher Yeoh 2011-10-31  228  	mmput(mm);
fcf634098c00dd Christopher Yeoh 2011-10-31  229  
fcf634098c00dd Christopher Yeoh 2011-10-31  230  put_task_struct:
fcf634098c00dd Christopher Yeoh 2011-10-31  231  	put_task_struct(task);
fcf634098c00dd Christopher Yeoh 2011-10-31  232  
fcf634098c00dd Christopher Yeoh 2011-10-31  233  free_proc_pages:
fcf634098c00dd Christopher Yeoh 2011-10-31  234  	if (process_pages != pp_stack)
fcf634098c00dd Christopher Yeoh 2011-10-31  235  		kfree(process_pages);
fcf634098c00dd Christopher Yeoh 2011-10-31 @236  	return rc;
fcf634098c00dd Christopher Yeoh 2011-10-31  237  }
fcf634098c00dd Christopher Yeoh 2011-10-31  238  

:::::: The code at line 236 was first introduced by commit
:::::: fcf634098c00dd9cd247447368495f0b79be12d1 Cross Memory Attach

:::::: TO: Christopher Yeoh <cyeoh@au1.ibm.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
