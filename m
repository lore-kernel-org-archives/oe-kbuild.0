Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917854;
	b=SimJUGZP+20Pj+3hwysO6oO2R4Hs0bvztV6JIWHOM+wM4VSdPFv0mcwXuedMacn5cjWr
	 y2ViBtpU02S1VaEuTngYowyAFqobnEiLYWYK1oDHPwO9EV4HjobZZsFZpLzyRt8mvEscZ
	 cldLF9+zfvLWGPAWDvFR7r6w2SRHkKKPLs7fz/eIobaGO9HhXz31O+hHeelFo+TmEmCUP
	 bJsaxbfQrt9cWjxYMPFiXIakvCHb+Y0vzCxzMnYqrNxEvBkJtY/MXvrWPczne5X2lY3/V
	 bdPd7XMLrJfZn7xG/picz7po5xXZFeKxHBcw6oqFmWMDPpnxbJfF/ojKtiGxbVj6uLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zI1VXR3ypMDUqxJt7jH1zbdZWMD7RMQv2FJUz7+J5DE=;
	b=Vc0AEiD9CgNDTs0yarZpXlMoxN8MrBW+lvNrsXr5tqtMSiMqFoxErBLzOIxBwgvUKXvd
	 spQajupejOqR/KulXhxlPiyxvK/8Z7nGEvgb0en+LEvcOFlfu0uW9Hgj6nHF4yCKv0sKH
	 p4bPl5pOXPYxqEsSTgRlq9/ZncglO7HBD+tgzMLM2gnkgehsVLZ/jJJhxEQqv8v66Jz/r
	 SjCoWHJ7z1uqIp903aoE47VvIzBqmarnNNTaPbYv82tSFqltRN7Yhafxh46IBZWvuDEa8
	 QMjnfRu8zVUsCTAtuOdXPi92eabxS8RYpbqEFVT7J1O7ienU9X8QO/u25E/0S7ftRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DWdw6hCl;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E83606A333
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 05:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E83606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DWdw6hCl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797917854; x=1829453854;
  h=date:from:to:cc:subject:message-id;
  bh=sKDPg+rL2vez3Is3bKtdjEGEYIFGFoqnhFEov0eQiVA=;
  b=DWdw6hClAb6A10rGTgmg/3+t4VtVrcKIiMurxGTyJag/YMQOBt/oU9bM
   zhgndHQSidPQLP5eSA74JH2WaNBe4wrMI+wTfDOsZH0O1nypJKmV8NqwU
   bQvwguC6pmkhZefXEvsuSvrE6XDJBhOmQS4+FHE+N7SE7ZsFbq8uE85B7
   HnsHPcMLtJ6B0yrRK89nWPcxydIsw5LGwOYS5X3vFqTtW5yZbOpem+sd4
   jjVS50dtF9EK7fZ7LUKTDJQpuMi+4VkHd5LMkcz7E9Ttuzuxk0asOaUUz
   Zsc01/8pooZ66QavsSCIX1INyR7fLuguqDpOp34swcpYHATyOdNvOPl5I
   w==;
X-CSE-ConnectionGUID: b/oiNn/ZT4OT32YXlvVf/Q==
X-CSE-MsgGUID: vz+lWwsZRaOIEVrpCL6JZw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="225653"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="225653"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:37:33 -0800
X-CSE-ConnectionGUID: 7ghyMnxuSpmUS4hDSqve5g==
X-CSE-MsgGUID: A+TNgm3XQ3aVr2PFRLVnlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19498392"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 21 Dec 2026 21:37:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsZ0-000000000fl-0SKl;
	Tue, 22 Dec 2026 05:37:30 +0000
Date: Tue, 22 Dec 2026 06:37:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android17-6.18 1/1]
 include/linux/compiler_types.h:503:27: error: expression in static assertion
 is not an integer
Message-ID: <20261222062753.D8BZFb8W-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

Hi Isaac,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   2f3e382098ef130bec6414b2defdd53252d32848
commit: 06f8e52b34f38555bb820ac1cb1d9547a3c9c50a [1/1] ANDROID: GKI: Introduce GKI_HIDDEN_IOMMU_CONFIGS
:::::: branch date: 11 hours ago
:::::: commit date: 1 year, 5 months ago
config: arm64-randconfig-2000-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222062753.D8BZFb8W-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222062753.D8BZFb8W-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222062753.D8BZFb8W-lkp@intel.com/

