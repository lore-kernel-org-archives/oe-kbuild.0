Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766554;
	b=ZUc1PtKQIXFmbMeiEN1PNyy8alSkX74tMTZmDlXE0Li+6jp/FQAu+JUwp6dHqbxYjvUz
	 fB203Lx4hCRj2a5tJwz0nyjMfv67erDhbXBzkF43Zy6cx1H1FYhz3vEQJqzWmMnsJuBXG
	 CAwJZQTf4dY2dqZRHo2W/Bv7yAdrym5k09HwJqhvXEbqSccRWwo4mFCL93qW8YQLXvng3
	 1EIDhL3d97CxQg37kopI/0xYrhyiJ3UoQt5pm0ZPWivJQnjNiRA0oXZKdijz35LJBheMf
	 QLu1Hrq2GxAzDr3RmO3T2jpbcIVtFvYhYc9sK9LPUJ9T96P4w3QDg19TF00SLzsCjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766554;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3O4NAvrn7eHO4ftbil9E2cPBmDLQk7KSrVUID5iVIQo=;
	b=XEs01SaBj1cIPe8xH2aamRi8W2Ygq4mWWG+lD7CZC1VpKkIytZUBSJHw9pDnUM6G6CDi
	 G7BfCyhO1Cq2B8O4pWewyz8B5rajeDvHlhEjLoML0bJsGNlu3HIlA4obo9XaI2cG2Yl7e
	 KItL5j6YfHXYO39OYnRvcdRJ9YqxalegtwOxqCrKxmXRiJH/IETO/cEaU3JF5iPtSNFWY
	 asWhHBL8Sf1R42VlaAH6ZbIZoDXiQFNb2W/JiN5tLZ2iq7UtkjfCQEKe9xi3uHPDBnQHP
	 J3LJecVYKwIg9A9HFVs8pgob/eoDttz+Q52xOgP/Ay+zue+cr/P2RhQOWKYiRCqUWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IEseMj/g";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B6A606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 01:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEseMj/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798766553; x=1830302553;
  h=date:from:to:cc:subject:message-id;
  bh=3O4NAvrn7eHO4ftbil9E2cPBmDLQk7KSrVUID5iVIQo=;
  b=IEseMj/goVpJcw/t6Bp3O+a0pbMd8ZfClhI2pSWkChuScCXt1kYrx0T2
   worG7a+TKjTJln31JsX5CSdW8FiRpAcbnGo2r6754j4ckG98rxeUjfqrH
   KbkVMLTRPXTiUsWhkDMHbmH0ZrS732rTFz/Slk0vSdu6rSoZ03MC7Unf9
   R+A8FI7pRdk+Q4gFnMWBjLA2wjBvFal9AZ287stmXxILZ3e75Ca5OuS9T
   yjkP3pa+BXKhUxU/XdSVXuwtuhf0/91NyE/BcmY6NBqQUZ8ei0fNAEC2k
   h3e+oFrNSjxkeQPOF0xtZVyUmF6BZtIWpPEKCiytxPLvlFvIJq4JE2rSz
   A==;
X-CSE-ConnectionGUID: dBj/Ps9eReKgKlb3GROf2w==
X-CSE-MsgGUID: t8K010p5Sy2xQLRyLZTrKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7593192"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7593192"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 17:22:32 -0800
X-CSE-ConnectionGUID: QaJWbPQDTfWVQ5SM17PHJA==
X-CSE-MsgGUID: x006cas1RHK0kvCd1gOBqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17673943"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 31 Dec 2026 17:22:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjRLh-000000000kV-091g;
	Fri, 01 Jan 2027 01:22:29 +0000
Date: Fri, 01 Jan 2027 02:22:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfs4state.c:3237:1-20: cl_id_in_use_locked() asserts
 &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or
 __must_hold_shared(&nn->client_lock); check prototype
