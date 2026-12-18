Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596361;
	b=T2rt80zvV8T0zX0+Mb2wJ9PU+WPmlsAHOk0JYPfKBykMZV5N4rpBERsQEOA/pL2CsyBp
	 L9vXbTOLpzEJ09wUsNml0NfEe/wGvdpaUtcHCGhJmuRcghaNfju6JX836/eSotN/dlnil
	 8F2sq9uWn4jVqoFD2jWY9J2MUZ+mNmVfCKv5ziHNu5uDhbG7DLnXKH1QZnK3V6Y2AABw5
	 tM6DV/FLIO6aGGixnaLKO0HN2SYufIkNVSyygLf1/sQbae1inGajhO7+0E2+cH4AfeR8y
	 ylBiZQ34LTrBbVWj8WkZj2mDy3ctlP5420bfps/KIhLJktvQmkEo/nF6hLlUQqXg4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596361;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=49F5oDUZYelM38rMdXjM1bugqU89tTnzzszlzpIJpOc=;
	b=bPxnm+xVCY3Sw/57Wb8YV7NAxMIaiWzAgT9ZPAII10hv64UWFNKUKfeJG7ZG5bu0ZgKT
	 LAcjXob8V23H8QBX+tpA/41GQv98Un8QV9bxvMAE7j1QzchP+m7mVvZvCZh/Ig5gkg7db
	 jQA2KCwqC03zth1WFzTTxPrTLer40KhVGtX2aiRQcTp7TRUcIrzlG0dmvwHlN8ihLJq5t
	 soUAWZVfoaJ62moQZoiLwFGyf5/pi1NGSY6bY5MsYxSSKstOsEDAWzCA8WF2zCRngC6UV
	 Q9xYCuAD3FIL9/U9NtZw3zWT0LA9E4z9opQJYOw3GZXUDiwhtqJWiIYq1lRd9fAu2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0Q3jVEv;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D526A606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 12:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D526A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0Q3jVEv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596361; x=1829132361;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=49F5oDUZYelM38rMdXjM1bugqU89tTnzzszlzpIJpOc=;
  b=R0Q3jVEv5vqSohQsg6HDibCUzdPvKOlpTnXPLHK7YbTj8Pj8GtjrVBo2
   OLsq60gLQZRmygLUR/vbVXmD8xVoPAQ72IMllJn5Ty2M2FTNXHovvIRD9
   qMh+Rltj7K7FOI1dQNrHihcX2eemrAuJTyzUczwCe35inPd3ffPqnmyfV
   5O5yve3FM58yOCIw6fSrjXgP5C+IuQfkw/7uCTJ+TeyvCelHpm9ewbYQR
   H1B9zi29eWPJJ7VbIK7vOU7FxW5+W/m0TR+E8q/8e9VynZxh23ypi131/
   CXSwrZlQJtd9IT2iYzXZqu3hR/c1a/bzcSLRmA+fvWdR6P04XegVRUeW4
   g==;
X-CSE-ConnectionGUID: dsSQyFRcSWKnrvpAHzTDDA==
X-CSE-MsgGUID: evdhnnHCRACDTJjsSC8ckg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6637251"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6637251"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:19:02 -0800
X-CSE-ConnectionGUID: QRWMv3C5QyO4WNueygDvYA==
X-CSE-MsgGUID: Jsmus0gASHa1cAY60JN4/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18012736"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 18 Dec 2026 04:18:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWvJ-000000004bR-1csI;
	Fri, 18 Dec 2026 12:18:57 +0000
Date: Fri, 18 Dec 2026 13:18:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
Message-ID: <20261218131357.HRA5SDyl-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261211202902.344975-2-erin.kalouskova@nic.cz>
References: <20261211202902.344975-2-erin.kalouskova@nic.cz>
TO: "Erin Kalousková" <erin.kalouskova@nic.cz>
TO: Christian Brauner <brauner@kernel.org>
TO: viro@zeniv.linux.org.uk
TO: jack@suse.cz
CC: linux-fsdevel@vger.kernel.org
CC: "Erin Kalousková" <erin.kalouskova@nic.cz>

Hi Erin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on shuah-kselftest/next]
[also build test WARNING on brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Erin-Kalouskov/fs-introduce-explicit-STATMOUNT_BY_NS_FD-flag/20261211-212900
base:   https://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest.git next
patch link:    https://lore.kernel.org/r/20261211202902.344975-2-erin.kalouskova%40nic.cz
patch subject: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: riscv-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261218/20261218131357.HRA5SDyl-lkp@intel.com/config)
compiler: riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218131357.HRA5SDyl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218131357.HRA5SDyl-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from empty_mntns_test.c:23:
   empty_mntns.h: In function 'count_mounts':
   empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns_test.c: In function 'empty_mntns_listmount_single_entry':
   empty_mntns_test.c:441:56: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                        ^~~~
         |                                                        |
         |                                                        uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   empty_mntns_test.c:441:62: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                              ^~
         |                                                              |
         |                                                              int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   empty_mntns_test.c:441:29: error: too few arguments to function 'listmount'
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                             ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns.h: In function 'count_mounts':
>> empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^
--
   In file included from overmount_chroot_test.c:34:
   empty_mntns.h: In function 'count_mounts':
   empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
>> empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^
--
   In file included from clone3_empty_mntns_test.c:30:
   empty_mntns.h: In function 'count_mounts':
   empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   clone3_empty_mntns_test.c: In function 'clone3_empty_mntns_listmount_single_entry':
   clone3_empty_mntns_test.c:553:64: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                                ^~~~
         |                                                                |
         |                                                                uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   clone3_empty_mntns_test.c:553:70: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                                      ^~
         |                                                                      |
         |                                                                      int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   clone3_empty_mntns_test.c:553:37: error: too few arguments to function 'listmount'
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                     ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns.h: In function 'count_mounts':
>> empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
