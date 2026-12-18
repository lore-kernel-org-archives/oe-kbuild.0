Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580676;
	b=I1SWGXSm77VG+81Eq/MQsgJrjguQbxvomE9Ng8WSbTV66iDBFDCWuhIuFOtnx0eepLsO
	 8zi6m2MbqSxsfe1dlqHVAi+bjm8h2de8goaLOYMVEtvwfrRzDmi4QBdNXoZpLRXM85GvO
	 qE15bcDejYJK6fhyId9NdIrwgm7OQLWqH2bBQ5zQ3/VOXJgbe1vFNqcvE5W+FLE62hGmK
	 CTHGtsEbOiNGMdOFUL6Q6lK2C1dLMJLz55SDDuDnnaB6FuKZZBFW/TgN1Z+fIJ3S1wWjF
	 7IX+fjSZs5cOn+/nyIfh8pgHN/0B7XgYvVyGfyEWqhHD1s/ecd8HyRWSQg/K3Y41aug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=IL1Os+TeBD4MRLHOEwn31C/kgj/oySkjwcmiQl+oaL8=;
	b=SOW6KYgaJPnEycmrS7s7nGt+5vVEMsa8TgxSjK5mlbeKoPuVMj88qxt3CX/iZqDIK6U2
	 rik8dia7y4P2gNg4sS5FCZcSrj9gDrHNmgsYmEQ0IuwI2vPdIvvcyooOuk7Py6Ap1ynDu
	 tf3AZ4debTKi4VavrGYUuK8G8Ki6M+6R59UOrNm/63CNSaSwwTjgtoYosyMMqRp7405ff
	 EuAbVZ6naYLbuBadJd0fLMlw5MJfbW4h9ybZYBwTDY3B5JJ1SLB9D+Qf9MjeEu+0SF400
	 5DnhfhlZKMec5TD/VE3QjpQ74/47qgZXm/vJQ/lH/Z+TRIuzmiO0VzSlAqIh1ML3Ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kh7wCrN7;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3619606A331
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 07:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3619606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kh7wCrN7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580676; x=1829116676;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=IL1Os+TeBD4MRLHOEwn31C/kgj/oySkjwcmiQl+oaL8=;
  b=Kh7wCrN7mLZIyLp0HM8hBX3svcEAZeeUljhn9yNitkCwDMDuRXweeKVQ
   7XnmNeueV9/e1l9BsESiHDKdMUsbkoWsUVnK/W77o2BiZGKfrqvjiE2P9
   A7f5h0YCd5pNj6PT6YdN4NpjV0jn2abUIyRGQ6AXLx4m6p+bmKGVSaNJx
   kAGk1ofYfNpdiBruR3lmuNs5IHwLgVg6UUKJVvCLzvbKz9XRLIjKwJRgh
   pDSM9tsLBmyuO6n+Xp9PAj2LduXsPNUJV+KYscWYSv+kMeAnH1NxAdfSP
   0gMap5LyZ+urDLEDZVOF41g/Y/14vP6q1WTdXEiuM7dcVABstxCJKa4Nj
   w==;
X-CSE-ConnectionGUID: CIYSPQ6vQsCILS8HHz4SOA==
X-CSE-MsgGUID: fDETequzT2GbQNKG9BaCnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739038"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739038"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:57:55 -0800
X-CSE-ConnectionGUID: /I9ho8wHR+OaLO/qRz2F+Q==
X-CSE-MsgGUID: FDFjzh7UQreDClBI9vH67w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17944903"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 17 Dec 2026 23:57:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSqc-000000004V1-36aM;
	Fri, 18 Dec 2026 07:57:50 +0000
Date: Fri, 18 Dec 2026 08:57:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
Message-ID: <20261218084913.YirkJ4sv-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on shuah-kselftest/next]
[also build test ERROR on shuah-kselftest/fixes brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Erin-Kalouskov/fs-introduce-explicit-STATMOUNT_BY_NS_FD-flag/20261211-212900
base:   https://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest.git next
patch link:    https://lore.kernel.org/r/20261211202902.344975-2-erin.kalouskova%40nic.cz
patch subject: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261218/20261218084913.YirkJ4sv-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218084913.YirkJ4sv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218084913.YirkJ4sv-lkp@intel.com/

All errors (new ones prefixed by >>):

   open_tree_ns_test.c: In function 'dump_mounts':
>> open_tree_ns_test.c:84:56: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      84 |         nr_mounts = listmount(LSMT_ROOT, mnt_ns_id, 0, list, 256, 0);
         |                                                        ^~~~
         |                                                        |
         |                                                        uint64_t * {aka long unsigned int *}
   In file included from open_tree_ns_test.c:28:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> open_tree_ns_test.c:84:62: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      84 |         nr_mounts = listmount(LSMT_ROOT, mnt_ns_id, 0, list, 256, 0);
         |                                                              ^~~
         |                                                              |
         |                                                              int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> open_tree_ns_test.c:84:21: error: too few arguments to function 'listmount'
      84 |         nr_mounts = listmount(LSMT_ROOT, mnt_ns_id, 0, list, 256, 0);
         |                     ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   open_tree_ns_test.c: In function 'open_tree_ns_create_namespace':
   open_tree_ns_test.c:251:56: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     251 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                        ^~~~
         |                                                        |
         |                                                        uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   open_tree_ns_test.c:251:62: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     251 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                              ^~~
         |                                                              |
         |                                                              int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   open_tree_ns_test.c:251:21: error: too few arguments to function 'listmount'
     251 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                     ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   open_tree_ns_test.c: In function 'open_tree_ns_verify_mount_properties':
   open_tree_ns_test.c:321:56: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     321 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                        ^~~~
         |                                                        |
         |                                                        uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   open_tree_ns_test.c:321:62: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     321 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                              ^~~
         |                                                              |
         |                                                              int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   open_tree_ns_test.c:321:21: error: too few arguments to function 'listmount'
     321 |         nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                     ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   open_tree_ns_test.c: In function 'open_tree_ns_userns_create_in_userns':
   open_tree_ns_test.c:480:64: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     480 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                                ^~~~
         |                                                                |
         |                                                                uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   open_tree_ns_test.c:480:70: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     480 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                                      ^~~
         |                                                                      |
         |                                                                      int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   open_tree_ns_test.c:480:29: error: too few arguments to function 'listmount'
     480 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                             ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   open_tree_ns_test.c: In function 'open_tree_ns_userns_recursive_in_userns':
   open_tree_ns_test.c:640:64: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     640 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                                ^~~~
         |                                                                |
         |                                                                uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
   open_tree_ns_test.c:640:70: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     640 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                                                                      ^~~
         |                                                                      |
         |                                                                      int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
   open_tree_ns_test.c:640:29: error: too few arguments to function 'listmount'
     640 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, 0);
         |                             ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   open_tree_ns_test.c: In function 'open_tree_ns_userns_umount_fails_einval':
   open_tree_ns_test.c:715:64: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     715 |                 nr_mounts = listmount(LSMT_ROOT, new_ns_id, 0, list, 256, LISTMOUNT_REVERSE);
