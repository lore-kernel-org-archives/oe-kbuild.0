Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755386;
	b=XB2M8bxD6WQU1m4S8t2BRrRw0rn/b8zddXXYYGWrhBUNKzBgsUjVgJavmjF+ed5eCpA+
	 LbXnT6wUKV03fVaDWbUbhOCb9wI0YJql7t/Rg/QTqzjaNPDQIEDBCE9XaNkOA9ZOPbiwh
	 fkC8Rd5XfnwzqKz+4dGejvzvZ1nmCifs36UgsBpmFamWomJxa9Nbhj/hcYKSjsVLhy1jy
	 TV43wZ79tSN/GJKmszHI3YwVTj1rVmgiLCt9COcVNq8ZfDHHfWv5SYPCKNCbACVcaI0u+
	 OKHfpjnamPVVck9oPJWN44A6aD2uzIRD3ZVa8tOqd6KZZ7xvOJRoeQmSomaF9ooRCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oTU37LOYFHndtsGx5ZlsiknLdjsc+J9zihGz8Qui9Do=;
	b=RGHAuMYuo0WdNinFr/JLaNCNeQhzX3q4/t5VfMWtWv+w/RDEWZecLbAc1rdbdOY8dP1Z
	 OmG+N9P2sqSTLuF5udNwru7EsYHa436iZ2CJPpTfJMUJGsDY95UezuS9I21hVv1QKTOJ+
	 KNTif5dxvOWsK+7OUesOesSpgCQu5yeiZTkHjpxRclXwYAz2tsNcaSI+R4gx6kyFx4Kxt
	 I6Ap8phuQT1SH/n7hb9WSyw9NUt5QYCK7w0W5MHH1kyA+IUFVS5B2ibeYrM4PpnFZJdol
	 vNYOFyMXrHlWlyvA5inmrOxPj1BJFHuBwvvMqn9u/Kst8i/8ssBBpCQvgtFYGO+Cz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MPSRuckP;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B513606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 22:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B513606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MPSRuckP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755386; x=1830291386;
  h=date:from:to:cc:subject:message-id;
  bh=oTU37LOYFHndtsGx5ZlsiknLdjsc+J9zihGz8Qui9Do=;
  b=MPSRuckPxovv5TIWERX4szTlzo10HQMbLXScsPQy/Vhu/j99LK7dC/eO
   SSGDHgWuXEgLABYcwvu1BatODxmFi6rWCtsHJx5wQ7CzxPSHVTYtkHV4w
   jSkHHUfBOi63NbwM6+c7XnHVyX8I2noZJTh9kcOuWwnvTjS2berL5lQpz
   Vlz7KyQgPkuOGgpr63s92khbWl47grgZkseROzaiql5A8mOoOHkwLQ/nC
   2HCp+8udcqBynEnxRZZzlmFVW6ec2CUsBoowf8ahsjYLRgu/R+ZWz+wHy
   5zCYVj31o3QlOQpSih54W6NzQ2WadgX1AOX9ynuklM42yyX1NwJF3Y4N9
   A==;
X-CSE-ConnectionGUID: S2eDt2jzQ3WacLdQ715tuA==
X-CSE-MsgGUID: cKzyThYaTMSbt4fHW2YuMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569075"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569075"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:16:24 -0800
X-CSE-ConnectionGUID: GsESQP26TYS76n/L4LR0Yw==
X-CSE-MsgGUID: hUWa5bnITyqt8xONmAQKyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21012815"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 14:16:23 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjORZ-000000000dR-0S6i;
	Thu, 31 Dec 2026 22:16:21 +0000
Date: Thu, 31 Dec 2026 23:15:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfs4state.c:2114:1-20: nfsd4_revoke_states() asserts
 &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or
 __must_hold_shared(&nn->nfsd_mutex); check prototype
