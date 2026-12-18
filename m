Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579415;
	b=0PAUw67bUlHFs3CD/7buttCaIh5/gL6XZCKpo91MYbkSTlwlMzRugdjsoSTPN8xPexrE
	 vBSyCxoqJsL0rgWrk/uDom2FLvh0ccDDVg8R1FSBLENz3v4zpXUyZjPF9IPY7AVGVCMMx
	 cWMXTPsgEHnOiF7sPYCtmNW83cvojUq9jvp0v8Bir6ZqX64i76mBYIU70TTWGbQr2yojL
	 wH6kpTXyL27jSWe1ijoPO40DzRFwdC+4XBQaezLTQk9/GsckFAwueVKYIuqiZwj2zu2sC
	 YzOMc7I1xJnLFMsjOd+48R0xiPdEZ5Tzii37fBZd5kOIlbu8HYKLmGJ5QDutf54nFNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uRWixMJ1J7le6+uMV3CN6QXZbE1g2BLxIArOyzTm7AE=;
	b=fPp///sba8MJs9k0HC3bdFszBjXtQ/p9EJ9L0p5t16f6Xm0t6rjx/9MzD/bvbO0ajXmZ
	 zr/M6c8/vYmU+QVzRL6SJfndRQm0/pvkpSTVl0W/QyWY9SHxEPjnUmX58AjCMw34l+ewz
	 Zud4Fyy3ztRjBds1UMgKpw2zXg4H7XAX2uRXhwPGJezl5abgSzE11C6Vm868j6yH4Iv2/
	 CCVNSWB62oWOo3VFRGxWeKcFy6aeuLseIt+epFCU0E/7mGenji58lbq/zCpw6zsXDn9uN
	 hvsSaJOoUlePcz35d/OTCYScGHenDeCJDK8wpbs9Kc7syCtVimhOrhwHLNlcWkUW+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCVIVUeR;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A965606A334
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 07:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A965606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCVIVUeR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797579415; x=1829115415;
  h=date:from:to:cc:subject:message-id;
  bh=oHIh21IfpfVKPBQPAzj1p4LGs5kGa1llEan7AVRUAVk=;
  b=CCVIVUeRz3pFqyRNv8lrJcV3Zrxgfz60Uh7yssjDreDktpO1zUT0liDk
   uDjwR7HiSoOma/spBK+XlJYYobcV5LAgPcwgTldbd4iUE1uBV7pOISJ5X
   n/r+41R5K5lZDZVgpQCNbePTWJyf/M12+lQyk7zJgtxMycA0UZtEA1dz2
   4QoJd636G36lnNf9WeMyZxIFQUZWJqkFrgw3FpKOxlUjJaGzXnxhV7FrG
   W+hxEsgnG36P3EHg9AAV4Nbip/l5mUIvWh/hBdYdcKNTMYnZxCipIOF/h
   YnShKdD9lc8e+0J5yDgT4OwPxJwevUxLYgp0551Vxms9i/8xYa+RBx74i
   Q==;
X-CSE-ConnectionGUID: N17g7KZzTzm40NMgbwo4ww==
X-CSE-MsgGUID: 3FUitOoSSVC4mC1OLkwbxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1490413"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1490413"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:36:54 -0800
X-CSE-ConnectionGUID: lZ9/g/hmQrKfFxwyl4Esvw==
X-CSE-MsgGUID: zNWhL+b3QA+tqR5625M09A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17806572"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 17 Dec 2026 23:36:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSWH-000000004UL-3A7X;
	Fri, 18 Dec 2026 07:36:49 +0000
Date: Fri, 18 Dec 2026 08:35:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [brauner-github:pr/4 11/55] fs/pipe.c:381:1-11: second lock
 on line 491
Message-ID: <20261218083404.5vQyeM8m-lkp@intel.com>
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
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christian Brauner <brauner@kernel.org>

Hi Christian,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://github.com/brauner/linux.git pr/4
head:   19fbda961aba6e896c064cad84d6a73afe824f2b
commit: 542d0bb53bd67b234b5894c3d521490f61cd24f0 [11/55] pipe: let a splice reserve room in a pipe
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: sparc64-randconfig-r2105-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218083404.5vQyeM8m-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218083404.5vQyeM8m-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/pipe.c:381:1-11: second lock on line 491
   fs/pipe.c:491:2-12: second lock on line 491
   fs/pipe.c:666:2-12: second lock on line 666

vim +381 fs/pipe.c

