Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834320;
	b=kA7p/dZMV80cMzwIdqHTe8gr1QTtDjI6WXN6XpR+L4ClDgbSCP8kGkIW8g/sFj/l1IsI
	 RnkEySJoGeU6Aw5a/ppjA7Z6gy8Fjy6PnwZJxlnDI4+GU5ph9/JaNbHv7lLXpX8eOvm4m
	 +5qiJqhlF0rYEk44h4PAqc3WPIZN7AYNtOnlMy2hgyYGXLVn/6jHTzVqMSeykHzxhc1Cy
	 tKvWtfYP2cVwU81U8YrVn4jyMqDMaHvZQUH0l6AwJXZLqnmy7aYk8LFNzqAy2eNnklpok
	 rrClEPpFGY09N+/wePhSvDVOuxwGpDcdYaTw5TI2QKhdnL+YaXM7ZFSjp5fYUsY87vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834320;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=LYr+CaxgRt/Gp5lUYzgc6kUtYxLT1KEcY47VtUCkz7E=;
	b=GCIjP+zpLUvfDaen2iFDdMq1gLPsSvPhCZTnCYBDOyCQ8EcnWkbqzhoipM9BUnEnu32q
	 HXN9BhYavo4TjLP1EucLn2EcU8+0N9R7CgePTjN5NuFzLCvZ9ASY+npwju/2THF7xvMdA
	 Lpa396Vlvxq0L6mX9QMP7lVWx5eKZ2TQE8QF0iuIu/hyYrJdf8H8cCsiefbdcTNWRNy1C
	 lBucEMPphRV22JK21CyrDjwHWUay3ukTsEstyi0ayNSbRVskzKlHH90QNFWyrAVCgdLBr
	 XeNPpDU01lWuNG8OTnJ0D6NjNIbIUw9eK6/O3ULnzaZFlNKlOuwqdmOCc2NUNUIfLzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EG6aW6yc;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBD6606A333
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 06:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBD6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EG6aW6yc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797834318; x=1829370318;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=LYr+CaxgRt/Gp5lUYzgc6kUtYxLT1KEcY47VtUCkz7E=;
  b=EG6aW6ycVShPxIx8+oT/jMFjy2IVuX6VlyHws0ufOX+XAE3+iTZs5gAk
   7mJ+2h0nx/JeBo0xkJTPCrooIChd7DbOEfx49OIiaw2VpGrlc3A8EGsGl
   9Q3UrX/+Z8YANfs4AmdgCMJuvN0wqiISGywdxsOEn+YqysgpKymdONJuu
   jkZdjKo6wCsO+WGwDOvrMev2GHsDy0xpp+I9F3DsqAO4VoEvefakgENIO
   MA/EbfL9DPaKPmz15AdU327gOej+kS7S6/mhDwtn2SmBud5fy70vFkFh3
   lbjGuZT7E/1K/B5NuH9YdY+dntm00dP2Oja9ygPT6Z4JlJ/2CSM1sFMsf
   g==;
X-CSE-ConnectionGUID: hHzK1jLiRLG0VwrmED8szw==
X-CSE-MsgGUID: ezKDgnJeSNWARfWw0DnzpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6791562"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6791562"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:25:09 -0800
X-CSE-ConnectionGUID: y4MWqWjYS++RlXwP9ajLWA==
X-CSE-MsgGUID: FnDe/x06QaykBz1iXaLYCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20595246"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 20 Dec 2026 22:25:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfWpP-000000000L1-2dBl;
	Mon, 21 Dec 2026 06:24:59 +0000
Date: Mon, 21 Dec 2026 07:24:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] afs: avoid 16-bit wrap of op->nr_iterations in
 afs_select_fileserver()
Message-ID: <20261221071748.JaUyzaLu-lkp@intel.com>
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
In-Reply-To: <b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry@gmail.com>
References: <b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry@gmail.com>
TO: Zong Cao <zong.carry@gmail.com>
TO: David Howells <dhowells@redhat.com>
TO: Marc Dionne <marc.dionne@auristor.com>
CC: Steven Rostedt <rostedt@goodmis.org>
CC: Masami Hiramatsu <mhiramat@kernel.org>
CC: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
CC: linux-afs@lists.infradead.org
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-trace-kernel@vger.kernel.org
CC: Zong Cao <zong.carry@gmail.com>

Hi Zong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d748d741920fe3c6946aab70277cdab78736cf70]

url:    https://github.com/intel-lab-lkp/linux/commits/Zong-Cao/afs-avoid-16-bit-wrap-of-op-nr_iterations-in-afs_select_fileserver/20261220-004011
base:   d748d741920fe3c6946aab70277cdab78736cf70
patch link:    https://lore.kernel.org/r/b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry%40gmail.com
patch subject: [PATCH 1/2] afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arc-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221071748.JaUyzaLu-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221071748.JaUyzaLu-lkp@intel.com/

smatch warnings:
fs/afs/rotate.c:544 afs_select_fileserver() error: we previously assumed 'op->server_list' could be null (see line 176)

vim +544 fs/afs/rotate.c