Message-ID: <20261231231357.ezuVqmv5-lkp@intel.com>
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
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 0ffc313d018bbd0b50ffa26ceae3ec04b104f201 nfsd: move the control plane to a per-namespace mutex
date:   3 weeks ago
:::::: branch date: 2 hours ago
:::::: commit date: 3 weeks ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231231357.ezuVqmv5-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ffc313d018b ("nfsd: move the control plane to a per-namespace mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231231357.ezuVqmv5-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/nfsd/nfs4state.c:593:1-20: find_openstateowner_str() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:5780:1-20: hash_openowner() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:9183:1-20: find_lockowner_str_locked() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:634:1-20: find_writeable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:659:1-20: find_readable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:699:1-20: find_any_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:771:1-20: nfs4_resolve_deny_conflicts_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:799:1-20: __nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:810:1-20: nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1495:1-20: nfs4_delegation_exists() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1526:1-20: hash_delegation_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:5810:1-20: nfsd4_find_existing_open() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:4070:1-20: find_confirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4079:1-20: find_unconfirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4091:1-20: find_confirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4098:1-20: find_unconfirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
>> fs/nfsd/nfs4state.c:2114:1-20: nfsd4_revoke_states() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex); check prototype
>> fs/nfsd/nfs4state.c:2202:1-20: nfsd4_revoke_export_states() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex); check prototype
   fs/nfsd/nfs4state.c:1104:1-20: nfsd4_unhash_cpntf_state() asserts &nn->s2s_cp_lock is held but lacks __must_hold(&nn->s2s_cp_lock) or __must_hold_shared(&nn->s2s_cp_lock)
   fs/nfsd/nfs4state.c:2019:1-20: revoke_ol_stid() asserts &stp->st_mutex is held but lacks __must_hold(&stp->st_mutex) or __must_hold_shared(&stp->st_mutex)
   fs/nfsd/nfs4state.c:1921:1-20: nfs4_openowner_unhashed() asserts &oo->oo_owner.so_client->cl_lock is held but lacks __must_hold(&oo->oo_owner.so_client->cl_lock) or __must_hold_shared(&oo->oo_owner.so_client->cl_lock)
   fs/nfsd/nfs4state.c:1886:1-20: release_open_stateid_locks() asserts &open_stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&open_stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&open_stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:9264:1-20: find_lock_stateid() asserts &ost->st_stid.sc_client->cl_lock is held but lacks __must_hold(&ost->st_stid.sc_client->cl_lock) or __must_hold_shared(&ost->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1824:1-20: unhash_lock_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1899:1-20: unhash_open_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1756:1-20: unhash_ol_stateid() asserts &stp->st_stateowner->so_client->cl_lock is held but lacks __must_hold(&stp->st_stateowner->so_client->cl_lock) or __must_hold_shared(&stp->st_stateowner->so_client->cl_lock)

vim +2114 fs/nfsd/nfs4state.c

0a7c2aa5844c9ad Chuck Lever 2026-04-19  2090  
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2091  /**
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2092   * nfsd4_revoke_states - revoke all nfsv4 states associated with given filesystem
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2093   * @nn:   used to identify instance of nfsd (there is one per net namespace)
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2094   * @sb:   super_block used to identify target filesystem
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2095   *
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2096   * All nfs4 states (open, lock, delegation, layout) held by the server instance
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2097   * and associated with a file on the given filesystem will be revoked resulting
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2098   * in any files being closed and so all references from nfsd to the filesystem
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2099   * being released.  Thus nfsd will no longer prevent the filesystem from being
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2100   * unmounted.
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2101   *
5f367f05481d56b Chuck Lever 2026-06-13  2102   * The clients which own the states will subsequently be notified that the
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2103   * states have been "admin-revoked".
5f367f05481d56b Chuck Lever 2026-06-13  2104   *
0ffc313d018bbd0 Jeff Layton 2026-09-22  2105   * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
2f3e6638aebc0ab Chuck Lever 2026-06-21  2106   *          that window nn->conf_id_hashtbl is unallocated or freed,
2f3e6638aebc0ab Chuck Lever 2026-06-21  2107   *          so the walk would dereference a NULL or dangling pointer.
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2108   */
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2109  void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2110  {
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2111  	unsigned int idhashval;
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2112  	unsigned int sc_types;
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2113  
0ffc313d018bbd0 Jeff Layton 2026-09-22 @2114  	lockdep_assert_held(&nn->nfsd_mutex);
5f367f05481d56b Chuck Lever 2026-06-13  2115  
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2116  	sc_types = SC_TYPE_OPEN | SC_TYPE_LOCK | SC_TYPE_DELEG | SC_TYPE_LAYOUT;
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2117  
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2118  	spin_lock(&nn->client_lock);
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2119  	for (idhashval = 0; idhashval < CLIENT_HASH_SIZE; idhashval++) {
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2120  		struct list_head *head = &nn->conf_id_hashtbl[idhashval];
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2121  		struct nfs4_client *clp;
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2122  	retry:
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2123  		list_for_each_entry(clp, head, cl_idhash) {
e270e5a0778e5bf Chuck Lever 2026-07-09  2124  			struct nfs4_stid *stid;
e270e5a0778e5bf Chuck Lever 2026-07-09  2125  
e270e5a0778e5bf Chuck Lever 2026-07-09  2126  			/*
e270e5a0778e5bf Chuck Lever 2026-07-09  2127  			 * force_expire_client() ignores cl_rpc_users once
e270e5a0778e5bf Chuck Lever 2026-07-09  2128  			 * its wait_event() has passed, so pinning cannot
e270e5a0778e5bf Chuck Lever 2026-07-09  2129  			 * keep an already-expiring client alive; the
e270e5a0778e5bf Chuck Lever 2026-07-09  2130  			 * expiry path revokes its states instead.
e270e5a0778e5bf Chuck Lever 2026-07-09  2131  			 */
e270e5a0778e5bf Chuck Lever 2026-07-09  2132  			if (is_client_expired(clp))
e270e5a0778e5bf Chuck Lever 2026-07-09  2133  				continue;
e270e5a0778e5bf Chuck Lever 2026-07-09  2134  			stid = find_one_sb_stid(clp, sb, sc_types);
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2135  			if (stid) {
e270e5a0778e5bf Chuck Lever 2026-07-09  2136  				atomic_inc(&clp->cl_rpc_users);
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2137  				spin_unlock(&nn->client_lock);
0a7c2aa5844c9ad Chuck Lever 2026-04-19  2138  				revoke_one_stid(nn, clp, stid);
1ac3629bf012592 NeilBrown   2024-01-30  2139  				nfs4_put_stid(stid);
1ac3629bf012592 NeilBrown   2024-01-30  2140  				spin_lock(&nn->client_lock);
d688d8585e6bea5 NeilBrown   2024-01-30  2141  				if (clp->cl_minorversion == 0)
d688d8585e6bea5 NeilBrown   2024-01-30  2142  					/* Allow cleanup after a lease period.
d688d8585e6bea5 NeilBrown   2024-01-30  2143  					 * store_release ensures cleanup will
d688d8585e6bea5 NeilBrown   2024-01-30  2144  					 * see any newly revoked states if it
d688d8585e6bea5 NeilBrown   2024-01-30  2145  					 * sees the time updated.
d688d8585e6bea5 NeilBrown   2024-01-30  2146  					 */
d688d8585e6bea5 NeilBrown   2024-01-30  2147  					nn->nfs40_last_revoke =
d688d8585e6bea5 NeilBrown   2024-01-30  2148  						ktime_get_boottime_seconds();
3308cf3f11ed23c Chuck Lever 2026-07-09  2149  				put_client_no_renew_locked(clp);
1ac3629bf012592 NeilBrown   2024-01-30  2150  				goto retry;
2eac189bb059d31 Chuck Lever 2026-04-19  2151  			}
2eac189bb059d31 Chuck Lever 2026-04-19  2152  		}
2eac189bb059d31 Chuck Lever 2026-04-19  2153  	}
2eac189bb059d31 Chuck Lever 2026-04-19  2154  	spin_unlock(&nn->client_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2155  }
2eac189bb059d31 Chuck Lever 2026-04-19  2156  
2eac189bb059d31 Chuck Lever 2026-04-19  2157  static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
2eac189bb059d31 Chuck Lever 2026-04-19  2158  					     const struct path *path,
2eac189bb059d31 Chuck Lever 2026-04-19  2159  					     unsigned int sc_types)
2eac189bb059d31 Chuck Lever 2026-04-19  2160  {
2eac189bb059d31 Chuck Lever 2026-04-19  2161  	unsigned long id = 0;
2eac189bb059d31 Chuck Lever 2026-04-19  2162  	struct nfs4_stid *stid;
2eac189bb059d31 Chuck Lever 2026-04-19  2163  
2eac189bb059d31 Chuck Lever 2026-04-19  2164  	spin_lock(&clp->cl_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2165  	while ((stid = idr_get_next_ul(&clp->cl_stateids, &id)) != NULL) {
2eac189bb059d31 Chuck Lever 2026-04-19  2166  		if ((stid->sc_type & sc_types) &&
2eac189bb059d31 Chuck Lever 2026-04-19  2167  		    stid->sc_status == 0 &&
2eac189bb059d31 Chuck Lever 2026-04-19  2168  		    stid->sc_export &&
2eac189bb059d31 Chuck Lever 2026-04-19  2169  		    path_equal(&stid->sc_export->ex_path, path)) {
2eac189bb059d31 Chuck Lever 2026-04-19  2170  			refcount_inc(&stid->sc_count);
2eac189bb059d31 Chuck Lever 2026-04-19  2171  			break;
2eac189bb059d31 Chuck Lever 2026-04-19  2172  		}
2eac189bb059d31 Chuck Lever 2026-04-19  2173  		id++;
2eac189bb059d31 Chuck Lever 2026-04-19  2174  	}
2eac189bb059d31 Chuck Lever 2026-04-19  2175  	spin_unlock(&clp->cl_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2176  	return stid;
2eac189bb059d31 Chuck Lever 2026-04-19  2177  }
2eac189bb059d31 Chuck Lever 2026-04-19  2178  
2eac189bb059d31 Chuck Lever 2026-04-19  2179  /**
2eac189bb059d31 Chuck Lever 2026-04-19  2180   * nfsd4_revoke_export_states - revoke nfsv4 states acquired through an export
2eac189bb059d31 Chuck Lever 2026-04-19  2181   * @nn:   used to identify instance of nfsd (there is one per net namespace)
2eac189bb059d31 Chuck Lever 2026-04-19  2182   * @path: export path whose states should be revoked
2eac189bb059d31 Chuck Lever 2026-04-19  2183   *
2eac189bb059d31 Chuck Lever 2026-04-19  2184   * All nfs4 states (open, lock, delegation, layout) acquired through any
2eac189bb059d31 Chuck Lever 2026-04-19  2185   * export matching @path are revoked, regardless of which client holds
2eac189bb059d31 Chuck Lever 2026-04-19  2186   * them.  Matching is by path identity (dentry + vfsmount), so multiple
2eac189bb059d31 Chuck Lever 2026-04-19  2187   * svc_export objects for the same path -- one per auth_domain -- are
2eac189bb059d31 Chuck Lever 2026-04-19  2188   * handled correctly.
2eac189bb059d31 Chuck Lever 2026-04-19  2189   *
2eac189bb059d31 Chuck Lever 2026-04-19  2190   * Userspace (exportfs -u) sends this after removing the last client
2eac189bb059d31 Chuck Lever 2026-04-19  2191   * for a path, enabling the underlying filesystem to be unmounted.
5f367f05481d56b Chuck Lever 2026-06-13  2192   *
0ffc313d018bbd0 Jeff Layton 2026-09-22  2193   * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
2f3e6638aebc0ab Chuck Lever 2026-06-21  2194   *          that window nn->conf_id_hashtbl is unallocated or freed,
2f3e6638aebc0ab Chuck Lever 2026-06-21  2195   *          so the walk would dereference a NULL or dangling pointer.
2eac189bb059d31 Chuck Lever 2026-04-19  2196   */
2eac189bb059d31 Chuck Lever 2026-04-19  2197  void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
2eac189bb059d31 Chuck Lever 2026-04-19  2198  {
2eac189bb059d31 Chuck Lever 2026-04-19  2199  	unsigned int idhashval;
2eac189bb059d31 Chuck Lever 2026-04-19  2200  	unsigned int sc_types;
2eac189bb059d31 Chuck Lever 2026-04-19  2201  
0ffc313d018bbd0 Jeff Layton 2026-09-22 @2202  	lockdep_assert_held(&nn->nfsd_mutex);
5f367f05481d56b Chuck Lever 2026-06-13  2203  
2eac189bb059d31 Chuck Lever 2026-04-19  2204  	sc_types = SC_TYPE_OPEN | SC_TYPE_LOCK | SC_TYPE_DELEG | SC_TYPE_LAYOUT;
2eac189bb059d31 Chuck Lever 2026-04-19  2205  
2eac189bb059d31 Chuck Lever 2026-04-19  2206  	spin_lock(&nn->client_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2207  	for (idhashval = 0; idhashval < CLIENT_HASH_SIZE; idhashval++) {
2eac189bb059d31 Chuck Lever 2026-04-19  2208  		struct list_head *head = &nn->conf_id_hashtbl[idhashval];
2eac189bb059d31 Chuck Lever 2026-04-19  2209  		struct nfs4_client *clp;
2eac189bb059d31 Chuck Lever 2026-04-19  2210  	retry:
2eac189bb059d31 Chuck Lever 2026-04-19  2211  		list_for_each_entry(clp, head, cl_idhash) {
2108de53568a649 Chuck Lever 2026-07-09  2212  			struct nfs4_stid *stid;
2108de53568a649 Chuck Lever 2026-07-09  2213  
2108de53568a649 Chuck Lever 2026-07-09  2214  			/* Skip or pin clp as in nfsd4_revoke_states(). */
2108de53568a649 Chuck Lever 2026-07-09  2215  			if (is_client_expired(clp))
2108de53568a649 Chuck Lever 2026-07-09  2216  				continue;
2108de53568a649 Chuck Lever 2026-07-09  2217  			stid = find_one_export_stid(clp, path, sc_types);
2eac189bb059d31 Chuck Lever 2026-04-19  2218  			if (stid) {
2108de53568a649 Chuck Lever 2026-07-09  2219  				atomic_inc(&clp->cl_rpc_users);
2eac189bb059d31 Chuck Lever 2026-04-19  2220  				spin_unlock(&nn->client_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2221  				revoke_one_stid(nn, clp, stid);
2eac189bb059d31 Chuck Lever 2026-04-19  2222  				nfs4_put_stid(stid);
2eac189bb059d31 Chuck Lever 2026-04-19  2223  				spin_lock(&nn->client_lock);
2eac189bb059d31 Chuck Lever 2026-04-19  2224  				if (clp->cl_minorversion == 0)
2eac189bb059d31 Chuck Lever 2026-04-19  2225  					nn->nfs40_last_revoke =
2eac189bb059d31 Chuck Lever 2026-04-19  2226  						ktime_get_boottime_seconds();
3308cf3f11ed23c Chuck Lever 2026-07-09  2227  				put_client_no_renew_locked(clp);
2eac189bb059d31 Chuck Lever 2026-04-19  2228  				goto retry;
1ac3629bf012592 NeilBrown   2024-01-30  2229  			}
1ac3629bf012592 NeilBrown   2024-01-30  2230  		}
1ac3629bf012592 NeilBrown   2024-01-30  2231  	}
1ac3629bf012592 NeilBrown   2024-01-30  2232  	spin_unlock(&nn->client_lock);
1ac3629bf012592 NeilBrown   2024-01-30  2233  }
1ac3629bf012592 NeilBrown   2024-01-30  2234  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