Message-ID: <20270101021302.HJK95u7g-lkp@intel.com>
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
TO: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 7dd08e3594f83fbb421459707436eb63412ba4e7 NFSD: Add KUnit tests for the random identifier generators
date:   3 weeks ago
:::::: branch date: 2 hours ago
:::::: commit date: 3 weeks ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101021302.HJK95u7g-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7dd08e3594f8 ("NFSD: Add KUnit tests for the random identifier generators")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101021302.HJK95u7g-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/nfsd/nfs4state.c:593:1-20: find_openstateowner_str() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:5960:1-20: hash_openowner() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:9440:1-20: find_lockowner_str_locked() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:634:1-20: find_writeable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:659:1-20: find_readable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:699:1-20: find_any_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:771:1-20: nfs4_resolve_deny_conflicts_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:799:1-20: __nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:810:1-20: nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1517:1-20: nfs4_delegation_exists() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1548:1-20: hash_delegation_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:5990:1-20: nfsd4_find_existing_open() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
>> fs/nfsd/nfs4state.c:3237:1-20: cl_id_in_use_locked() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock); check prototype
>> fs/nfsd/nfs4state.c:3264:1-20: nfsd4_assign_clid_locked() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock); check prototype
   fs/nfsd/nfs4state.c:4211:1-20: find_confirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4220:1-20: find_unconfirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4232:1-20: find_confirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4239:1-20: find_unconfirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:2141:1-20: nfsd4_revoke_states() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex); check prototype
   fs/nfsd/nfs4state.c:2229:1-20: nfsd4_revoke_export_states() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex); check prototype
   fs/nfsd/nfs4state.c:1124:1-20: nfsd4_unhash_cpntf_state() asserts &nn->s2s_cp_lock is held but lacks __must_hold(&nn->s2s_cp_lock) or __must_hold_shared(&nn->s2s_cp_lock)
   fs/nfsd/nfs4state.c:2045:1-20: revoke_ol_stid() asserts &stp->st_mutex is held but lacks __must_hold(&stp->st_mutex) or __must_hold_shared(&stp->st_mutex)
   fs/nfsd/nfs4state.c:1947:1-20: nfs4_openowner_unhashed() asserts &oo->oo_owner.so_client->cl_lock is held but lacks __must_hold(&oo->oo_owner.so_client->cl_lock) or __must_hold_shared(&oo->oo_owner.so_client->cl_lock)
   fs/nfsd/nfs4state.c:1912:1-20: release_open_stateid_locks() asserts &open_stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&open_stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&open_stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:9521:1-20: find_lock_stateid() asserts &ost->st_stid.sc_client->cl_lock is held but lacks __must_hold(&ost->st_stid.sc_client->cl_lock) or __must_hold_shared(&ost->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1850:1-20: unhash_lock_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1925:1-20: unhash_open_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1779:1-20: unhash_ol_stateid() asserts &stp->st_stateowner->so_client->cl_lock is held but lacks __must_hold(&stp->st_stateowner->so_client->cl_lock) or __must_hold_shared(&stp->st_stateowner->so_client->cl_lock)

vim +3237 fs/nfsd/nfs4state.c

294ac32e99861f6 Jeff Layton 2014-07-30  3226  
640bd06aca2ec7a Chuck Lever 2026-11-10  3227  /*
640bd06aca2ec7a Chuck Lever 2026-11-10  3228   * Unlike find_client_in_id_table(), compare cl_id alone: a random id
640bd06aca2ec7a Chuck Lever 2026-11-10  3229   * that matches a hashed client of another minor version, or one marked
640bd06aca2ec7a Chuck Lever 2026-11-10  3230   * expired but not yet unhashed, is still a collision.
640bd06aca2ec7a Chuck Lever 2026-11-10  3231   */
7dd08e3594f83fb Chuck Lever 2026-11-10  3232  VISIBLE_IF_KUNIT bool cl_id_in_use_locked(struct nfsd_net *nn, u32 id)
640bd06aca2ec7a Chuck Lever 2026-11-10  3233  {
640bd06aca2ec7a Chuck Lever 2026-11-10  3234  	unsigned int idhashval = clientid_hashval(id);
640bd06aca2ec7a Chuck Lever 2026-11-10  3235  	struct nfs4_client *clp;
640bd06aca2ec7a Chuck Lever 2026-11-10  3236  
640bd06aca2ec7a Chuck Lever 2026-11-10 @3237  	lockdep_assert_held(&nn->client_lock);
640bd06aca2ec7a Chuck Lever 2026-11-10  3238  
640bd06aca2ec7a Chuck Lever 2026-11-10  3239  	list_for_each_entry(clp, &nn->conf_id_hashtbl[idhashval], cl_idhash)
640bd06aca2ec7a Chuck Lever 2026-11-10  3240  		if (clp->cl_clientid.cl_id == id)
640bd06aca2ec7a Chuck Lever 2026-11-10  3241  			return true;
640bd06aca2ec7a Chuck Lever 2026-11-10  3242  	list_for_each_entry(clp, &nn->unconf_id_hashtbl[idhashval], cl_idhash)
640bd06aca2ec7a Chuck Lever 2026-11-10  3243  		if (clp->cl_clientid.cl_id == id)
640bd06aca2ec7a Chuck Lever 2026-11-10  3244  			return true;
640bd06aca2ec7a Chuck Lever 2026-11-10  3245  	return false;
640bd06aca2ec7a Chuck Lever 2026-11-10  3246  }
7dd08e3594f83fb Chuck Lever 2026-11-10  3247  EXPORT_SYMBOL_IF_KUNIT(cl_id_in_use_locked);
640bd06aca2ec7a Chuck Lever 2026-11-10  3248  
640bd06aca2ec7a Chuck Lever 2026-11-10  3249  /*
640bd06aca2ec7a Chuck Lever 2026-11-10  3250   * The caller inserts @clp with add_to_unconfirmed() under the same
640bd06aca2ec7a Chuck Lever 2026-11-10  3251   * hold of client_lock, so no other client can take the chosen id
640bd06aca2ec7a Chuck Lever 2026-11-10  3252   * first. When @conf holds a verifier matching @verf, SETCLIENTID fills
640bd06aca2ec7a Chuck Lever 2026-11-10  3253   * cl_id from @conf with copy_clid() instead, so no random id is
640bd06aca2ec7a Chuck Lever 2026-11-10  3254   * assigned.
640bd06aca2ec7a Chuck Lever 2026-11-10  3255   */
7dd08e3594f83fb Chuck Lever 2026-11-10  3256  VISIBLE_IF_KUNIT __be32 nfsd4_assign_clid_locked(struct nfs4_client *clp,
640bd06aca2ec7a Chuck Lever 2026-11-10  3257  						 struct nfsd_net *nn,
640bd06aca2ec7a Chuck Lever 2026-11-10  3258  						 struct nfs4_client *conf,
640bd06aca2ec7a Chuck Lever 2026-11-10  3259  						 nfs4_verifier *verf)
640bd06aca2ec7a Chuck Lever 2026-11-10  3260  {
640bd06aca2ec7a Chuck Lever 2026-11-10  3261  	u32 id;
640bd06aca2ec7a Chuck Lever 2026-11-10  3262  	int i;
640bd06aca2ec7a Chuck Lever 2026-11-10  3263  
640bd06aca2ec7a Chuck Lever 2026-11-10 @3264  	lockdep_assert_held(&nn->client_lock);
640bd06aca2ec7a Chuck Lever 2026-11-10  3265  
640bd06aca2ec7a Chuck Lever 2026-11-10  3266  	if (conf && same_verf(&conf->cl_verifier, verf))
640bd06aca2ec7a Chuck Lever 2026-11-10  3267  		return nfs_ok;
640bd06aca2ec7a Chuck Lever 2026-11-10  3268  
640bd06aca2ec7a Chuck Lever 2026-11-10  3269  	for (i = 0; i < NFSD4_RANDOM_RETRIES; i++) {
7dd08e3594f83fb Chuck Lever 2026-11-10  3270  		id = nfsd4_get_random_u32() & ~NFSD4_CPNTF_CLID_BIT;
640bd06aca2ec7a Chuck Lever 2026-11-10  3271  		if (!cl_id_in_use_locked(nn, id)) {
640bd06aca2ec7a Chuck Lever 2026-11-10  3272  			clp->cl_clientid.cl_id = id;
640bd06aca2ec7a Chuck Lever 2026-11-10  3273  			return nfs_ok;
640bd06aca2ec7a Chuck Lever 2026-11-10  3274  		}
640bd06aca2ec7a Chuck Lever 2026-11-10  3275  	}
640bd06aca2ec7a Chuck Lever 2026-11-10  3276  	pr_warn_ratelimited("NFSD: no unused clientid after %d tries\n",
640bd06aca2ec7a Chuck Lever 2026-11-10  3277  			    NFSD4_RANDOM_RETRIES);
640bd06aca2ec7a Chuck Lever 2026-11-10  3278  	return nfserr_jukebox;
640bd06aca2ec7a Chuck Lever 2026-11-10  3279  }
7dd08e3594f83fb Chuck Lever 2026-11-10  3280  EXPORT_SYMBOL_IF_KUNIT(nfsd4_assign_clid_locked);
640bd06aca2ec7a Chuck Lever 2026-11-10  3281  

:::::: The code at line 3237 was first introduced by commit
:::::: 640bd06aca2ec7a3b3cedbcd37e588c925603e1e NFSD: Generate the clientid at random instead of from a counter

:::::: TO: Chuck Lever <cel@kernel.org>
:::::: CC: Chuck Lever <cel@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
