Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347756;
	b=2N5kaNus2tSZGBFbOmO1zj2k2c2zREz6IMYFdZcmMXroSX2pLOpPOxSH2RHILzsSI1CO
	 SJU21iHmlL05CeHVn3tqUmfJxeCnGP9sPDXuY8jsW+MP3t71PJzoLgXEWQJ1XSWxNwMly
	 6hDSY1lNoLZ1QHmsAtP8LSFwo3Zy1Fzd5OCRUusHrsY+d/rWRqRgzZg90pW0TLlLxvN5x
	 uoIZ3GZupLNPytcQoP6mEWT4YW7edN4zy9UHbAWNuqsbkmlRxbO2yC44OkM2zd6Wko7rm
	 MeWMeGKk3IcPTNM2Rxx61Ihp5wiK3n3mHygi3+PTHenGv76jZSs4NTUTYOBFUFDucHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LEgPsIff1pe+ZlkSgvGSKtdAq9V9nMWvrL0w8X66PHE=;
	b=XPL7rn2b9xAbsn3Qr/r99POgRyepcYbUbWQG4DK8hpIoFv5btqZ0zMRb6NrdDNJFeT5h
	 2rVLuRU8jpv1Guq26BFo00XDuaTF0o+oxy9sAYBpDH48Td6RNcLbH+xwFa7LlZD3C6tIk
	 aaKvmFD8TRXtthTt8xkhKCei6FOtBbQyewsNxxh94Qr/Ksu0xJbuv6OPnpzuSOcKZvysp
	 TXQdwrctvZSKhOUpPJj13cxgzBnqWuqhkljRiGZ7TF8X+qci6+/IKUBV6RQus2xvX3xr5
	 4CcnBbktXRzgYHglCSL6dhf6CZL1wdvpEVYnjHqYwjsDwO98E28akLmnOoc8XlLA/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHT888Dj;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D681606A326
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 15:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D681606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHT888Dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347756; x=1828883756;
  h=date:from:to:cc:subject:message-id;
  bh=LEgPsIff1pe+ZlkSgvGSKtdAq9V9nMWvrL0w8X66PHE=;
  b=YHT888DjsyT70QveOxfdSzZQetPeHFnFy3Z0tWmSFucWyEOWiqmog25m
   t3Hui9qntGKVJrymXgapLy3gMBt9OuZ4xweijNqsZ1347aX6PyOq2kLM8
   Bq3Tb2/jAsr11M75apqOjUb2GsHpWcmE69XSpsJUOdeqAY/GxXmWL0Avf
   HO/wbIeEK4+q9kqApMc+g5binXI2sbHwj1nMeMdPxdSWv06+3sVGgKjJ0
   ONnEmfXKa23WUuBse96AObLXdBUUoKDJkT9D6ndC/aHlh/pK7JDPTXsrr
   anFOoDnRqXpqxuEUaKooQeaZROPS2ekvH9nt0di1xegx1zPUlfaTjr5cQ
   A==;
X-CSE-ConnectionGUID: KHQityGPTwGs/hnY5VOcMQ==
X-CSE-MsgGUID: mbsbuqkJRxKeWIYbvf5uMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6419505"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6419505"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:15:55 -0800
X-CSE-ConnectionGUID: NJZv7Pa+TjK6sjzcB3foXA==
X-CSE-MsgGUID: PnLN2oFXQLSi9VXgm6jKbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16827993"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 07:15:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdUFr-000000003KL-2jfO;
	Tue, 15 Dec 2026 15:15:51 +0000
Date: Tue, 15 Dec 2026 16:14:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [brauner-github:pr/4 42/55] fs/pipe.c:1062 anon_pipe_read()
 warn: sleeping in atomic context
Message-ID: <20261215160507.aiZwrSPy-lkp@intel.com>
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
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christian Brauner <brauner@kernel.org>

tree:   https://github.com/brauner/linux.git pr/4
head:   19fbda961aba6e896c064cad84d6a73afe824f2b
commit: 1140ea4ddc5d026143e01c496d85c7f119cff344 [42/55] pipe: turn the pipe lock into a spinlock
:::::: branch date: 21 hours ago
:::::: commit date: 21 hours ago
config: openrisc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215160507.aiZwrSPy-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215160507.aiZwrSPy-lkp@intel.com/

smatch warnings:
fs/pipe.c:1062 anon_pipe_read() warn: sleeping in atomic context

vim +1062 fs/pipe.c