d2ddc776a4581d9 David Howells       2017-11-02  147  
d2ddc776a4581d9 David Howells       2017-11-02  148  /*
d2ddc776a4581d9 David Howells       2017-11-02  149   * Select the fileserver to use.  May be called multiple times to rotate
d2ddc776a4581d9 David Howells       2017-11-02  150   * through the fileservers.
d2ddc776a4581d9 David Howells       2017-11-02  151   */
a310082f6d0afe2 David Howells       2020-03-20  152  bool afs_select_fileserver(struct afs_operation *op)
d2ddc776a4581d9 David Howells       2017-11-02  153  {
f49b594df3ebca5 David Howells       2023-10-31  154  	struct afs_addr_list *alist;
d2ddc776a4581d9 David Howells       2017-11-02  155  	struct afs_server *server;
e49c7b2f6de7ff8 David Howells       2020-04-10  156  	struct afs_vnode *vnode = op->file[0].vnode;
f49b594df3ebca5 David Howells       2023-10-31  157  	unsigned long set, failed;
aa453becce5d1ae David Howells       2023-10-25  158  	s32 abort_code = op->call_abort_code;
495f2ae9e3552c3 David Howells       2023-10-18  159  	int best_prio = 0;
495f2ae9e3552c3 David Howells       2023-10-18  160  	int error = op->call_error, addr_index, i, j;
d2ddc776a4581d9 David Howells       2017-11-02  161  
075171fd22be33a David Howells       2023-10-20  162  	op->nr_iterations++;
075171fd22be33a David Howells       2023-10-20  163  
98f9fda2057ba34 David Howells       2023-10-20  164  	_enter("OP=%x+%x,%llx,%u{%lx},%u{%lx},%d,%d",
075171fd22be33a David Howells       2023-10-20  165  	       op->debug_id, op->nr_iterations, op->volume->vid,
98f9fda2057ba34 David Howells       2023-10-20  166  	       op->server_index, op->untried_servers,
98f9fda2057ba34 David Howells       2023-10-20  167  	       op->addr_index, op->addr_tried,
aa453becce5d1ae David Howells       2023-10-25  168  	       error, abort_code);
d2ddc776a4581d9 David Howells       2017-11-02  169  
a310082f6d0afe2 David Howells       2020-03-20  170  	if (op->flags & AFS_OPERATION_STOP) {
495f2ae9e3552c3 David Howells       2023-10-18  171  		trace_afs_rotate(op, afs_rotate_trace_stopped, 0);
d2ddc776a4581d9 David Howells       2017-11-02  172  		_leave(" = f [stopped]");
d2ddc776a4581d9 David Howells       2017-11-02  173  		return false;
d2ddc776a4581d9 David Howells       2017-11-02  174  	}
d2ddc776a4581d9 David Howells       2017-11-02  175  
cade1fc89aae5ad Zong Cao            2026-12-20  176  	if (!op->server_list)
075171fd22be33a David Howells       2023-10-20  177  		goto start;
744bcd713a4eabb David Howells       2018-10-20  178  
495f2ae9e3552c3 David Howells       2023-10-18  179  	WRITE_ONCE(op->estate->addresses->addrs[op->addr_index].last_error, error);
495f2ae9e3552c3 David Howells       2023-10-18  180  	trace_afs_rotate(op, afs_rotate_trace_iter, op->call_error);
af9a5b4930dfafb David Howells       2023-10-27  181  
d2ddc776a4581d9 David Howells       2017-11-02  182  	/* Evaluate the result of the previous operation, if there was one. */
aa453becce5d1ae David Howells       2023-10-25  183  	switch (op->call_error) {
d2ddc776a4581d9 David Howells       2017-11-02  184  	case 0:
28f4c58045ede40 David Howells       2023-11-09  185  		clear_bit(AFS_SE_VOLUME_OFFLINE,
28f4c58045ede40 David Howells       2023-11-09  186  			  &op->server_list->servers[op->server_index].flags);
28f4c58045ede40 David Howells       2023-11-09  187  		clear_bit(AFS_SE_VOLUME_BUSY,
28f4c58045ede40 David Howells       2023-11-09  188  			  &op->server_list->servers[op->server_index].flags);
aa453becce5d1ae David Howells       2023-10-25  189  		op->cumul_error.responded = true;
453924de6212ac1 David Howells       2023-11-08  190  
453924de6212ac1 David Howells       2023-11-08  191  		/* We succeeded, but we may need to redo the op from another
453924de6212ac1 David Howells       2023-11-08  192  		 * server if we're looking at a set of RO volumes where some of
453924de6212ac1 David Howells       2023-11-08  193  		 * the servers have not yet been brought up to date lest we
453924de6212ac1 David Howells       2023-11-08  194  		 * regress the data.  We only switch to the new version once
453924de6212ac1 David Howells       2023-11-08  195  		 * >=50% of the servers are updated.
453924de6212ac1 David Howells       2023-11-08  196  		 */
453924de6212ac1 David Howells       2023-11-08  197  		error = afs_update_volume_state(op);
453924de6212ac1 David Howells       2023-11-08  198  		if (error != 0) {
453924de6212ac1 David Howells       2023-11-08  199  			if (error == 1) {
453924de6212ac1 David Howells       2023-11-08  200  				afs_sleep_and_retry(op);
453924de6212ac1 David Howells       2023-11-08  201  				goto restart_from_beginning;
453924de6212ac1 David Howells       2023-11-08  202  			}
453924de6212ac1 David Howells       2023-11-08  203  			afs_op_set_error(op, error);
453924de6212ac1 David Howells       2023-11-08  204  			goto failed;
453924de6212ac1 David Howells       2023-11-08  205  		}
aa453becce5d1ae David Howells       2023-10-25  206  		fallthrough;
d2ddc776a4581d9 David Howells       2017-11-02  207  	default:
d2ddc776a4581d9 David Howells       2017-11-02  208  		/* Success or local failure.  Stop. */
2de5599f63babb4 David Howells       2023-10-26  209  		afs_op_set_error(op, error);
a310082f6d0afe2 David Howells       2020-03-20  210  		op->flags |= AFS_OPERATION_STOP;
495f2ae9e3552c3 David Howells       2023-10-18  211  		trace_afs_rotate(op, afs_rotate_trace_stop, error);
e7f680f45bd1deb David Howells       2018-10-20  212  		_leave(" = f [okay/local %d]", error);
d2ddc776a4581d9 David Howells       2017-11-02  213  		return false;
d2ddc776a4581d9 David Howells       2017-11-02  214  
d2ddc776a4581d9 David Howells       2017-11-02  215  	case -ECONNABORTED:
d2ddc776a4581d9 David Howells       2017-11-02  216  		/* The far side rejected the operation on some grounds.  This
d2ddc776a4581d9 David Howells       2017-11-02  217  		 * might involve the server being busy or the volume having been moved.
fe245c8fcdac339 David Howells       2023-10-18  218  		 *
fe245c8fcdac339 David Howells       2023-10-18  219  		 * Note that various V* errors should not be sent to a cache manager
fe245c8fcdac339 David Howells       2023-10-18  220  		 * by a fileserver as they should be translated to more modern UAE*
fe245c8fcdac339 David Howells       2023-10-18  221  		 * errors instead.  IBM AFS and OpenAFS fileservers, however, do leak
fe245c8fcdac339 David Howells       2023-10-18  222  		 * these abort codes.
d2ddc776a4581d9 David Howells       2017-11-02  223  		 */
495f2ae9e3552c3 David Howells       2023-10-18  224  		trace_afs_rotate(op, afs_rotate_trace_aborted, abort_code);
aa453becce5d1ae David Howells       2023-10-25  225  		op->cumul_error.responded = true;
aa453becce5d1ae David Howells       2023-10-25  226  		switch (abort_code) {
d2ddc776a4581d9 David Howells       2017-11-02  227  		case VNOVOL:
d2ddc776a4581d9 David Howells       2017-11-02  228  			/* This fileserver doesn't know about the volume.
d2ddc776a4581d9 David Howells       2017-11-02  229  			 * - May indicate that the VL is wrong - retry once and compare
d2ddc776a4581d9 David Howells       2017-11-02  230  			 *   the results.
d2ddc776a4581d9 David Howells       2017-11-02  231  			 * - May indicate that the fileserver couldn't attach to the vol.
fe245c8fcdac339 David Howells       2023-10-18  232  			 * - The volume might have been temporarily removed so that it can
fe245c8fcdac339 David Howells       2023-10-18  233  			 *   be replaced by a volume restore.  "vos" might have ended one
fe245c8fcdac339 David Howells       2023-10-18  234  			 *   transaction and has yet to create the next.
fe245c8fcdac339 David Howells       2023-10-18  235  			 * - The volume might not be blessed or might not be in-service
fe245c8fcdac339 David Howells       2023-10-18  236  			 *   (administrative action).
d2ddc776a4581d9 David Howells       2017-11-02  237  			 */
a310082f6d0afe2 David Howells       2020-03-20  238  			if (op->flags & AFS_OPERATION_VNOVOL) {
aa453becce5d1ae David Howells       2023-10-25  239  				afs_op_accumulate_error(op, -EREMOTEIO, abort_code);
3d9fa91161387ee David Howells       2018-05-11  240  				goto next_server;
d2ddc776a4581d9 David Howells       2017-11-02  241  			}
d2ddc776a4581d9 David Howells       2017-11-02  242  
e49c7b2f6de7ff8 David Howells       2020-04-10  243  			write_lock(&op->volume->servers_lock);
905b86156423de4 David Howells       2023-10-26  244  			op->server_list->vnovol_mask |= 1 << op->server_index;
e49c7b2f6de7ff8 David Howells       2020-04-10  245  			write_unlock(&op->volume->servers_lock);
d2ddc776a4581d9 David Howells       2017-11-02  246  
e49c7b2f6de7ff8 David Howells       2020-04-10  247  			set_bit(AFS_VOLUME_NEEDS_UPDATE, &op->volume->flags);
e49c7b2f6de7ff8 David Howells       2020-04-10  248  			error = afs_check_volume_status(op->volume, op);
2de5599f63babb4 David Howells       2023-10-26  249  			if (error < 0) {
2de5599f63babb4 David Howells       2023-10-26  250  				afs_op_set_error(op, error);
2de5599f63babb4 David Howells       2023-10-26  251  				goto failed;
2de5599f63babb4 David Howells       2023-10-26  252  			}
d2ddc776a4581d9 David Howells       2017-11-02  253  
e49c7b2f6de7ff8 David Howells       2020-04-10  254  			if (test_bit(AFS_VOLUME_DELETED, &op->volume->flags)) {
2de5599f63babb4 David Howells       2023-10-26  255  				afs_op_set_error(op, -ENOMEDIUM);
d2ddc776a4581d9 David Howells       2017-11-02  256  				goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  257  			}
d2ddc776a4581d9 David Howells       2017-11-02  258  
d2ddc776a4581d9 David Howells       2017-11-02  259  			/* If the server list didn't change, then assume that
d2ddc776a4581d9 David Howells       2017-11-02  260  			 * it's the fileserver having trouble.
d2ddc776a4581d9 David Howells       2017-11-02  261  			 */
8a070a964877c71 David Howells       2020-04-25  262  			if (rcu_access_pointer(op->volume->servers) == op->server_list) {
aa453becce5d1ae David Howells       2023-10-25  263  				afs_op_accumulate_error(op, -EREMOTEIO, abort_code);
3d9fa91161387ee David Howells       2018-05-11  264  				goto next_server;
d2ddc776a4581d9 David Howells       2017-11-02  265  			}
d2ddc776a4581d9 David Howells       2017-11-02  266  
d2ddc776a4581d9 David Howells       2017-11-02  267  			/* Try again */
a310082f6d0afe2 David Howells       2020-03-20  268  			op->flags |= AFS_OPERATION_VNOVOL;
d2ddc776a4581d9 David Howells       2017-11-02  269  			_leave(" = t [vnovol]");
d2ddc776a4581d9 David Howells       2017-11-02  270  			return true;
d2ddc776a4581d9 David Howells       2017-11-02  271  
d2ddc776a4581d9 David Howells       2017-11-02  272  		case VVOLEXISTS:
d2ddc776a4581d9 David Howells       2017-11-02  273  		case VONLINE:
fe245c8fcdac339 David Howells       2023-10-18  274  			/* These should not be returned from the fileserver. */
fe245c8fcdac339 David Howells       2023-10-18  275  			pr_warn("Fileserver returned unexpected abort %d\n",
aa453becce5d1ae David Howells       2023-10-25  276  				abort_code);
aa453becce5d1ae David Howells       2023-10-25  277  			afs_op_accumulate_error(op, -EREMOTEIO, abort_code);
d2ddc776a4581d9 David Howells       2017-11-02  278  			goto next_server;
d2ddc776a4581d9 David Howells       2017-11-02  279  
fe245c8fcdac339 David Howells       2023-10-18  280  		case VNOSERVICE:
fe245c8fcdac339 David Howells       2023-10-18  281  			/* Prior to AFS 3.2 VNOSERVICE was returned from the fileserver
fe245c8fcdac339 David Howells       2023-10-18  282  			 * if the volume was neither in-service nor administratively
fe245c8fcdac339 David Howells       2023-10-18  283  			 * blessed.  All usage was replaced by VNOVOL because AFS 3.1 and
fe245c8fcdac339 David Howells       2023-10-18  284  			 * earlier cache managers did not handle VNOSERVICE and assumed
fe245c8fcdac339 David Howells       2023-10-18  285  			 * it was the client OSes errno 105.
fe245c8fcdac339 David Howells       2023-10-18  286  			 *
fe245c8fcdac339 David Howells       2023-10-18  287  			 * Starting with OpenAFS 1.4.8 VNOSERVICE was repurposed as the
fe245c8fcdac339 David Howells       2023-10-18  288  			 * fileserver idle dead time error which was sent in place of
fe245c8fcdac339 David Howells       2023-10-18  289  			 * RX_CALL_TIMEOUT (-3).  The error was intended to be sent if the
fe245c8fcdac339 David Howells       2023-10-18  290  			 * fileserver took too long to send a reply to the client.
fe245c8fcdac339 David Howells       2023-10-18  291  			 * RX_CALL_TIMEOUT would have caused the cache manager to mark the
fe245c8fcdac339 David Howells       2023-10-18  292  			 * server down whereas VNOSERVICE since AFS 3.2 would cause cache
fe245c8fcdac339 David Howells       2023-10-18  293  			 * manager to temporarily (up to 15 minutes) mark the volume
fe245c8fcdac339 David Howells       2023-10-18  294  			 * instance as unusable.
fe245c8fcdac339 David Howells       2023-10-18  295  			 *
fe245c8fcdac339 David Howells       2023-10-18  296  			 * The idle dead logic resulted in cache inconsistency since a
fe245c8fcdac339 David Howells       2023-10-18  297  			 * state changing call that the cache manager assumed was dead
fe245c8fcdac339 David Howells       2023-10-18  298  			 * could still be processed to completion by the fileserver.  This
fe245c8fcdac339 David Howells       2023-10-18  299  			 * logic was removed in OpenAFS 1.8.0 and VNOSERVICE is no longer
fe245c8fcdac339 David Howells       2023-10-18  300  			 * returned.  However, many 1.4.8 through 1.6.24 fileservers are
fe245c8fcdac339 David Howells       2023-10-18  301  			 * still in existence.
fe245c8fcdac339 David Howells       2023-10-18  302  			 *
fe245c8fcdac339 David Howells       2023-10-18  303  			 * AuriStorFS fileservers have never returned VNOSERVICE.
fe245c8fcdac339 David Howells       2023-10-18  304  			 *
fe245c8fcdac339 David Howells       2023-10-18  305  			 * VNOSERVICE should be treated as an alias for RX_CALL_TIMEOUT.
fe245c8fcdac339 David Howells       2023-10-18  306  			 */
fe245c8fcdac339 David Howells       2023-10-18  307  		case RX_CALL_TIMEOUT:
aa453becce5d1ae David Howells       2023-10-25  308  			afs_op_accumulate_error(op, -ETIMEDOUT, abort_code);
fe245c8fcdac339 David Howells       2023-10-18  309  			goto next_server;
fe245c8fcdac339 David Howells       2023-10-18  310  
fe245c8fcdac339 David Howells       2023-10-18  311  		case VSALVAGING: /* This error should not be leaked to cache managers
fe245c8fcdac339 David Howells       2023-10-18  312  				  * but is from OpenAFS demand attach fileservers.
fe245c8fcdac339 David Howells       2023-10-18  313  				  * It should be treated as an alias for VOFFLINE.
fe245c8fcdac339 David Howells       2023-10-18  314  				  */
fe245c8fcdac339 David Howells       2023-10-18  315  		case VSALVAGE: /* VSALVAGE should be treated as a synonym of VOFFLINE */
d2ddc776a4581d9 David Howells       2017-11-02  316  		case VOFFLINE:
fe245c8fcdac339 David Howells       2023-10-18  317  			/* The volume is in use by the volserver or another volume utility
fe245c8fcdac339 David Howells       2023-10-18  318  			 * for an operation that might alter the contents.  The volume is
fe245c8fcdac339 David Howells       2023-10-18  319  			 * expected to come back but it might take a long time (could be
fe245c8fcdac339 David Howells       2023-10-18  320  			 * days).
fe245c8fcdac339 David Howells       2023-10-18  321  			 */
28f4c58045ede40 David Howells       2023-11-09  322  			if (!test_and_set_bit(AFS_SE_VOLUME_OFFLINE,
28f4c58045ede40 David Howells       2023-11-09  323  					      &op->server_list->servers[op->server_index].flags)) {
28f4c58045ede40 David Howells       2023-11-09  324  				afs_busy(op, abort_code);
28f4c58045ede40 David Howells       2023-11-09  325  				clear_bit(AFS_SE_VOLUME_BUSY,
28f4c58045ede40 David Howells       2023-11-09  326  					  &op->server_list->servers[op->server_index].flags);
d2ddc776a4581d9 David Howells       2017-11-02  327  			}
a310082f6d0afe2 David Howells       2020-03-20  328  			if (op->flags & AFS_OPERATION_NO_VSLEEP) {
2de5599f63babb4 David Howells       2023-10-26  329  				afs_op_set_error(op, -EADV);
d2ddc776a4581d9 David Howells       2017-11-02  330  				goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  331  			}
d2ddc776a4581d9 David Howells       2017-11-02  332  			goto busy;
d2ddc776a4581d9 David Howells       2017-11-02  333  
fe245c8fcdac339 David Howells       2023-10-18  334  		case VRESTARTING: /* The fileserver is either shutting down or starting up. */
d2ddc776a4581d9 David Howells       2017-11-02  335  		case VBUSY:
fe245c8fcdac339 David Howells       2023-10-18  336  			/* The volume is in use by the volserver or another volume
fe245c8fcdac339 David Howells       2023-10-18  337  			 * utility for an operation that is not expected to alter the
fe245c8fcdac339 David Howells       2023-10-18  338  			 * contents of the volume.  VBUSY does not need to be returned
fe245c8fcdac339 David Howells       2023-10-18  339  			 * for a ROVOL or BACKVOL bound to an ITBusy volserver
fe245c8fcdac339 David Howells       2023-10-18  340  			 * transaction.  The fileserver is permitted to continue serving
fe245c8fcdac339 David Howells       2023-10-18  341  			 * content from ROVOLs and BACKVOLs during an ITBusy transaction
fe245c8fcdac339 David Howells       2023-10-18  342  			 * because the content will not change.  However, many fileserver
fe245c8fcdac339 David Howells       2023-10-18  343  			 * releases do return VBUSY for ROVOL and BACKVOL instances under
fe245c8fcdac339 David Howells       2023-10-18  344  			 * many circumstances.
fe245c8fcdac339 David Howells       2023-10-18  345  			 *
fe245c8fcdac339 David Howells       2023-10-18  346  			 * Retry after going round all the servers unless we have a file
fe245c8fcdac339 David Howells       2023-10-18  347  			 * lock we need to maintain.
d2ddc776a4581d9 David Howells       2017-11-02  348  			 */
a310082f6d0afe2 David Howells       2020-03-20  349  			if (op->flags & AFS_OPERATION_NO_VSLEEP) {
2de5599f63babb4 David Howells       2023-10-26  350  				afs_op_set_error(op, -EBUSY);
d2ddc776a4581d9 David Howells       2017-11-02  351  				goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  352  			}
28f4c58045ede40 David Howells       2023-11-09  353  			if (!test_and_set_bit(AFS_SE_VOLUME_BUSY,
28f4c58045ede40 David Howells       2023-11-09  354  					      &op->server_list->servers[op->server_index].flags)) {
28f4c58045ede40 David Howells       2023-11-09  355  				afs_busy(op, abort_code);
28f4c58045ede40 David Howells       2023-11-09  356  				clear_bit(AFS_SE_VOLUME_OFFLINE,
28f4c58045ede40 David Howells       2023-11-09  357  					  &op->server_list->servers[op->server_index].flags);
d2ddc776a4581d9 David Howells       2017-11-02  358  			}
d2ddc776a4581d9 David Howells       2017-11-02  359  		busy:
a310082f6d0afe2 David Howells       2020-03-20  360  			if (op->flags & AFS_OPERATION_CUR_ONLY) {
a310082f6d0afe2 David Howells       2020-03-20  361  				if (!afs_sleep_and_retry(op))
d2ddc776a4581d9 David Howells       2017-11-02  362  					goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  363  
d2ddc776a4581d9 David Howells       2017-11-02  364  				/* Retry with same server & address */
d2ddc776a4581d9 David Howells       2017-11-02  365  				_leave(" = t [vbusy]");
d2ddc776a4581d9 David Howells       2017-11-02  366  				return true;
d2ddc776a4581d9 David Howells       2017-11-02  367  			}
d2ddc776a4581d9 David Howells       2017-11-02  368  
a310082f6d0afe2 David Howells       2020-03-20  369  			op->flags |= AFS_OPERATION_VBUSY;
d2ddc776a4581d9 David Howells       2017-11-02  370  			goto next_server;
d2ddc776a4581d9 David Howells       2017-11-02  371  
d2ddc776a4581d9 David Howells       2017-11-02  372  		case VMOVED:
d2ddc776a4581d9 David Howells       2017-11-02  373  			/* The volume migrated to another server.  We consider
d2ddc776a4581d9 David Howells       2017-11-02  374  			 * consider all locks and callbacks broken and request
d2ddc776a4581d9 David Howells       2017-11-02  375  			 * an update from the VLDB.
d2ddc776a4581d9 David Howells       2017-11-02  376  			 *
d2ddc776a4581d9 David Howells       2017-11-02  377  			 * We also limit the number of VMOVED hops we will
d2ddc776a4581d9 David Howells       2017-11-02  378  			 * honour, just in case someone sets up a loop.
d2ddc776a4581d9 David Howells       2017-11-02  379  			 */
a310082f6d0afe2 David Howells       2020-03-20  380  			if (op->flags & AFS_OPERATION_VMOVED) {
2de5599f63babb4 David Howells       2023-10-26  381  				afs_op_set_error(op, -EREMOTEIO);
d2ddc776a4581d9 David Howells       2017-11-02  382  				goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  383  			}
a310082f6d0afe2 David Howells       2020-03-20  384  			op->flags |= AFS_OPERATION_VMOVED;
d2ddc776a4581d9 David Howells       2017-11-02  385  
e49c7b2f6de7ff8 David Howells       2020-04-10  386  			set_bit(AFS_VOLUME_WAIT, &op->volume->flags);
e49c7b2f6de7ff8 David Howells       2020-04-10  387  			set_bit(AFS_VOLUME_NEEDS_UPDATE, &op->volume->flags);
e49c7b2f6de7ff8 David Howells       2020-04-10  388  			error = afs_check_volume_status(op->volume, op);
2de5599f63babb4 David Howells       2023-10-26  389  			if (error < 0) {
2de5599f63babb4 David Howells       2023-10-26  390  				afs_op_set_error(op, error);
2de5599f63babb4 David Howells       2023-10-26  391  				goto failed;
2de5599f63babb4 David Howells       2023-10-26  392  			}
d2ddc776a4581d9 David Howells       2017-11-02  393  
d2ddc776a4581d9 David Howells       2017-11-02  394  			/* If the server list didn't change, then the VLDB is
d2ddc776a4581d9 David Howells       2017-11-02  395  			 * out of sync with the fileservers.  This is hopefully
d2ddc776a4581d9 David Howells       2017-11-02  396  			 * a temporary condition, however, so we don't want to
d2ddc776a4581d9 David Howells       2017-11-02  397  			 * permanently block access to the file.
d2ddc776a4581d9 David Howells       2017-11-02  398  			 *
d2ddc776a4581d9 David Howells       2017-11-02  399  			 * TODO: Try other fileservers if we can.
d2ddc776a4581d9 David Howells       2017-11-02  400  			 *
d2ddc776a4581d9 David Howells       2017-11-02  401  			 * TODO: Retry a few times with sleeps.
d2ddc776a4581d9 David Howells       2017-11-02  402  			 */
8a070a964877c71 David Howells       2020-04-25  403  			if (rcu_access_pointer(op->volume->servers) == op->server_list) {
aa453becce5d1ae David Howells       2023-10-25  404  				afs_op_accumulate_error(op, -ENOMEDIUM, abort_code);
d2ddc776a4581d9 David Howells       2017-11-02  405  				goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  406  			}
d2ddc776a4581d9 David Howells       2017-11-02  407  
d2ddc776a4581d9 David Howells       2017-11-02  408  			goto restart_from_beginning;
d2ddc776a4581d9 David Howells       2017-11-02  409  
eb8eae65f0c713b David Howells       2023-10-20  410  		case UAEIO:
eb8eae65f0c713b David Howells       2023-10-20  411  		case VIO:
aa453becce5d1ae David Howells       2023-10-25  412  			afs_op_accumulate_error(op, -EREMOTEIO, abort_code);
eb8eae65f0c713b David Howells       2023-10-20  413  			if (op->volume->type != AFSVL_RWVOL)
eb8eae65f0c713b David Howells       2023-10-20  414  				goto next_server;
eb8eae65f0c713b David Howells       2023-10-20  415  			goto failed;
eb8eae65f0c713b David Howells       2023-10-20  416  
fe245c8fcdac339 David Howells       2023-10-18  417  		case VDISKFULL:
fe245c8fcdac339 David Howells       2023-10-18  418  		case UAENOSPC:
fe245c8fcdac339 David Howells       2023-10-18  419  			/* The partition is full.  Only applies to RWVOLs.
fe245c8fcdac339 David Howells       2023-10-18  420  			 * Translate locally and return ENOSPC.
fe245c8fcdac339 David Howells       2023-10-18  421  			 * No replicas to failover to.
fe245c8fcdac339 David Howells       2023-10-18  422  			 */
2de5599f63babb4 David Howells       2023-10-26  423  			afs_op_set_error(op, -ENOSPC);
fe245c8fcdac339 David Howells       2023-10-18  424  			goto failed_but_online;
fe245c8fcdac339 David Howells       2023-10-18  425  
fe245c8fcdac339 David Howells       2023-10-18  426  		case VOVERQUOTA:
fe245c8fcdac339 David Howells       2023-10-18  427  		case UAEDQUOT:
fe245c8fcdac339 David Howells       2023-10-18  428  			/* Volume is full.  Only applies to RWVOLs.
fe245c8fcdac339 David Howells       2023-10-18  429  			 * Translate locally and return EDQUOT.
fe245c8fcdac339 David Howells       2023-10-18  430  			 * No replicas to failover to.
fe245c8fcdac339 David Howells       2023-10-18  431  			 */
2de5599f63babb4 David Howells       2023-10-26  432  			afs_op_set_error(op, -EDQUOT);
fe245c8fcdac339 David Howells       2023-10-18  433  			goto failed_but_online;
fe245c8fcdac339 David Howells       2023-10-18  434  
a19239ba14525c2 David Howells       2025-09-24  435  		case RX_INVALID_OPERATION:
a19239ba14525c2 David Howells       2025-09-24  436  		case RXGEN_OPCODE:
a19239ba14525c2 David Howells       2025-09-24  437  			/* Handle downgrading to an older operation. */
a19239ba14525c2 David Howells       2025-09-24  438  			afs_op_set_error(op, -ENOTSUPP);
a19239ba14525c2 David Howells       2025-09-24  439  			if (op->flags & AFS_OPERATION_DOWNGRADE) {
a19239ba14525c2 David Howells       2025-09-24  440  				op->flags &= ~AFS_OPERATION_DOWNGRADE;
a19239ba14525c2 David Howells       2025-09-24  441  				goto go_again;
a19239ba14525c2 David Howells       2025-09-24  442  			}
a19239ba14525c2 David Howells       2025-09-24  443  			goto failed_but_online;
a19239ba14525c2 David Howells       2025-09-24  444  
d2ddc776a4581d9 David Howells       2017-11-02  445  		default:
aa453becce5d1ae David Howells       2023-10-25  446  			afs_op_accumulate_error(op, error, abort_code);
fe245c8fcdac339 David Howells       2023-10-18  447  		failed_but_online:
28f4c58045ede40 David Howells       2023-11-09  448  			clear_bit(AFS_SE_VOLUME_OFFLINE,
28f4c58045ede40 David Howells       2023-11-09  449  				  &op->server_list->servers[op->server_index].flags);
28f4c58045ede40 David Howells       2023-11-09  450  			clear_bit(AFS_SE_VOLUME_BUSY,
28f4c58045ede40 David Howells       2023-11-09  451  				  &op->server_list->servers[op->server_index].flags);
d2ddc776a4581d9 David Howells       2017-11-02  452  			goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  453  		}
d2ddc776a4581d9 David Howells       2017-11-02  454  
e7f680f45bd1deb David Howells       2018-10-20  455  	case -ETIMEDOUT:
e7f680f45bd1deb David Howells       2018-10-20  456  	case -ETIME:
2de5599f63babb4 David Howells       2023-10-26  457  		if (afs_op_error(op) != -EDESTADDRREQ)
e7f680f45bd1deb David Howells       2018-10-20  458  			goto iterate_address;
df561f6688fef77 Gustavo A. R. Silva 2020-08-23  459  		fallthrough;
4584ae96ae30761 David Howells       2018-11-13  460  	case -ERFKILL:
4584ae96ae30761 David Howells       2018-11-13  461  	case -EADDRNOTAVAIL:
d2ddc776a4581d9 David Howells       2017-11-02  462  	case -ENETUNREACH:
d2ddc776a4581d9 David Howells       2017-11-02  463  	case -EHOSTUNREACH:
4584ae96ae30761 David Howells       2018-11-13  464  	case -EHOSTDOWN:
d2ddc776a4581d9 David Howells       2017-11-02  465  	case -ECONNREFUSED:
d2ddc776a4581d9 David Howells       2017-11-02  466  		_debug("no conn");
aa453becce5d1ae David Howells       2023-10-25  467  		afs_op_accumulate_error(op, error, 0);
d2ddc776a4581d9 David Howells       2017-11-02  468  		goto iterate_address;
1a025028d400b23 David Howells       2018-06-03  469  
adc9613ff66c26e David Howells       2022-05-21  470  	case -ENETRESET:
adc9613ff66c26e David Howells       2022-05-21  471  		pr_warn("kAFS: Peer reset %s (op=%x)\n",
adc9613ff66c26e David Howells       2022-05-21  472  			op->type ? op->type->name : "???", op->debug_id);
adc9613ff66c26e David Howells       2022-05-21  473  		fallthrough;
1a025028d400b23 David Howells       2018-06-03  474  	case -ECONNRESET:
1a025028d400b23 David Howells       2018-06-03  475  		_debug("call reset");
2de5599f63babb4 David Howells       2023-10-26  476  		afs_op_set_error(op, error);
1a025028d400b23 David Howells       2018-06-03  477  		goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  478  	}
d2ddc776a4581d9 David Howells       2017-11-02  479  
d2ddc776a4581d9 David Howells       2017-11-02  480  restart_from_beginning:
495f2ae9e3552c3 David Howells       2023-10-18  481  	trace_afs_rotate(op, afs_rotate_trace_restart, 0);
d2ddc776a4581d9 David Howells       2017-11-02  482  	_debug("restart");
495f2ae9e3552c3 David Howells       2023-10-18  483  	op->estate = NULL;
20325960f875016 David Howells       2020-04-30  484  	op->server = NULL;
495f2ae9e3552c3 David Howells       2023-10-18  485  	afs_clear_server_states(op);
495f2ae9e3552c3 David Howells       2023-10-18  486  	op->server_states = NULL;
e49c7b2f6de7ff8 David Howells       2020-04-10  487  	afs_put_serverlist(op->net, op->server_list);
a310082f6d0afe2 David Howells       2020-03-20  488  	op->server_list = NULL;
d2ddc776a4581d9 David Howells       2017-11-02  489  start:
d2ddc776a4581d9 David Howells       2017-11-02  490  	_debug("start");
495f2ae9e3552c3 David Howells       2023-10-18  491  	ASSERTCMP(op->estate, ==, NULL);
d2ddc776a4581d9 David Howells       2017-11-02  492  	/* See if we need to do an update of the volume record.  Note that the
d2ddc776a4581d9 David Howells       2017-11-02  493  	 * volume may have moved or even have been deleted.
d2ddc776a4581d9 David Howells       2017-11-02  494  	 */
e49c7b2f6de7ff8 David Howells       2020-04-10  495  	error = afs_check_volume_status(op->volume, op);
495f2ae9e3552c3 David Howells       2023-10-18  496  	trace_afs_rotate(op, afs_rotate_trace_check_vol_status, error);
2de5599f63babb4 David Howells       2023-10-26  497  	if (error < 0) {
2de5599f63babb4 David Howells       2023-10-26  498  		afs_op_set_error(op, error);
2de5599f63babb4 David Howells       2023-10-26  499  		goto failed;
2de5599f63babb4 David Howells       2023-10-26  500  	}
d2ddc776a4581d9 David Howells       2017-11-02  501  
a310082f6d0afe2 David Howells       2020-03-20  502  	if (!afs_start_fs_iteration(op, vnode))
d2ddc776a4581d9 David Howells       2017-11-02  503  		goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  504  
e49c7b2f6de7ff8 David Howells       2020-04-10  505  	_debug("__ VOL %llx __", op->volume->vid);
3bf0fb6f33dd545 David Howells       2018-10-20  506  
3bf0fb6f33dd545 David Howells       2018-10-20  507  pick_server:
905b86156423de4 David Howells       2023-10-26  508  	_debug("pick [%lx]", op->untried_servers);
495f2ae9e3552c3 David Howells       2023-10-18  509  	ASSERTCMP(op->estate, ==, NULL);
3bf0fb6f33dd545 David Howells       2018-10-20  510  
495f2ae9e3552c3 David Howells       2023-10-18  511  	error = afs_wait_for_fs_probes(op, op->server_states,
495f2ae9e3552c3 David Howells       2023-10-18  512  				       !(op->flags & AFS_OPERATION_UNINTR));
495f2ae9e3552c3 David Howells       2023-10-18  513  	switch (error) {
495f2ae9e3552c3 David Howells       2023-10-18  514  	case 0: /* No untried responsive servers and no outstanding probes */
495f2ae9e3552c3 David Howells       2023-10-18  515  		trace_afs_rotate(op, afs_rotate_trace_probe_none, 0);
495f2ae9e3552c3 David Howells       2023-10-18  516  		goto no_more_servers;
495f2ae9e3552c3 David Howells       2023-10-18  517  	case 1: /* Got a response */
495f2ae9e3552c3 David Howells       2023-10-18  518  		trace_afs_rotate(op, afs_rotate_trace_probe_response, 0);
495f2ae9e3552c3 David Howells       2023-10-18  519  		break;
495f2ae9e3552c3 David Howells       2023-10-18  520  	case 2: /* Probe data superseded */
495f2ae9e3552c3 David Howells       2023-10-18  521  		trace_afs_rotate(op, afs_rotate_trace_probe_superseded, 0);
495f2ae9e3552c3 David Howells       2023-10-18  522  		goto restart_from_beginning;
495f2ae9e3552c3 David Howells       2023-10-18  523  	default:
495f2ae9e3552c3 David Howells       2023-10-18  524  		trace_afs_rotate(op, afs_rotate_trace_probe_error, error);
2de5599f63babb4 David Howells       2023-10-26  525  		afs_op_set_error(op, error);
2de5599f63babb4 David Howells       2023-10-26  526  		goto failed;
2de5599f63babb4 David Howells       2023-10-26  527  	}
3bf0fb6f33dd545 David Howells       2018-10-20  528  
495f2ae9e3552c3 David Howells       2023-10-18  529  	/* Pick the untried server with the highest priority untried endpoint.
495f2ae9e3552c3 David Howells       2023-10-18  530  	 * If we have outstanding callbacks, we stick with the server we're
495f2ae9e3552c3 David Howells       2023-10-18  531  	 * already using if we can.
3bf0fb6f33dd545 David Howells       2018-10-20  532  	 */
20325960f875016 David Howells       2020-04-30  533  	if (op->server) {
905b86156423de4 David Howells       2023-10-26  534  		_debug("server %u", op->server_index);
905b86156423de4 David Howells       2023-10-26  535  		if (test_bit(op->server_index, &op->untried_servers))
3bf0fb6f33dd545 David Howells       2018-10-20  536  			goto selected_server;
20325960f875016 David Howells       2020-04-30  537  		op->server = NULL;
20325960f875016 David Howells       2020-04-30  538  		_debug("no server");
3bf0fb6f33dd545 David Howells       2018-10-20  539  	}
3bf0fb6f33dd545 David Howells       2018-10-20  540  
495f2ae9e3552c3 David Howells       2023-10-18  541  	rcu_read_lock();
905b86156423de4 David Howells       2023-10-26  542  	op->server_index = -1;
495f2ae9e3552c3 David Howells       2023-10-18  543  	best_prio = -1;
a310082f6d0afe2 David Howells       2020-03-20 @544  	for (i = 0; i < op->server_list->nr_servers; i++) {
495f2ae9e3552c3 David Howells       2023-10-18  545  		struct afs_endpoint_state *es;
d3acd81ef916537 David Howells       2023-11-14  546  		struct afs_server_entry *se = &op->server_list->servers[i];
495f2ae9e3552c3 David Howells       2023-10-18  547  		struct afs_addr_list *sal;
d3acd81ef916537 David Howells       2023-11-14  548  		struct afs_server *s = se->server;
3bf0fb6f33dd545 David Howells       2018-10-20  549  
905b86156423de4 David Howells       2023-10-26  550  		if (!test_bit(i, &op->untried_servers) ||
d3acd81ef916537 David Howells       2023-11-14  551  		    test_bit(AFS_SE_EXCLUDED, &se->flags) ||
f3c130e6e6d1582 David Howells       2020-05-02  552  		    !test_bit(AFS_SERVER_FL_RESPONDING, &s->flags))
3bf0fb6f33dd545 David Howells       2018-10-20  553  			continue;
da0e01cc7079124 David Howells       2024-05-03  554  		es = op->server_states[i].endpoint_state;
495f2ae9e3552c3 David Howells       2023-10-18  555  		sal = es->addresses;
495f2ae9e3552c3 David Howells       2023-10-18  556  
495f2ae9e3552c3 David Howells       2023-10-18  557  		afs_get_address_preferences_rcu(op->net, sal);
495f2ae9e3552c3 David Howells       2023-10-18  558  		for (j = 0; j < sal->nr_addrs; j++) {
da0e01cc7079124 David Howells       2024-05-03  559  			if (es->failed_set & (1 << j))
da0e01cc7079124 David Howells       2024-05-03  560  				continue;
495f2ae9e3552c3 David Howells       2023-10-18  561  			if (!sal->addrs[j].peer)
495f2ae9e3552c3 David Howells       2023-10-18  562  				continue;
495f2ae9e3552c3 David Howells       2023-10-18  563  			if (sal->addrs[j].prio > best_prio) {
905b86156423de4 David Howells       2023-10-26  564  				op->server_index = i;
495f2ae9e3552c3 David Howells       2023-10-18  565  				best_prio = sal->addrs[j].prio;
495f2ae9e3552c3 David Howells       2023-10-18  566  			}
3bf0fb6f33dd545 David Howells       2018-10-20  567  		}
3bf0fb6f33dd545 David Howells       2018-10-20  568  	}
495f2ae9e3552c3 David Howells       2023-10-18  569  	rcu_read_unlock();
3bf0fb6f33dd545 David Howells       2018-10-20  570  
905b86156423de4 David Howells       2023-10-26  571  	if (op->server_index == -1)
3bf0fb6f33dd545 David Howells       2018-10-20  572  		goto no_more_servers;
3bf0fb6f33dd545 David Howells       2018-10-20  573  
3bf0fb6f33dd545 David Howells       2018-10-20  574  selected_server:
495f2ae9e3552c3 David Howells       2023-10-18  575  	trace_afs_rotate(op, afs_rotate_trace_selected_server, best_prio);
495f2ae9e3552c3 David Howells       2023-10-18  576  	_debug("use %d prio %u", op->server_index, best_prio);
905b86156423de4 David Howells       2023-10-26  577  	__clear_bit(op->server_index, &op->untried_servers);
3bf0fb6f33dd545 David Howells       2018-10-20  578  
d2ddc776a4581d9 David Howells       2017-11-02  579  	/* We're starting on a different fileserver from the list.  We need to
d2ddc776a4581d9 David Howells       2017-11-02  580  	 * check it, create a callback intercept, find its address list and
d2ddc776a4581d9 David Howells       2017-11-02  581  	 * probe its capabilities before we use it.
d2ddc776a4581d9 David Howells       2017-11-02  582  	 */
495f2ae9e3552c3 David Howells       2023-10-18  583  	ASSERTCMP(op->estate, ==, NULL);
905b86156423de4 David Howells       2023-10-26  584  	server = op->server_list->servers[op->server_index].server;
d2ddc776a4581d9 David Howells       2017-11-02  585  
f49b594df3ebca5 David Howells       2023-10-31  586  	if (!afs_check_server_record(op, server, op->key))
d2ddc776a4581d9 David Howells       2017-11-02  587  		goto failed;
d2ddc776a4581d9 David Howells       2017-11-02  588  
d2ddc776a4581d9 David Howells       2017-11-02  589  	_debug("USING SERVER: %pU", &server->uuid);
d2ddc776a4581d9 David Howells       2017-11-02  590  
8409f67b6437c4b David Howells       2020-04-22  591  	op->flags |= AFS_OPERATION_RETRY_SERVER;
20325960f875016 David Howells       2020-04-30  592  	op->server = server;
20325960f875016 David Howells       2020-04-30  593  	if (vnode->cb_server != server) {
20325960f875016 David Howells       2020-04-30  594  		vnode->cb_server = server;
453924de6212ac1 David Howells       2023-11-08  595  		vnode->cb_v_check = atomic_read(&vnode->volume->cb_v_break);
9e705016eb8f3d4 David Howells       2024-12-16  596  		afs_clear_cb_promise(vnode, afs_cb_promise_clear_server_change);
20325960f875016 David Howells       2020-04-30  597  	}
d2ddc776a4581d9 David Howells       2017-11-02  598  
8409f67b6437c4b David Howells       2020-04-22  599  retry_server:
98f9fda2057ba34 David Howells       2023-10-20  600  	op->addr_tried = 0;
98f9fda2057ba34 David Howells       2023-10-20  601  	op->addr_index = -1;
d2ddc776a4581d9 David Howells       2017-11-02  602  
d2ddc776a4581d9 David Howells       2017-11-02  603  iterate_address:
d2ddc776a4581d9 David Howells       2017-11-02  604  	/* Iterate over the current server's address list to try and find an
d2ddc776a4581d9 David Howells       2017-11-02  605  	 * address on which it will respond to us.
d2ddc776a4581d9 David Howells       2017-11-02  606  	 */
495f2ae9e3552c3 David Howells       2023-10-18  607  	op->estate = op->server_states[op->server_index].endpoint_state;
495f2ae9e3552c3 David Howells       2023-10-18  608  	set = READ_ONCE(op->estate->responsive_set);
495f2ae9e3552c3 David Howells       2023-10-18  609  	failed = READ_ONCE(op->estate->failed_set);
495f2ae9e3552c3 David Howells       2023-10-18  610  	_debug("iterate ES=%x rs=%lx fs=%lx", op->estate->probe_seq, set, failed);
f49b594df3ebca5 David Howells       2023-10-31  611  	set &= ~(failed | op->addr_tried);
495f2ae9e3552c3 David Howells       2023-10-18  612  	trace_afs_rotate(op, afs_rotate_trace_iterate_addr, set);
98f9fda2057ba34 David Howells       2023-10-20  613  	if (!set)
495f2ae9e3552c3 David Howells       2023-10-18  614  		goto wait_for_more_probe_results;
495f2ae9e3552c3 David Howells       2023-10-18  615  
495f2ae9e3552c3 David Howells       2023-10-18  616  	alist = op->estate->addresses;
83505bde45e347f David Howells       2024-03-13  617  	best_prio = -1;
83505bde45e347f David Howells       2024-03-13  618  	addr_index = 0;
495f2ae9e3552c3 David Howells       2023-10-18  619  	for (i = 0; i < alist->nr_addrs; i++) {
da0e01cc7079124 David Howells       2024-05-03  620  		if (!(set & (1 << i)))
da0e01cc7079124 David Howells       2024-05-03  621  			continue;
495f2ae9e3552c3 David Howells       2023-10-18  622  		if (alist->addrs[i].prio > best_prio) {
495f2ae9e3552c3 David Howells       2023-10-18  623  			addr_index = i;
495f2ae9e3552c3 David Howells       2023-10-18  624  			best_prio = alist->addrs[i].prio;
495f2ae9e3552c3 David Howells       2023-10-18  625  		}
495f2ae9e3552c3 David Howells       2023-10-18  626  	}
fe4d774c847398c David Howells       2018-02-06  627  
83505bde45e347f David Howells       2024-03-13  628  	alist->preferred = addr_index;
98f9fda2057ba34 David Howells       2023-10-20  629  
98f9fda2057ba34 David Howells       2023-10-20  630  	op->addr_index = addr_index;
98f9fda2057ba34 David Howells       2023-10-20  631  	set_bit(addr_index, &op->addr_tried);
3bf0fb6f33dd545 David Howells       2018-10-20  632  
98f9fda2057ba34 David Howells       2023-10-20  633  	_debug("address [%u] %u/%u %pISp",
98f9fda2057ba34 David Howells       2023-10-20  634  	       op->server_index, addr_index, alist->nr_addrs,
98f9fda2057ba34 David Howells       2023-10-20  635  	       rxrpc_kernel_remote_addr(alist->addrs[op->addr_index].peer));
a19239ba14525c2 David Howells       2025-09-24  636  go_again:
a19239ba14525c2 David Howells       2025-09-24  637  	op->volsync.creation = TIME64_MIN;
a19239ba14525c2 David Howells       2025-09-24  638  	op->volsync.update = TIME64_MIN;
a19239ba14525c2 David Howells       2025-09-24  639  	op->call_responded = false;
d2ddc776a4581d9 David Howells       2017-11-02  640  	_leave(" = t");
d2ddc776a4581d9 David Howells       2017-11-02  641  	return true;
d2ddc776a4581d9 David Howells       2017-11-02  642  
495f2ae9e3552c3 David Howells       2023-10-18  643  wait_for_more_probe_results:
495f2ae9e3552c3 David Howells       2023-10-18  644  	error = afs_wait_for_one_fs_probe(op->server, op->estate, op->addr_tried,
495f2ae9e3552c3 David Howells       2023-10-18  645  					  !(op->flags & AFS_OPERATION_UNINTR));
f94d54208f25dc9 Marc Dionne         2024-09-23  646  	if (error == 1)
495f2ae9e3552c3 David Howells       2023-10-18  647  		goto iterate_address;
f94d54208f25dc9 Marc Dionne         2024-09-23  648  	if (!error)
f94d54208f25dc9 Marc Dionne         2024-09-23  649  		goto restart_from_beginning;
495f2ae9e3552c3 David Howells       2023-10-18  650  
8409f67b6437c4b David Howells       2020-04-22  651  	/* We've now had a failure to respond on all of a server's addresses -
8409f67b6437c4b David Howells       2020-04-22  652  	 * immediately probe them again and consider retrying the server.
8409f67b6437c4b David Howells       2020-04-22  653  	 */
495f2ae9e3552c3 David Howells       2023-10-18  654  	trace_afs_rotate(op, afs_rotate_trace_probe_fileserver, 0);
8409f67b6437c4b David Howells       2020-04-22  655  	afs_probe_fileserver(op->net, op->server);
8409f67b6437c4b David Howells       2020-04-22  656  	if (op->flags & AFS_OPERATION_RETRY_SERVER) {
495f2ae9e3552c3 David Howells       2023-10-18  657  		error = afs_wait_for_one_fs_probe(op->server, op->estate, op->addr_tried,
f49b594df3ebca5 David Howells       2023-10-31  658  						  !(op->flags & AFS_OPERATION_UNINTR));
8409f67b6437c4b David Howells       2020-04-22  659  		switch (error) {
f94d54208f25dc9 Marc Dionne         2024-09-23  660  		case 1:
8409f67b6437c4b David Howells       2020-04-22  661  			op->flags &= ~AFS_OPERATION_RETRY_SERVER;
f94d54208f25dc9 Marc Dionne         2024-09-23  662  			trace_afs_rotate(op, afs_rotate_trace_retry_server, 1);
8409f67b6437c4b David Howells       2020-04-22  663  			goto retry_server;
f94d54208f25dc9 Marc Dionne         2024-09-23  664  		case 0:
f94d54208f25dc9 Marc Dionne         2024-09-23  665  			trace_afs_rotate(op, afs_rotate_trace_retry_server, 0);
f94d54208f25dc9 Marc Dionne         2024-09-23  666  			goto restart_from_beginning;
8409f67b6437c4b David Howells       2020-04-22  667  		case -ERESTARTSYS:
2de5599f63babb4 David Howells       2023-10-26  668  			afs_op_set_error(op, error);
2de5599f63babb4 David Howells       2023-10-26  669  			goto failed;
8409f67b6437c4b David Howells       2020-04-22  670  		case -ETIME:
8409f67b6437c4b David Howells       2020-04-22  671  		case -EDESTADDRREQ:
8409f67b6437c4b David Howells       2020-04-22  672  			goto next_server;
8409f67b6437c4b David Howells       2020-04-22  673  		}
8409f67b6437c4b David Howells       2020-04-22  674  	}
8409f67b6437c4b David Howells       2020-04-22  675  
16280a15be751b9 David Howells       2018-02-06  676  next_server:
495f2ae9e3552c3 David Howells       2023-10-18  677  	trace_afs_rotate(op, afs_rotate_trace_next_server, 0);
16280a15be751b9 David Howells       2018-02-06  678  	_debug("next");
495f2ae9e3552c3 David Howells       2023-10-18  679  	op->estate = NULL;
3bf0fb6f33dd545 David Howells       2018-10-20  680  	goto pick_server;
16280a15be751b9 David Howells       2018-02-06  681  
3bf0fb6f33dd545 David Howells       2018-10-20  682  no_more_servers:
16280a15be751b9 David Howells       2018-02-06  683  	/* That's all the servers poked to no good effect.  Try again if some
16280a15be751b9 David Howells       2018-02-06  684  	 * of them were busy.
16280a15be751b9 David Howells       2018-02-06  685  	 */
495f2ae9e3552c3 David Howells       2023-10-18  686  	trace_afs_rotate(op, afs_rotate_trace_no_more_servers, 0);
495f2ae9e3552c3 David Howells       2023-10-18  687  	if (op->flags & AFS_OPERATION_VBUSY) {
495f2ae9e3552c3 David Howells       2023-10-18  688  		afs_sleep_and_retry(op);
495f2ae9e3552c3 David Howells       2023-10-18  689  		op->flags &= ~AFS_OPERATION_VBUSY;
16280a15be751b9 David Howells       2018-02-06  690  		goto restart_from_beginning;
495f2ae9e3552c3 David Howells       2023-10-18  691  	}
16280a15be751b9 David Howells       2018-02-06  692  
f49b594df3ebca5 David Howells       2023-10-31  693  	rcu_read_lock();
a310082f6d0afe2 David Howells       2020-03-20  694  	for (i = 0; i < op->server_list->nr_servers; i++) {
f49b594df3ebca5 David Howells       2023-10-31  695  		struct afs_endpoint_state *estate;
3bf0fb6f33dd545 David Howells       2018-10-20  696  
da0e01cc7079124 David Howells       2024-05-03  697  		estate = op->server_states[i].endpoint_state;
f49b594df3ebca5 David Howells       2023-10-31  698  		error = READ_ONCE(estate->error);
aa453becce5d1ae David Howells       2023-10-25  699  		if (error < 0)
f49b594df3ebca5 David Howells       2023-10-31  700  			afs_op_accumulate_error(op, error, estate->abort_code);
3bf0fb6f33dd545 David Howells       2018-10-20  701  	}
f49b594df3ebca5 David Howells       2023-10-31  702  	rcu_read_unlock();
16280a15be751b9 David Howells       2018-02-06  703  
d2ddc776a4581d9 David Howells       2017-11-02  704  failed:
495f2ae9e3552c3 David Howells       2023-10-18  705  	trace_afs_rotate(op, afs_rotate_trace_failed, 0);
a310082f6d0afe2 David Howells       2020-03-20  706  	op->flags |= AFS_OPERATION_STOP;
f49b594df3ebca5 David Howells       2023-10-31  707  	op->estate = NULL;
2de5599f63babb4 David Howells       2023-10-26  708  	_leave(" = f [failed %d]", afs_op_error(op));
d2ddc776a4581d9 David Howells       2017-11-02  709  	return false;
d2ddc776a4581d9 David Howells       2017-11-02  710  }
d2ddc776a4581d9 David Howells       2017-11-02  711  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