All errors (new ones prefixed by >>):

         |             ^~~~
   include/asm-generic/barrier.h:172:55: note: in expansion of macro '__smp_store_release'
     172 | #define smp_store_release(p, v) do { kcsan_release(); __smp_store_release(p, v); } while (0)
         |                                                       ^~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:51:2: note: in expansion of macro 'smp_store_release'
      51 |  smp_store_release(&mm->iommu_mm, iommu_mm);
         |  ^~~~~~~~~~~~~~~~~
   arch/arm64/include/asm/barrier.h:155:13: error: invalid type argument of unary '*' (have 'int')
     155 |     : "=Q" (*__p)    \
         |             ^~~~
   include/asm-generic/barrier.h:172:55: note: in expansion of macro '__smp_store_release'
     172 | #define smp_store_release(p, v) do { kcsan_release(); __smp_store_release(p, v); } while (0)
         |                                                       ^~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:51:2: note: in expansion of macro 'smp_store_release'
      51 |  smp_store_release(&mm->iommu_mm, iommu_mm);
         |  ^~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c: At top level:
   drivers/iommu/iommu-sva.c:68:19: error: redefinition of 'iommu_sva_bind_device'
      68 | struct iommu_sva *iommu_sva_bind_device(struct device *dev, struct mm_struct *mm)
         |                   ^~~~~~~~~~~~~~~~~~~~~
   In file included from drivers/iommu/iommu-sva.c:8:
   include/linux/iommu.h:1576:1: note: previous definition of 'iommu_sva_bind_device' was here
    1576 | iommu_sva_bind_device(struct device *dev, struct mm_struct *mm)
         | ^~~~~~~~~~~~~~~~~~~~~
   In file included from include/linux/kernel.h:22,
                    from arch/arm64/include/asm/cpufeature.h:26,
                    from arch/arm64/include/asm/processor.h:39,
                    from include/linux/sched.h:13,
                    from arch/arm64/include/asm/mmu_context.h:14,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
   drivers/iommu/iommu-sva.c: In function 'iommu_sva_bind_device':
   drivers/iommu/iommu-sva.c:114:33: error: 'struct mm_struct' has no member named 'iommu_mm'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |                                 ^~
   include/linux/container_of.h:19:26: note: in definition of macro 'container_of'
      19 |  void *__mptr = (void *)(ptr);     \
         |                          ^~~
   include/linux/list.h:612:2: note: in expansion of macro 'list_entry'
     612 |  list_entry((ptr)->next, type, member)
         |  ^~~~~~~~~~
   include/linux/list.h:770:13: note: in expansion of macro 'list_first_entry'
     770 |  for (pos = list_first_entry(head, typeof(*pos), member); \
         |             ^~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:114:2: note: in expansion of macro 'list_for_each_entry'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |  ^~~~~~~~~~~~~~~~~~~
   In file included from arch/arm64/include/asm/processor.h:28,
                    from include/linux/sched.h:13,
                    from arch/arm64/include/asm/mmu_context.h:14,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
   drivers/iommu/iommu-sva.c:114:33: error: 'struct mm_struct' has no member named 'iommu_mm'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |                                 ^~
   include/linux/build_bug.h:78:56: note: in definition of macro '__static_assert'
      78 | #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
         |                                                        ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
      20 |  static_assert(__same_type(*(ptr), ((type *)0)->member) || \
         |  ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
      20 |  static_assert(__same_type(*(ptr), ((type *)0)->member) || \
         |                ^~~~~~~~~~~
   include/linux/list.h:601:2: note: in expansion of macro 'container_of'
     601 |  container_of(ptr, type, member)
         |  ^~~~~~~~~~~~
   include/linux/list.h:612:2: note: in expansion of macro 'list_entry'
     612 |  list_entry((ptr)->next, type, member)
         |  ^~~~~~~~~~
   include/linux/list.h:770:13: note: in expansion of macro 'list_first_entry'
     770 |  for (pos = list_first_entry(head, typeof(*pos), member); \
         |             ^~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:114:2: note: in expansion of macro 'list_for_each_entry'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |  ^~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:114:33: error: 'struct mm_struct' has no member named 'iommu_mm'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |                                 ^~
   include/linux/build_bug.h:78:56: note: in definition of macro '__static_assert'
      78 | #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
         |                                                        ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
      20 |  static_assert(__same_type(*(ptr), ((type *)0)->member) || \
         |  ^~~~~~~~~~~~~
   include/linux/container_of.h:21:9: note: in expansion of macro '__same_type'
      21 |         __same_type(*(ptr), void),   \
         |         ^~~~~~~~~~~
   include/linux/list.h:601:2: note: in expansion of macro 'container_of'
     601 |  container_of(ptr, type, member)
         |  ^~~~~~~~~~~~
   include/linux/list.h:612:2: note: in expansion of macro 'list_entry'
     612 |  list_entry((ptr)->next, type, member)
         |  ^~~~~~~~~~
   include/linux/list.h:770:13: note: in expansion of macro 'list_first_entry'
     770 |  for (pos = list_first_entry(head, typeof(*pos), member); \
         |             ^~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:114:2: note: in expansion of macro 'list_for_each_entry'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |  ^~~~~~~~~~~~~~~~~~~
>> include/linux/compiler_types.h:503:27: error: expression in static assertion is not an integer
     503 | #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
         |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:78:56: note: in definition of macro '__static_assert'
      78 | #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
         |                                                        ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
      20 |  static_assert(__same_type(*(ptr), ((type *)0)->member) || \
         |  ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
      20 |  static_assert(__same_type(*(ptr), ((type *)0)->member) || \
         |                ^~~~~~~~~~~
   include/linux/list.h:601:2: note: in expansion of macro 'container_of'
     601 |  container_of(ptr, type, member)
         |  ^~~~~~~~~~~~
   include/linux/list.h:612:2: note: in expansion of macro 'list_entry'
     612 |  list_entry((ptr)->next, type, member)
         |  ^~~~~~~~~~
   include/linux/list.h:770:13: note: in expansion of macro 'list_first_entry'
     770 |  for (pos = list_first_entry(head, typeof(*pos), member); \
         |             ^~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:114:2: note: in expansion of macro 'list_for_each_entry'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |  ^~~~~~~~~~~~~~~~~~~
   In file included from include/linux/random.h:8,
                    from include/linux/nodemask.h:94,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:17,
                    from arch/arm64/include/asm/cpufeature.h:27,
                    from arch/arm64/include/asm/processor.h:39,
                    from include/linux/sched.h:13,
                    from arch/arm64/include/asm/mmu_context.h:14,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
   drivers/iommu/iommu-sva.c:114:33: error: 'struct mm_struct' has no member named 'iommu_mm'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |                                 ^~
   include/linux/list.h:761:30: note: in definition of macro 'list_entry_is_head'
     761 |  list_is_head(&pos->member, (head))
         |                              ^~~~
   drivers/iommu/iommu-sva.c:114:2: note: in expansion of macro 'list_for_each_entry'
     114 |  list_for_each_entry(domain, &mm->iommu_mm->sva_domains, next) {
         |  ^~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:135:29: error: 'struct mm_struct' has no member named 'iommu_mm'
     135 |  list_add(&domain->next, &mm->iommu_mm->sva_domains);
         |                             ^~
   drivers/iommu/iommu-sva.c: At top level:
   drivers/iommu/iommu-sva.c:161:6: error: redefinition of 'iommu_sva_unbind_device'
     161 | void iommu_sva_unbind_device(struct iommu_sva *handle)
         |      ^~~~~~~~~~~~~~~~~~~~~~~
   In file included from drivers/iommu/iommu-sva.c:8:
   include/linux/iommu.h:1581:20: note: previous definition of 'iommu_sva_unbind_device' was here
    1581 | static inline void iommu_sva_unbind_device(struct iommu_sva *handle)
         |                    ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c: In function 'iommu_sva_unbind_device':
   drivers/iommu/iommu-sva.c:164:45: error: 'struct mm_struct' has no member named 'iommu_mm'
     164 |  struct iommu_mm_data *iommu_mm = domain->mm->iommu_mm;
         |                                             ^~
   drivers/iommu/iommu-sva.c: At top level:
   drivers/iommu/iommu-sva.c:183:5: error: redefinition of 'iommu_sva_get_pasid'
     183 | u32 iommu_sva_get_pasid(struct iommu_sva *handle)
         |     ^~~~~~~~~~~~~~~~~~~
   In file included from drivers/iommu/iommu-sva.c:8:
   include/linux/iommu.h:1585:19: note: previous definition of 'iommu_sva_get_pasid' was here
    1585 | static inline u32 iommu_sva_get_pasid(struct iommu_sva *handle)
         |                   ^~~~~~~~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c:191:6: error: redefinition of 'mm_pasid_drop'
     191 | void mm_pasid_drop(struct mm_struct *mm)
         |      ^~~~~~~~~~~~~
   In file included from drivers/iommu/iommu-sva.c:8:
   include/linux/iommu.h:1597:20: note: previous definition of 'mm_pasid_drop' was here
    1597 | static inline void mm_pasid_drop(struct mm_struct *mm) {}
         |                    ^~~~~~~~~~~~~
   drivers/iommu/iommu-sva.c: In function 'mm_pasid_drop':
   drivers/iommu/iommu-sva.c:193:37: error: 'struct mm_struct' has no member named 'iommu_mm'
     193 |  struct iommu_mm_data *iommu_mm = mm->iommu_mm;
         |                                     ^~

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for USB_PHY
   Depends on [n]: USB_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_USB_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=y] && WIRELESS [=n] && PROC_FS [=y] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=y] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for HVC_DRIVER
   Depends on [n]: TTY [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
   Depends on [n]: COMPACTION [=n] && MEMORY_BALLOON [=y]
   Selected by [y]:
   - GKI_HIDDEN_MM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for IOMMU_SVA
   Depends on [n]: IOMMU_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_IOMMU_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=y] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=y] && WIRELESS [=n] && (CFG80211_WEXT [=n] || WIRELESS_EXT [=y])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for SND_COMPRESS_ACCEL
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +503 include/linux/compiler_types.h

eb111869301e15b Rasmus Villemoes 2019-09-13  501  
d15155824c50148 Will Deacon      2017-10-24  502  /* Are two types/vars the same type (ignoring qualifiers)? */
d15155824c50148 Will Deacon      2017-10-24 @503  #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
d15155824c50148 Will Deacon      2017-10-24  504  

:::::: The code at line 503 was first introduced by commit
:::::: d15155824c5014803d91b829736d249c500bdda6 linux/compiler.h: Split into compiler.h and compiler_types.h

:::::: TO: Will Deacon <will.deacon@arm.com>
:::::: CC: Ingo Molnar <mingo@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