478dbf12176700f Max Kellermann    2023-09-21  366  
^1da177e4c3f415 Linus Torvalds    2005-04-16  367  static ssize_t
f017b0a4951fac8 Oleg Nesterov     2025-02-05  368  anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
^1da177e4c3f415 Linus Torvalds    2005-04-16  369  {
fb9096a344e2964 Al Viro           2014-04-02  370  	size_t total_len = iov_iter_count(to);
ee0b3e671baff68 Badari Pulavarty  2006-09-30  371  	struct file *filp = iocb->ki_filp;
de32ec4cfeb3b3a Al Viro           2013-03-21  372  	struct pipe_inode_info *pipe = filp->private_data;
aaec5a95d596155 Oleg Nesterov     2025-01-02  373  	bool wake_writer = false, wake_next_reader = false;
^1da177e4c3f415 Linus Torvalds    2005-04-16  374  	ssize_t ret;
^1da177e4c3f415 Linus Torvalds    2005-04-16  375  
^1da177e4c3f415 Linus Torvalds    2005-04-16  376  	/* Null read succeeds. */
^1da177e4c3f415 Linus Torvalds    2005-04-16  377  	if (unlikely(total_len == 0))
^1da177e4c3f415 Linus Torvalds    2005-04-16  378  		return 0;
^1da177e4c3f415 Linus Torvalds    2005-04-16  379  
^1da177e4c3f415 Linus Torvalds    2005-04-16  380  	ret = 0;
85f273a6a1e492a Kent Overstreet   2024-01-26 @381  	mutex_lock(&pipe->mutex);
f467a6a66419a18 Linus Torvalds    2019-12-07  382  
f467a6a66419a18 Linus Torvalds    2019-12-07  383  	/*
aaec5a95d596155 Oleg Nesterov     2025-01-02  384  	 * We only wake up writers if the pipe was full when we started reading
aaec5a95d596155 Oleg Nesterov     2025-01-02  385  	 * and it is no longer full after reading to avoid unnecessary wakeups.
f467a6a66419a18 Linus Torvalds    2019-12-07  386  	 *
f467a6a66419a18 Linus Torvalds    2019-12-07  387  	 * But when we do wake up writers, we do so using a sync wakeup
f467a6a66419a18 Linus Torvalds    2019-12-07  388  	 * (WF_SYNC), because we want them to get going and generate more
f467a6a66419a18 Linus Torvalds    2019-12-07  389  	 * data for us.
f467a6a66419a18 Linus Torvalds    2019-12-07  390  	 */
^1da177e4c3f415 Linus Torvalds    2005-04-16  391  	for (;;) {
2ed147f015af2b4 David Howells     2022-03-11  392  		/* Read ->head with a barrier vs post_one_notification() */
2ed147f015af2b4 David Howells     2022-03-11  393  		unsigned int head = smp_load_acquire(&pipe->head);
8cefc107ca54c8b David Howells     2019-11-15  394  		unsigned int tail = pipe->tail;
8cefc107ca54c8b David Howells     2019-11-15  395  
e7d553d69cf63ae David Howells     2020-01-14  396  #ifdef CONFIG_WATCH_QUEUE
e7d553d69cf63ae David Howells     2020-01-14  397  		if (pipe->note_loss) {
e7d553d69cf63ae David Howells     2020-01-14  398  			struct watch_notification n;
e7d553d69cf63ae David Howells     2020-01-14  399  
e7d553d69cf63ae David Howells     2020-01-14  400  			if (total_len < 8) {
e7d553d69cf63ae David Howells     2020-01-14  401  				if (ret == 0)
e7d553d69cf63ae David Howells     2020-01-14  402  					ret = -ENOBUFS;
e7d553d69cf63ae David Howells     2020-01-14  403  				break;
e7d553d69cf63ae David Howells     2020-01-14  404  			}
e7d553d69cf63ae David Howells     2020-01-14  405  
e7d553d69cf63ae David Howells     2020-01-14  406  			n.type = WATCH_TYPE_META;
e7d553d69cf63ae David Howells     2020-01-14  407  			n.subtype = WATCH_META_LOSS_NOTIFICATION;
e7d553d69cf63ae David Howells     2020-01-14  408  			n.info = watch_sizeof(n);
e7d553d69cf63ae David Howells     2020-01-14  409  			if (copy_to_iter(&n, sizeof(n), to) != sizeof(n)) {
e7d553d69cf63ae David Howells     2020-01-14  410  				if (ret == 0)
e7d553d69cf63ae David Howells     2020-01-14  411  					ret = -EFAULT;
e7d553d69cf63ae David Howells     2020-01-14  412  				break;
e7d553d69cf63ae David Howells     2020-01-14  413  			}
e7d553d69cf63ae David Howells     2020-01-14  414  			ret += sizeof(n);
e7d553d69cf63ae David Howells     2020-01-14  415  			total_len -= sizeof(n);
e7d553d69cf63ae David Howells     2020-01-14  416  			pipe->note_loss = false;
e7d553d69cf63ae David Howells     2020-01-14  417  		}
e7d553d69cf63ae David Howells     2020-01-14  418  #endif
e7d553d69cf63ae David Howells     2020-01-14  419  
8cefc107ca54c8b David Howells     2019-11-15  420  		if (!pipe_empty(head, tail)) {
ba0822021c3c5aa K Prateek Nayak   2025-03-07  421  			struct pipe_buffer *buf = pipe_buf(pipe, tail);
^1da177e4c3f415 Linus Torvalds    2005-04-16  422  			size_t chars = buf->len;
637b58c2887e5e5 Al Viro           2014-02-03  423  			size_t written;
637b58c2887e5e5 Al Viro           2014-02-03  424  			int error;
^1da177e4c3f415 Linus Torvalds    2005-04-16  425  
8cfba76383e902a David Howells     2020-01-14  426  			if (chars > total_len) {
8cfba76383e902a David Howells     2020-01-14  427  				if (buf->flags & PIPE_BUF_FLAG_WHOLE) {
8cfba76383e902a David Howells     2020-01-14  428  					if (ret == 0)
8cfba76383e902a David Howells     2020-01-14  429  						ret = -ENOBUFS;
8cfba76383e902a David Howells     2020-01-14  430  					break;
8cfba76383e902a David Howells     2020-01-14  431  				}
^1da177e4c3f415 Linus Torvalds    2005-04-16  432  				chars = total_len;
8cfba76383e902a David Howells     2020-01-14  433  			}
^1da177e4c3f415 Linus Torvalds    2005-04-16  434  
fba597db4218ac3 Miklos Szeredi    2016-09-27  435  			error = pipe_buf_confirm(pipe, buf);
f84d75199444129 Jens Axboe        2006-05-01  436  			if (error) {
5274f052e7b3dbd Jens Axboe        2006-03-30  437  				if (!ret)
e5953cbdff26f7c Nicolas Kaiser    2010-10-21  438  					ret = error;
5274f052e7b3dbd Jens Axboe        2006-03-30  439  				break;
5274f052e7b3dbd Jens Axboe        2006-03-30  440  			}
f84d75199444129 Jens Axboe        2006-05-01  441  
fb9096a344e2964 Al Viro           2014-04-02  442  			written = copy_page_to_iter(buf->page, buf->offset, chars, to);
637b58c2887e5e5 Al Viro           2014-02-03  443  			if (unlikely(written < chars)) {
341b446bc5aa36d Ingo Molnar       2006-04-11  444  				if (!ret)
637b58c2887e5e5 Al Viro           2014-02-03  445  					ret = -EFAULT;
^1da177e4c3f415 Linus Torvalds    2005-04-16  446  				break;
^1da177e4c3f415 Linus Torvalds    2005-04-16  447  			}
^1da177e4c3f415 Linus Torvalds    2005-04-16  448  			ret += chars;
^1da177e4c3f415 Linus Torvalds    2005-04-16  449  			buf->offset += chars;
^1da177e4c3f415 Linus Torvalds    2005-04-16  450  			buf->len -= chars;
9883035ae7edef3 Linus Torvalds    2012-04-29  451  
9883035ae7edef3 Linus Torvalds    2012-04-29  452  			/* Was it a packet buffer? Clean up and exit */
9883035ae7edef3 Linus Torvalds    2012-04-29  453  			if (buf->flags & PIPE_BUF_FLAG_PACKET) {
9883035ae7edef3 Linus Torvalds    2012-04-29  454  				total_len = chars;
9883035ae7edef3 Linus Torvalds    2012-04-29  455  				buf->len = 0;
9883035ae7edef3 Linus Torvalds    2012-04-29  456  			}
9883035ae7edef3 Linus Torvalds    2012-04-29  457  
aaec5a95d596155 Oleg Nesterov     2025-01-02  458  			if (!buf->len) {
aaec5a95d596155 Oleg Nesterov     2025-01-02  459  				wake_writer |= pipe_full(head, tail, pipe->max_usage);
478dbf12176700f Max Kellermann    2023-09-21  460  				tail = pipe_update_tail(pipe, buf, tail);
aaec5a95d596155 Oleg Nesterov     2025-01-02  461  			}
^1da177e4c3f415 Linus Torvalds    2005-04-16  462  			total_len -= chars;
^1da177e4c3f415 Linus Torvalds    2005-04-16  463  			if (!total_len)
^1da177e4c3f415 Linus Torvalds    2005-04-16  464  				break;	/* common path: read succeeded */
8cefc107ca54c8b David Howells     2019-11-15  465  			if (!pipe_empty(head, tail))	/* More to do? */
^1da177e4c3f415 Linus Torvalds    2005-04-16  466  				continue;
8cefc107ca54c8b David Howells     2019-11-15  467  		}
8cefc107ca54c8b David Howells     2019-11-15  468  
923f4f23940d236 Ingo Molnar       2006-04-11  469  		if (!pipe->writers)
^1da177e4c3f415 Linus Torvalds    2005-04-16  470  			break;
^1da177e4c3f415 Linus Torvalds    2005-04-16  471  		if (ret)
^1da177e4c3f415 Linus Torvalds    2005-04-16  472  			break;
c04fe8e32f907ea Jens Axboe        2023-05-09  473  		if ((filp->f_flags & O_NONBLOCK) ||
c04fe8e32f907ea Jens Axboe        2023-05-09  474  		    (iocb->ki_flags & IOCB_NOWAIT)) {
^1da177e4c3f415 Linus Torvalds    2005-04-16  475  			ret = -EAGAIN;
^1da177e4c3f415 Linus Torvalds    2005-04-16  476  			break;
^1da177e4c3f415 Linus Torvalds    2005-04-16  477  		}
542d0bb53bd67b2 Christian Brauner 2026-12-09  478  		__pipe_unlock(pipe);
d1c6a2aa02af092 Linus Torvalds    2019-12-11  479  		/*
d1c6a2aa02af092 Linus Torvalds    2019-12-11  480  		 * We only get here if we didn't actually read anything.
d1c6a2aa02af092 Linus Torvalds    2019-12-11  481  		 *
d1c6a2aa02af092 Linus Torvalds    2019-12-11  482  		 * But because we didn't read anything, at this point we can
d1c6a2aa02af092 Linus Torvalds    2019-12-11  483  		 * just return directly with -ERESTARTSYS if we're interrupted,
d1c6a2aa02af092 Linus Torvalds    2019-12-11  484  		 * since we've done any required wakeups and there's no need
d1c6a2aa02af092 Linus Torvalds    2019-12-11  485  		 * to mark anything accessed. And we've dropped the lock.
d1c6a2aa02af092 Linus Torvalds    2019-12-11  486  		 */
0ddad21d3e99c74 Linus Torvalds    2019-12-09  487  		if (wait_event_interruptible_exclusive(pipe->rd_wait, pipe_readable(pipe)) < 0)
d1c6a2aa02af092 Linus Torvalds    2019-12-11  488  			return -ERESTARTSYS;
d1c6a2aa02af092 Linus Torvalds    2019-12-11  489  
0ddad21d3e99c74 Linus Torvalds    2019-12-09  490  		wake_next_reader = true;
aaec5a95d596155 Oleg Nesterov     2025-01-02 @491  		mutex_lock(&pipe->mutex);
^1da177e4c3f415 Linus Torvalds    2005-04-16  492  	}
00a7d39898c8010 Linus Torvalds    2025-03-06  493  	if (pipe_is_empty(pipe))
0ddad21d3e99c74 Linus Torvalds    2019-12-09  494  		wake_next_reader = false;
f7f4665dc520fd8 Breno Leitao      2026-07-20  495  	/* Consumed buffers may have refilled the pool; trim it and unlock. */
f7f4665dc520fd8 Breno Leitao      2026-07-20  496  	anon_pipe_trim_and_unlock(pipe);
341b446bc5aa36d Ingo Molnar       2006-04-11  497  
aaec5a95d596155 Oleg Nesterov     2025-01-02  498  	if (wake_writer)
0ddad21d3e99c74 Linus Torvalds    2019-12-09  499  		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
0ddad21d3e99c74 Linus Torvalds    2019-12-09  500  	if (wake_next_reader)
0ddad21d3e99c74 Linus Torvalds    2019-12-09  501  		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
fe67f4dd8daa252 Linus Torvalds    2021-08-24  502  	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
f017b0a4951fac8 Oleg Nesterov     2025-02-05  503  	return ret;
f017b0a4951fac8 Oleg Nesterov     2025-02-05  504  }
f017b0a4951fac8 Oleg Nesterov     2025-02-05  505  

:::::: The code at line 381 was first introduced by commit
:::::: 85f273a6a1e492afa7309fd23fcd8cb870085f56 fs/pipe: Convert to lockdep_cmp_fn

:::::: TO: Kent Overstreet <kent.overstreet@linux.dev>
:::::: CC: Christian Brauner <brauner@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
