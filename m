Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476097;
	b=nhSttPDHlIki1APrnfFbIJTuCNAcGykiF1PAkbucKv5/O3NUIC9t+ErH6Sd34JYC9j8O
	 Agj0KUErMrsyOcTbV5sjte213EVliAJ16mC3QzQi8iwhxztS4+0rTvwlTesza5f7xsDlH
	 uFCLUtBTHjLWp4sncheSIn9tTM/dWfvnlaKsukGTq4EiS6apsPw2i57ue75nCZOP8//DG
	 XObqd4cF8Ckc1oOdbtDe1+9ztDLfnaTv4ywrnMpsnx7sv8G+DVMm5ciHiLzhaQR2jsO+P
	 /d/q6wiPpu/eC/SR7/IEFK4YrYMdYg9Lo5GhzIuW5Aozgsyq6VUIuSvh7I+yjnGbIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=JhZDbj1scuI+rSfbaaNKZvw9qgcN5Ho4+aQbvr+RGG4=;
	b=NF+HdcCbaXm+JxfGbDBGVs+a0gsiseFyQbTxzCDtBnyaCEv38M//3hkbagO2v0vjW7RU
	 h/HUcZwG7mCShdNdSjUZgPc828jsIKsqaGMnYUI75Uq9wrdIbfJVzIAncioyQPctgwyh2
	 QjcEknGykVtFrQUPD9IOS5SOcqavh7AU8D7TlaAtBMTo9UyAA3UuYIRyRTGo9SI26EfFM
	 Guz9kv6B7dVSmtOB+LngejEfPrw4AJ8hZS2yWaoi944vytJSt3tbwBlg//U4JeBeuysLX
	 6jHFLibZtwjrA+JlNnerr/cNU5C3R40ZsHfKI9/mBpNcUoKhSOXCEG3DN+7lgxTTUPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NU7xtE/U";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C6606A322
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 13:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NU7xtE/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796476096; x=1828012096;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=JhZDbj1scuI+rSfbaaNKZvw9qgcN5Ho4+aQbvr+RGG4=;
  b=NU7xtE/UW+UOD8a4dnefYWZuOsBdvM0kzpJMI+n8lLvo1rx2LAP6o/+e
   pjb87AnH1Sz/1opJJiczNtbCKwM6QfuIq1W0gmYeH2r9f3R6h3JozXk63
   KtKv6Z7ogY4aQE7wHPmswK28WZysoMis78QyZn+OyNFJjTHpyJCQgDsrO
   gpLQph7UlS5muqwkGQt4qtg9OTRZwnRvEBNE0aADgaFLNNLzU+nC0xLRb
   O1RVhKpS7ANa4ZJfsrFuO+xe4GRm5AgTlw/T+1f/7lHw42GQ9JgQ1mkVe
   gsFBANFKqvisiHImQ323Oz0ljsvYRmeKVWWXIBcCp1tv7ubBhTWlIzE/a
   Q==;
X-CSE-ConnectionGUID: 82ICyyBeTJywwHP/zi9WuA==
X-CSE-MsgGUID: qIsh6DW4RPG9LuF8PwM+0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5330562"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5330562"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 05:08:15 -0800
X-CSE-ConnectionGUID: ukxrqUXASnWqm7WsTopF0Q==
X-CSE-MsgGUID: KwKN1AZLQ3i4OuPZK3t3SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14286499"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 05 Dec 2026 05:08:13 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZpUo-00000001mJr-3ngu;
	Sat, 05 Dec 2026 13:08:10 +0000
Date: Sat, 5 Dec 2026 21:07:43 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
Message-ID: <20261205210325.VRjP89pz-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
References: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
TO: Viktor Malik <vmalik@redhat.com>
TO: bpf@vger.kernel.org
CC: Alexei Starovoitov <ast@kernel.org>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: Andrii Nakryiko <andrii@kernel.org>
CC: Eduard Zingerman <eddyz87@gmail.com>
CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>
CC: Martin KaFai Lau <martin.lau@linux.dev>
CC: Song Liu <song@kernel.org>
CC: Yonghong Song <yonghong.song@linux.dev>
CC: Jiri Olsa <jolsa@kernel.org>
CC: Emil Tsalapatis <emil@etsalapatis.com>
CC: Ihor Solodrai <ihor.solodrai@linux.dev>
CC: John Fastabend <john.fastabend@gmail.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Borislav Petkov <bp@alien8.de>
CC: Peter Zijlstra <peterz@infradead.org>
CC: Josh Poimboeuf <jpoimboe@kernel.org>
CC: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
CC: Ingo Molnar <mingo@redhat.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>
CC: x86@kernel.org
CC: "H. Peter Anvin" <hpa@zytor.com>
CC: Valentin Schneider <vschneid@redhat.com>
CC: Tomas Glozar <tglozar@redhat.com>
CC: Viktor Malik <vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]
[also build test ERROR on linux-review/Xu-Kuohai/bpf-Invalidate-freed-prog-pack-memory-without-holding-pack_mutex/20261203-140921 next-20261204]
[cannot apply to bpf/master tip/x86/core linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-CPUs-that-have-executed-a-BPF-program/20261204-144401
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF program
:::::: branch date: 23 hours ago
:::::: commit date: 23 hours ago
config: hexagon-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261205/20261205210325.VRjP89pz-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205210325.VRjP89pz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205210325.VRjP89pz-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/net/ethernet/engleder/tsnep.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: drivers/net/ethernet/engleder/tsnep.ko: symbol 'bpf_prog_ran' undefined!
>> ERROR: modpost: drivers/net/ethernet/freescale/fec.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: drivers/net/ethernet/freescale/fec.ko: symbol 'bpf_prog_ran' undefined!
>> ERROR: modpost: drivers/net/ethernet/mediatek/mtk_eth.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: drivers/net/ethernet/mediatek/mtk_eth.ko: symbol 'bpf_prog_ran' undefined!
>> ERROR: modpost: drivers/net/team/team_mode_loadbalance.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: drivers/net/team/team_mode_loadbalance.ko: symbol 'bpf_prog_ran' undefined!
>> ERROR: modpost: net/sched/cls_bpf.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: net/sched/cls_bpf.ko: symbol 'bpf_prog_ran' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
