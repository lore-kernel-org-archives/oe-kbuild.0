Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556476;
	b=v2mDwrs4OW8NyeJbgU+0LSig93x5ekaqRjekUNgkGHVvx5maG0ewtosFTnzc4GgoYTFG
	 qsothRVW4j2//Kv+BE+N2R8vBur8rKIDPR75dGgLuI+CQGcTvLx5on3mt7MlYaes0Z0jy
	 LSPVNBYBVqnCVV2OgCQQzXaWLXEckEi1nq6v+pIXLd8BFy3kCLEw7X+VADgptD4BBUfJc
	 OViSXhW4hvdGSR7EM9MfGdqftcmNELdlP9P2YAAHu8zDdqg5UYEU8D6lr/65ewPds9WvK
	 dvQcRxlhwGa1I5Oplfrvph8beVMdC0KTnbvF3+D8OM2gz1hKbnzCM+HUGCAaydpmakg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4SbtbPqh6bDfjUyLQKuCpZkPvETFdJly6PkHIpRbzGk=;
	b=5VRbNBTyCwiODKXOJdLfkhV36kNBeeJAxkniumLUSrt8Zm1mZ49b5OV9b6g1fLmzp4Hj
	 1fHQEQ40KooFF2pSbUcj8xgmBsXfjCwLEpZryrVwPbpYnw09JJhS2daCgA7xVNKlYw6lg
	 EFznQf6ImhatiK7wbxv9oeOYbI1lm3+KAPpWjqrVtOaYAHcsOhrt5frlopNNzwoozRLeN
	 a6Mh7onpSkP7+xxEkuPJWh4kRv7Vo9XIFUhz1XmIRMC82q/WRbW7XygRSgo0iS7OrsDOM
	 toRQ9av70ab6C0tUmlqJ+GWM86vYYg/Pms0b6K4GNVpG/ILltMoPoRdmqUxiL5SpXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DPFKQrjF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4266B606A330
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4266B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DPFKQrjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=4SbtbPqh6bDfjUyLQKuCpZkPvETFdJly6PkHIpRbzGk=;
  b=DPFKQrjFnct5ajac2C8m4vj4UzzVYqxp2um6vDzHTPiYvKnTQ86aTXVn
   wezeeOl6txxcP7boxXlloCyQdXpUh0OGTfp1GoxadboHm6PIgh1k+RsBn
   GHQSnyM1Akcw/4MTYE+qq/ROPg+OyskYNP7UP/JV546GvWL7UKva3TZec
   lNI+s8xB1O7BGJXqSnyGKgP1c5q43sSPKqTVykdUx9E0mwEi3mLKD/PSy
   dFOqbQII/LLD+9SRMuEVZxr5ej2eM+SfZG3wEGZyYxy6y6NIik4+R4D0Q
   BsgSSl/IeiG8UvfS/NNGgubQRF7o5IQ6nE3ay2O4VyEtW/v3TWzmxkmGf
   w==;
X-CSE-ConnectionGUID: XoaYtFuCRxC6N91XmA8t9w==
X-CSE-MsgGUID: nJtSL7TZTMGaDX13pujUXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498626"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498626"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: hPftbkSzQuK61dtP7IRfgQ==
X-CSE-MsgGUID: eGZdcZ8YTFKM/5jfdcZ/VA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803987"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004t6-1v67;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [chenhuacai-loongson:loongarch-next 3/17]
 arch/loongarch/kernel/env.c:38:51-61: opportunity for str_on_off(wc_enabled)
Message-ID: <20261204140617.Nyk7hG8v-lkp@intel.com>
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
TO: Huacai Chen <chenhuacai@loongson.cn>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git loongarch-next
head:   79ec987b8ef1316970d9d9938b35beaf6f4e1cd8
commit: 3adae59de30b48248069619a8f5a9b887d96f0d9 [3/17] LoongArch: Detect WriteCombine (WUC) instead of config
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: loongarch-randconfig-r2106-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204140617.Nyk7hG8v-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c99f32ca9e5361a2006927ca6839a4eb93832d0e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261204140617.Nyk7hG8v-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/loongarch/kernel/env.c:38:51-61: opportunity for str_on_off(wc_enabled)

vim +38 arch/loongarch/kernel/env.c

628c3bb40e9a8ce Huacai Chen    2022-05-31  22  
628c3bb40e9a8ce Huacai Chen    2022-05-31  23  void __init init_environ(void)
628c3bb40e9a8ce Huacai Chen    2022-05-31  24  {
628c3bb40e9a8ce Huacai Chen    2022-05-31  25  	int efi_boot = fw_arg0;
40cd01a9c324bd2 Ard Biesheuvel 2022-09-16  26  	char *cmdline = early_memremap_ro(fw_arg1, COMMAND_LINE_SIZE);
628c3bb40e9a8ce Huacai Chen    2022-05-31  27  
12782fb6dfa9746 Peng Fan       2026-10-27  28  	assign_bit(EFI_BOOT, &efi.flags, efi_boot);
628c3bb40e9a8ce Huacai Chen    2022-05-31  29  
40cd01a9c324bd2 Ard Biesheuvel 2022-09-16  30  	strscpy(boot_command_line, cmdline, COMMAND_LINE_SIZE);
88d4d957edc707e Binbin Zhou    2022-12-10  31  	strscpy(init_command_line, cmdline, COMMAND_LINE_SIZE);
40cd01a9c324bd2 Ard Biesheuvel 2022-09-16  32  	early_memunmap(cmdline, COMMAND_LINE_SIZE);
628c3bb40e9a8ce Huacai Chen    2022-05-31  33  
40cd01a9c324bd2 Ard Biesheuvel 2022-09-16  34  	efi_system_table = fw_arg2;
3adae59de30b482 Huacai Chen    2026-12-02  35  
3adae59de30b482 Huacai Chen    2026-12-02  36  	if (cpu_has_iocsr) {
3adae59de30b482 Huacai Chen    2026-12-02  37  		wc_enabled = iocsr_read32(LOONGARCH_IOCSR_FEATURES) & IOCSRF_WUC;
3adae59de30b482 Huacai Chen    2026-12-02 @38  		pr_info("Hardware WriteCombine detection: %s\n", wc_enabled ? "on" : "off");
3adae59de30b482 Huacai Chen    2026-12-02  39  	}
628c3bb40e9a8ce Huacai Chen    2022-05-31  40  }
628c3bb40e9a8ce Huacai Chen    2022-05-31  41  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
