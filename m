Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446502;
	b=mdq2Zu6GNM05BUQ9ST3sHXzqQOhsDzMbWrcAnGvEoqEFoSUf7Osm4AX9tIRwtPtedoKY
	 e3UcC14NCIp8OpWgR2JAob89DZFJmPjPOONVKX0QgGsAjbdInHn4psQSMm+3QaRk62oYm
	 scGb82Zn8KZP4V+puQPLc180EakBwen4NjV9QKRcCwvNWQ6mPOD/0jGpoXR/uuiivzFCk
	 38nTaLFk6svms7UIwm6QRIdEXzrlpeG8kGN/GnnXeqSxgzdssiQ5HlV/hcE4V+m4yalLx
	 k9LDRbTCsBHaEhoOBFw8iY2rVTqno3rNm/Fy0KVc2VE6eaegYMTdAxYsW9teC7qAi8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WjsfnG4/v4ppF+KABjcOx5bto3ObrMkDwKhKvsRxqPE=;
	b=e09SaQo9MFkTvSHdERECOenpVn7Ca+PKMI6EblQGi+hwBlOvrc8rz1VjmsqNfnDyFPs9
	 E69S63d27/nFMaDgjZMLqQR4T9Zv2WtPawg6fpJFd9MnIUzAo/zU3h7XNOUU+EVTk9Ob5
	 hKzQTJfCNNuf4uyVvk5dTqZQju8qpHQ48ClgOsw4kcYm0gaknK44nQvQZs/PpNxLodyH0
	 IC3GPDjUhm6iMf8k0RCY8ZNixYNYMSqOW1ajiQt1gyUfJHXUBHGIOipzjoIinv0e+oiiY
	 crOqvpodU8uvv2WGESsWo/1M3XgVaDecKfNUr3fpxhZI6Q+E5IIHZiApCaCjws03wRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmnCpMyq;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E063606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 08:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E063606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmnCpMyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798446500; x=1829982500;
  h=date:from:to:cc:subject:message-id;
  bh=WjsfnG4/v4ppF+KABjcOx5bto3ObrMkDwKhKvsRxqPE=;
  b=lmnCpMyqmGPe/aNf3jGhIFCb38w4A3g8e8KUPQMSZKVQ0cFC13WRmKVT
   fUVAKtk0KmAvp/wq7vCqlNDlSgvixDQLUk6h+qYxRN+ON+CUMUeC6dOoJ
   lheNclVxosslmqQt454bnesDt61iUdD4y5s66OtiNO3j+M1KFxYnplCok
   5Rn+NrHgXkXSPZk6G9wfneBMnDKzUcTMuv1oAuJGQ4O/vdOj00QdX4kmR
   fevhwK/0F9tM/8atqegmsnPN+8DSas5S5vG50XYL0LbG+0m6/0Pm8jt+E
   kb2SmTGpu7K2NU7aTZuGIv0H4HrMj3cTXAYeRD+dCILH96nanIFp+99dF
   Q==;
X-CSE-ConnectionGUID: vpLfoJaQThOSbcuBJgHG9A==
X-CSE-MsgGUID: BN1qhzIBSk+Yi7hXDUCJcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7403829"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7403829"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 00:28:19 -0800
X-CSE-ConnectionGUID: a0aawLCSSwOXMgoFIk9Kyg==
X-CSE-MsgGUID: tO8XLyjjSpG6W6Ng3Cm8NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20126587"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 28 Dec 2026 00:28:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi65Y-000000003fP-16AU;
	Mon, 28 Dec 2026 08:28:16 +0000
Date: Mon, 28 Dec 2026 09:27:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: lib/dynamic_debug.c:186:1-20: ddebug_change() asserts
 &ddebug_lock is held but lacks __must_hold(&ddebug_lock) or
 __must_hold_shared(&ddebug_lock)