e7d553d69cf63a David Howells     2020-01-14   981  
8773e5c5359396 Christian Brauner 2026-12-09   982  		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
ba0822021c3c5a K Prateek Nayak   2025-03-07   983  			struct pipe_buffer *buf = pipe_buf(pipe, tail);
^1da177e4c3f41 Linus Torvalds    2005-04-16   984  			size_t chars = buf->len;
29002a952e6cc4 Christian Brauner 2026-12-09   985  			size_t written = 0;
637b58c2887e5e Al Viro           2014-02-03   986  			int error;
^1da177e4c3f41 Linus Torvalds    2005-04-16   987  
29002a952e6cc4 Christian Brauner 2026-12-09   988  			if (chars > rd.total_len) {
8cfba76383e902 David Howells     2020-01-14   989  				if (buf->flags & PIPE_BUF_FLAG_WHOLE) {
29002a952e6cc4 Christian Brauner 2026-12-09   990  					if (rd.ret == 0)
29002a952e6cc4 Christian Brauner 2026-12-09   991  						rd.ret = -ENOBUFS;
8cfba76383e902 David Howells     2020-01-14   992  					break;
8cfba76383e902 David Howells     2020-01-14   993  				}
29002a952e6cc4 Christian Brauner 2026-12-09   994  				chars = rd.total_len;
8cfba76383e902 David Howells     2020-01-14   995  			}
^1da177e4c3f41 Linus Torvalds    2005-04-16   996  
29002a952e6cc4 Christian Brauner 2026-12-09   997  			/*
741f57d87363d2 Christian Brauner 2026-12-11   998  			 * No page faults and no waiting for the buffer to be
c1045e97356bda Christian Brauner 2026-12-14   999  			 * confirmed with the pipe locked, and no more than
c1045e97356bda Christian Brauner 2026-12-14  1000  			 * PIPE_HOLD_BYTES. Memory that needed a page fault
c1045e97356bda Christian Brauner 2026-12-14  1001  			 * once likely needs more: don't even try.
29002a952e6cc4 Christian Brauner 2026-12-09  1002  			 */
c1045e97356bda Christian Brauner 2026-12-14  1003  			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
741f57d87363d2 Christian Brauner 2026-12-11  1004  				   !pipe_buf_try_confirm(pipe, buf))) {
29002a952e6cc4 Christian Brauner 2026-12-09  1005  				pagefault_disable();
29002a952e6cc4 Christian Brauner 2026-12-09  1006  				written = copy_page_to_iter(buf->page,
29002a952e6cc4 Christian Brauner 2026-12-09  1007  							    buf->offset,
29002a952e6cc4 Christian Brauner 2026-12-09  1008  							    chars, to);
29002a952e6cc4 Christian Brauner 2026-12-09  1009  				pagefault_enable();
29002a952e6cc4 Christian Brauner 2026-12-09  1010  			}
637b58c2887e5e Al Viro           2014-02-03  1011  			if (unlikely(written < chars)) {
29002a952e6cc4 Christian Brauner 2026-12-09  1012  				/* This buffer and more without the pipe lock. */
29002a952e6cc4 Christian Brauner 2026-12-09  1013  				iov_iter_revert(to, written);
741f57d87363d2 Christian Brauner 2026-12-11  1014  				error = anon_pipe_read_unlocked(&rd);
29002a952e6cc4 Christian Brauner 2026-12-09  1015  				if (error) {
29002a952e6cc4 Christian Brauner 2026-12-09  1016  					if (!rd.ret)
29002a952e6cc4 Christian Brauner 2026-12-09  1017  						rd.ret = error;
^1da177e4c3f41 Linus Torvalds    2005-04-16  1018  					break;
^1da177e4c3f41 Linus Torvalds    2005-04-16  1019  				}
29002a952e6cc4 Christian Brauner 2026-12-09  1020  				/* More to do? The pipe may look different now. */
29002a952e6cc4 Christian Brauner 2026-12-09  1021  				if (!rd.total_len)
29002a952e6cc4 Christian Brauner 2026-12-09  1022  					break;
29002a952e6cc4 Christian Brauner 2026-12-09  1023  				/* Read ->head with a barrier vs post_one_notification() */
29002a952e6cc4 Christian Brauner 2026-12-09  1024  				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
29002a952e6cc4 Christian Brauner 2026-12-09  1025  					break;
29002a952e6cc4 Christian Brauner 2026-12-09  1026  				continue;
aaec5a95d59615 Oleg Nesterov     2025-01-02  1027  			}
29002a952e6cc4 Christian Brauner 2026-12-09  1028  			tail = anon_pipe_consume(&rd, buf, head, tail, chars);
29002a952e6cc4 Christian Brauner 2026-12-09  1029  			if (!rd.total_len)
^1da177e4c3f41 Linus Torvalds    2005-04-16  1030  				break;	/* common path: read succeeded */
8cefc107ca54c8 David Howells     2019-11-15  1031  			if (!pipe_empty(head, tail))	/* More to do? */
^1da177e4c3f41 Linus Torvalds    2005-04-16  1032  				continue;
8cefc107ca54c8 David Howells     2019-11-15  1033  		}
8cefc107ca54c8 David Howells     2019-11-15  1034  
dfab9a2db41eb5 Christian Brauner 2026-12-09  1035  		/* An empty pipe has no claimed buffers: EOF without writers. */
dfab9a2db41eb5 Christian Brauner 2026-12-09  1036  		if (pipe_is_empty(pipe) && !pipe->writers)
^1da177e4c3f41 Linus Torvalds    2005-04-16  1037  			break;
29002a952e6cc4 Christian Brauner 2026-12-09  1038  		if (rd.ret)
^1da177e4c3f41 Linus Torvalds    2005-04-16  1039  			break;
c04fe8e32f907e Jens Axboe        2023-05-09  1040  		if ((filp->f_flags & O_NONBLOCK) ||
c04fe8e32f907e Jens Axboe        2023-05-09  1041  		    (iocb->ki_flags & IOCB_NOWAIT)) {
29002a952e6cc4 Christian Brauner 2026-12-09  1042  			rd.ret = -EAGAIN;
^1da177e4c3f41 Linus Torvalds    2005-04-16  1043  			break;
^1da177e4c3f41 Linus Torvalds    2005-04-16  1044  		}
8773e5c5359396 Christian Brauner 2026-12-09  1045  		/* In line for a claimed tail. A signal restarts the read. */
dfab9a2db41eb5 Christian Brauner 2026-12-09  1046  		if (pipe->claimed && !pipe_is_empty(pipe)) {
29002a952e6cc4 Christian Brauner 2026-12-09  1047  			rd.ret = pipe_wait_unclaimed(pipe, false);
29002a952e6cc4 Christian Brauner 2026-12-09  1048  			if (rd.ret)
29002a952e6cc4 Christian Brauner 2026-12-09  1049  				return rd.ret;
29002a952e6cc4 Christian Brauner 2026-12-09  1050  			rd.wake_next_reader = true;
8773e5c5359396 Christian Brauner 2026-12-09  1051  			continue;
8773e5c5359396 Christian Brauner 2026-12-09  1052  		}
542d0bb53bd67b Christian Brauner 2026-12-09  1053  		__pipe_unlock(pipe);
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1054  		/*
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1055  		 * We only get here if we didn't actually read anything.
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1056  		 *
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1057  		 * But because we didn't read anything, at this point we can
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1058  		 * just return directly with -ERESTARTSYS if we're interrupted,
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1059  		 * since we've done any required wakeups and there's no need
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1060  		 * to mark anything accessed. And we've dropped the lock.
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1061  		 */
0ddad21d3e99c7 Linus Torvalds    2019-12-09 @1062  		if (wait_event_interruptible_exclusive(pipe->rd_wait, pipe_readable(pipe)) < 0)
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1063  			return -ERESTARTSYS;
d1c6a2aa02af09 Linus Torvalds    2019-12-11  1064  
29002a952e6cc4 Christian Brauner 2026-12-09  1065  		rd.wake_next_reader = true;
1140ea4ddc5d02 Christian Brauner 2026-12-14  1066  		spin_lock(&pipe->lock);
^1da177e4c3f41 Linus Torvalds    2005-04-16  1067  	}
4eef07225bb508 Christian Brauner 2026-12-09  1068  	if (!pipe_has_data(pipe))
29002a952e6cc4 Christian Brauner 2026-12-09  1069  		rd.wake_next_reader = false;
f7f4665dc520fd Breno Leitao      2026-07-20  1070  	/* Consumed buffers may have refilled the pool; trim it and unlock. */
f7f4665dc520fd Breno Leitao      2026-07-20  1071  	anon_pipe_trim_and_unlock(pipe);
341b446bc5aa36 Ingo Molnar       2006-04-11  1072  
29002a952e6cc4 Christian Brauner 2026-12-09  1073  	if (rd.wake_writer)
0ddad21d3e99c7 Linus Torvalds    2019-12-09  1074  		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
29002a952e6cc4 Christian Brauner 2026-12-09  1075  	if (rd.wake_next_reader)
0ddad21d3e99c7 Linus Torvalds    2019-12-09  1076  		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
fe67f4dd8daa25 Linus Torvalds    2021-08-24  1077  	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
29002a952e6cc4 Christian Brauner 2026-12-09  1078  	return rd.ret;
f017b0a4951fac Oleg Nesterov     2025-02-05  1079  }
f017b0a4951fac Oleg Nesterov     2025-02-05  1080  

:::::: The code at line 1062 was first introduced by commit
:::::: 0ddad21d3e99c743a3aa473121dc5561679e26bb pipe: use exclusive waits when reading or writing

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