--
   mount-notify_test.c: In function 'check_mounted':
>> mount-notify_test.c:230:42: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     230 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |                                          ^~~~
         |                                          |
         |                                          uint64_t * {aka long unsigned int *}
   In file included from mount-notify_test.c:23:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> mount-notify_test.c:230:52: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     230 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |                                                ~~~~^~~
         |                                                    |
         |                                                    size_t {aka long unsigned int}
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'size_t' {aka 'long unsigned int'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> mount-notify_test.c:230:15: error: too few arguments to function 'listmount'
     230 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |               ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
--
   mount-notify_test_ns.c: In function 'check_mounted':
>> mount-notify_test_ns.c:257:42: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     257 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |                                          ^~~~
         |                                          |
         |                                          uint64_t * {aka long unsigned int *}
   In file included from mount-notify_test_ns.c:23:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> mount-notify_test_ns.c:257:52: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     257 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |                                                ~~~~^~~
         |                                                    |
         |                                                    size_t {aka long unsigned int}
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'size_t' {aka 'long unsigned int'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> mount-notify_test_ns.c:257:15: error: too few arguments to function 'listmount'
     257 |         ret = listmount(LSMT_ROOT, 0, 0, list, num + 1, 0);
         |               ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
--
   In file included from empty_mntns_test.c:23:
   empty_mntns.h: In function 'count_mounts':
>> empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns_test.c: In function 'empty_mntns_listmount_single_entry':
>> empty_mntns_test.c:441:56: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                        ^~~~
         |                                                        |
         |                                                        uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> empty_mntns_test.c:441:62: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                              ^~
         |                                                              |
         |                                                              int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> empty_mntns_test.c:441:29: error: too few arguments to function 'listmount'
     441 |                 nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                             ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns.h: In function 'count_mounts':
   empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^
--
   In file included from overmount_chroot_test.c:34:
   empty_mntns.h: In function 'count_mounts':
>> empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^
--
   In file included from clone3_empty_mntns_test.c:30:
   empty_mntns.h: In function 'count_mounts':
>> empty_mntns.h:22:43: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                           ^~~~
         |                                           |
         |                                           uint64_t * {aka long unsigned int *}
   In file included from empty_mntns.h:8:
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> empty_mntns.h:22:49: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                                 |
         |                                                 long unsigned int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'long unsigned int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> empty_mntns.h:22:16: error: too few arguments to function 'listmount'
      22 |         return listmount(LSMT_ROOT, 0, 0, list, sizeof(list) / sizeof(list[0]), 0);
         |                ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   clone3_empty_mntns_test.c: In function 'clone3_empty_mntns_listmount_single_entry':
>> clone3_empty_mntns_test.c:553:64: error: passing argument 4 of 'listmount' makes integer from pointer without a cast [-Wint-conversion]
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                                ^~~~
         |                                                                |
         |                                                                uint64_t * {aka long unsigned int *}
   ../statmount/statmount.h:79:42: note: expected 'uint64_t' {aka 'long unsigned int'} but argument is of type 'uint64_t *' {aka 'long unsigned int *'}
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                 ~~~~~~~~~^~~~~~~~~~~
>> clone3_empty_mntns_test.c:553:70: error: passing argument 5 of 'listmount' makes pointer from integer without a cast [-Wint-conversion]
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                                                      ^~
         |                                                                      |
         |                                                                      int
   ../statmount/statmount.h:79:64: note: expected 'uint64_t *' {aka 'long unsigned int *'} but argument is of type 'int'
      79 |                                 uint64_t last_mnt_id, uint64_t list[],
         |                                                       ~~~~~~~~~^~~~~~
>> clone3_empty_mntns_test.c:553:37: error: too few arguments to function 'listmount'
     553 |                         nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 16, 0);
         |                                     ^~~~~~~~~
   ../statmount/statmount.h:78:23: note: declared here
      78 | static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
         |                       ^~~~~~~~~
   empty_mntns.h: In function 'count_mounts':
   empty_mntns.h:23:1: warning: control reaches end of non-void function [-Wreturn-type]
      23 | }
         | ^
..

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