Message-ID: <20261228092204.awGSwi6F-lkp@intel.com>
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
TO: Jim Cromie <jim.cromie@gmail.com>
CC: Peter Zijlstra <peterz@infradead.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: efd7b1d2a32959c3a1d58e3c6b78379979c69d24 dyndbg: Batch static branch updates across queries
date:   13 days ago
:::::: branch date: 4 days ago
:::::: commit date: 13 days ago
config: powerpc64-randconfig-r2111-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228092204.awGSwi6F-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: efd7b1d2a329 ("dyndbg: Batch static branch updates across queries")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228092204.awGSwi6F-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/dynamic_debug.c:186:1-20: ddebug_change() asserts &ddebug_lock is held but lacks __must_hold(&ddebug_lock) or __must_hold_shared(&ddebug_lock)

vim +186 lib/dynamic_debug.c

a4a2a427413e350 Jim Cromie      2022-09-04  167  
a4a2a427413e350 Jim Cromie      2022-09-04  168  #define __outvar /* filled by callee */
e9d376f0fa66bd6 Jason Baron     2009-02-05  169  /*
85f7f6c0edb8414 Jim Cromie      2011-12-19  170   * Search the tables for _ddebug's which match the given `query' and
85f7f6c0edb8414 Jim Cromie      2011-12-19  171   * apply the `flags' and `mask' to them.  Returns number of matching
85f7f6c0edb8414 Jim Cromie      2011-12-19  172   * callsites, normally the same as number of changes.  If verbose,
efd7b1d2a32959c Jim Cromie      2026-12-12  173   * logs the changes.  Caller must hold ddebug_lock.
e9d376f0fa66bd6 Jason Baron     2009-02-05  174   */
85f7f6c0edb8414 Jim Cromie      2011-12-19  175  static int ddebug_change(const struct ddebug_query *query,
84da83a6ffc0b73 Jim Cromie      2020-07-19  176  			 struct flag_settings *modifiers)
e9d376f0fa66bd6 Jason Baron     2009-02-05  177  {
e9d376f0fa66bd6 Jason Baron     2009-02-05  178  	int i;
e9d376f0fa66bd6 Jason Baron     2009-02-05  179  	struct ddebug_table *dt;
e9d376f0fa66bd6 Jason Baron     2009-02-05  180  	unsigned int newflags;
e9d376f0fa66bd6 Jason Baron     2009-02-05  181  	unsigned int nfound = 0;
bfa3ca448e81645 Jim Cromie      2022-09-04  182  	struct flagsbuf fbuf, nbuf;
a4a2a427413e350 Jim Cromie      2022-09-04  183  	struct ddebug_class_map *map = NULL;
a4a2a427413e350 Jim Cromie      2022-09-04  184  	int __outvar valid_class;
e9d376f0fa66bd6 Jason Baron     2009-02-05  185  
efd7b1d2a32959c Jim Cromie      2026-12-12 @186  	lockdep_assert_held(&ddebug_lock);
efd7b1d2a32959c Jim Cromie      2026-12-12  187  
e9d376f0fa66bd6 Jason Baron     2009-02-05  188  	/* search for matching ddebugs */
e9d376f0fa66bd6 Jason Baron     2009-02-05  189  	list_for_each_entry(dt, &ddebug_tables, link) {
e9d376f0fa66bd6 Jason Baron     2009-02-05  190  
e9d376f0fa66bd6 Jason Baron     2009-02-05  191  		/* match against the module name */
578b1e0701af34f Changbin Du     2014-01-23  192  		if (query->module &&
578b1e0701af34f Changbin Du     2014-01-23  193  		    !match_wildcard(query->module, dt->mod_name))
e9d376f0fa66bd6 Jason Baron     2009-02-05  194  			continue;
e9d376f0fa66bd6 Jason Baron     2009-02-05  195  
a4a2a427413e350 Jim Cromie      2022-09-04  196  		if (query->class_string) {
a4a2a427413e350 Jim Cromie      2022-09-04  197  			map = ddebug_find_valid_class(dt, query->class_string, &valid_class);
a4a2a427413e350 Jim Cromie      2022-09-04  198  			if (!map)
a4a2a427413e350 Jim Cromie      2022-09-04  199  				continue;
a4a2a427413e350 Jim Cromie      2022-09-04  200  		} else {
a4a2a427413e350 Jim Cromie      2022-09-04  201  			/* constrain query, do not touch class'd callsites */
a4a2a427413e350 Jim Cromie      2022-09-04  202  			valid_class = _DPRINTK_CLASS_DFLT;
a4a2a427413e350 Jim Cromie      2022-09-04  203  		}
a4a2a427413e350 Jim Cromie      2022-09-04  204  
e9d376f0fa66bd6 Jason Baron     2009-02-05  205  		for (i = 0; i < dt->num_ddebugs; i++) {
e9d376f0fa66bd6 Jason Baron     2009-02-05  206  			struct _ddebug *dp = &dt->ddebugs[i];
e9d376f0fa66bd6 Jason Baron     2009-02-05  207  
a4a2a427413e350 Jim Cromie      2022-09-04  208  			/* match site against query-class */
a4a2a427413e350 Jim Cromie      2022-09-04  209  			if (dp->class_id != valid_class)
a4a2a427413e350 Jim Cromie      2022-09-04  210  				continue;
a4a2a427413e350 Jim Cromie      2022-09-04  211  
e9d376f0fa66bd6 Jason Baron     2009-02-05  212  			/* match against the source filename */
d6a238d25014d0f Jim Cromie      2011-12-19  213  			if (query->filename &&
578b1e0701af34f Changbin Du     2014-01-23  214  			    !match_wildcard(query->filename, dp->filename) &&
578b1e0701af34f Changbin Du     2014-01-23  215  			    !match_wildcard(query->filename,
578b1e0701af34f Changbin Du     2014-01-23  216  					   kbasename(dp->filename)) &&
578b1e0701af34f Changbin Du     2014-01-23  217  			    !match_wildcard(query->filename,
578b1e0701af34f Changbin Du     2014-01-23  218  					   trim_prefix(dp->filename)))
e9d376f0fa66bd6 Jason Baron     2009-02-05  219  				continue;
e9d376f0fa66bd6 Jason Baron     2009-02-05  220  
e9d376f0fa66bd6 Jason Baron     2009-02-05  221  			/* match against the function */
d6a238d25014d0f Jim Cromie      2011-12-19  222  			if (query->function &&
578b1e0701af34f Changbin Du     2014-01-23  223  			    !match_wildcard(query->function, dp->function))
e9d376f0fa66bd6 Jason Baron     2009-02-05  224  				continue;
e9d376f0fa66bd6 Jason Baron     2009-02-05  225  
e9d376f0fa66bd6 Jason Baron     2009-02-05  226  			/* match against the format */
4b334484fa7f44b Jim Cromie      2020-07-19  227  			if (query->format) {
4b334484fa7f44b Jim Cromie      2020-07-19  228  				if (*query->format == '^') {
4b334484fa7f44b Jim Cromie      2020-07-19  229  					char *p;
4b334484fa7f44b Jim Cromie      2020-07-19  230  					/* anchored search. match must be at beginning */
4b334484fa7f44b Jim Cromie      2020-07-19  231  					p = strstr(dp->format, query->format+1);
4b334484fa7f44b Jim Cromie      2020-07-19  232  					if (p != dp->format)
4b334484fa7f44b Jim Cromie      2020-07-19  233  						continue;
4b334484fa7f44b Jim Cromie      2020-07-19  234  				} else if (!strstr(dp->format, query->format))
e9d376f0fa66bd6 Jason Baron     2009-02-05  235  					continue;
4b334484fa7f44b Jim Cromie      2020-07-19  236  			}
e9d376f0fa66bd6 Jason Baron     2009-02-05  237  
e9d376f0fa66bd6 Jason Baron     2009-02-05  238  			/* match against the line number range */
e9d376f0fa66bd6 Jason Baron     2009-02-05  239  			if (query->first_lineno &&
e9d376f0fa66bd6 Jason Baron     2009-02-05  240  			    dp->lineno < query->first_lineno)
e9d376f0fa66bd6 Jason Baron     2009-02-05  241  				continue;
e9d376f0fa66bd6 Jason Baron     2009-02-05  242  			if (query->last_lineno &&
e9d376f0fa66bd6 Jason Baron     2009-02-05  243  			    dp->lineno > query->last_lineno)
e9d376f0fa66bd6 Jason Baron     2009-02-05  244  				continue;
e9d376f0fa66bd6 Jason Baron     2009-02-05  245  
e9d376f0fa66bd6 Jason Baron     2009-02-05  246  			nfound++;
e9d376f0fa66bd6 Jason Baron     2009-02-05  247  
84da83a6ffc0b73 Jim Cromie      2020-07-19  248  			newflags = (dp->flags & modifiers->mask) | modifiers->flags;
e9d376f0fa66bd6 Jason Baron     2009-02-05  249  			if (newflags == dp->flags)
e9d376f0fa66bd6 Jason Baron     2009-02-05  250  				continue;
e9666d10a5677a4 Masahiro Yamada 2018-12-31  251  #ifdef CONFIG_JUMP_LABEL
9049fc745300c5e Jason Baron     2016-08-03  252  			if (dp->flags & _DPRINTK_FLAGS_PRINT) {
ee879be38bc87f8 Jim Cromie      2022-09-04  253  				if (!(newflags & _DPRINTK_FLAGS_PRINT))
9049fc745300c5e Jason Baron     2016-08-03  254  					static_branch_disable(&dp->key.dd_key_true);
ee879be38bc87f8 Jim Cromie      2022-09-04  255  			} else if (newflags & _DPRINTK_FLAGS_PRINT) {
9049fc745300c5e Jason Baron     2016-08-03  256  				static_branch_enable(&dp->key.dd_key_true);
ee879be38bc87f8 Jim Cromie      2022-09-04  257  			}
9049fc745300c5e Jason Baron     2016-08-03  258  #endif
bfa3ca448e81645 Jim Cromie      2022-09-04  259  			v4pr_info("changed %s:%d [%s]%s %s => %s\n",
2b6783191da7211 Jim Cromie      2011-12-19  260  				  trim_prefix(dp->filename), dp->lineno,
e9d376f0fa66bd6 Jason Baron     2009-02-05  261  				  dt->mod_name, dp->function,
bfa3ca448e81645 Jim Cromie      2022-09-04  262  				  ddebug_describe_flags(dp->flags, &fbuf),
bfa3ca448e81645 Jim Cromie      2022-09-04  263  				  ddebug_describe_flags(newflags, &nbuf));
bfa3ca448e81645 Jim Cromie      2022-09-04  264  			dp->flags = newflags;
e9d376f0fa66bd6 Jason Baron     2009-02-05  265  		}
e9d376f0fa66bd6 Jason Baron     2009-02-05  266  	}
e9d376f0fa66bd6 Jason Baron     2009-02-05  267  
e9d376f0fa66bd6 Jason Baron     2009-02-05  268  	if (!nfound && verbose)
4ad275e5cb576fa Joe Perches     2011-08-11  269  		pr_info("no matches for query\n");
85f7f6c0edb8414 Jim Cromie      2011-12-19  270  
85f7f6c0edb8414 Jim Cromie      2011-12-19  271  	return nfound;
e9d376f0fa66bd6 Jason Baron     2009-02-05  272  }
e9d376f0fa66bd6 Jason Baron     2009-02-05  273  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
