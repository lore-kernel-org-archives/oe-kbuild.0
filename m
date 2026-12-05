Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=CriEIbxndkDUiC2BClKA31KF5AoDpPceD3lQ5tl0mOdx7t2WL7xAz13GstW32YSg21pQ
	 3VWYvLTb3bw2UJcIrFOH2paXmp3Yt8xIxXMgvAtC4fUAG37zaSawEgYTe70OOAJip976d
	 j7ZTkA1MNs+bW+p/zosjPHnHgn02VcDp71noCoEBVUqKK9mwIKCUjBUZRwRFIfQazNDQq
	 Y1PjaFAR1zMGeG3Q0nGQfo4cKG48CBaowalFMECOOFxgMeKpM0F71XIOMiJc0kv7X83mv
	 vT8gPEjGeufso7BAZtTJgYD4VTdxIk9vHbGe6kAIdJKkm0k/qNP/5rUxbLCtcgS40ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=y3V/Bi/RPeIuhW9qpH+XvW8N7TTE/bRbAGm5wB+chn0=;
	b=pstuFCQVwq3rtrhkpLZ1zaJrPRjT2p+IxW1Z3kSZegGbZMsUa2rwLf3cB+jMcg4C9QNt
	 am/tYx+Xy3TLhg/k4oe+41bo8RWQStH+XsZiL/E7jJW3rs2wEtpF1LZi+P5lbMzuE7Z/e
	 mY0AndhQZT28K882CId4MY/fHbB0OFDZbqZV7A628jBHkCAFu0qhq7NtfAoTygzkyshzQ
	 TQoZ5vpt6I7TVZq6jZvfc+axJdUxXT5YMF3X4CVi0uc8j3GsjjQ46F85KmZ1gNreeNs6N
	 9nhSYr2GLNXBrE+1/I8pbmUDZKrdarrPRPfVN+/wj0gpFGAMBnEW8R4gdrh/aZRkA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqtHDx3a;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C157E606A68D
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C157E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqtHDx3a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=y3V/Bi/RPeIuhW9qpH+XvW8N7TTE/bRbAGm5wB+chn0=;
  b=CqtHDx3aD6ArZr2wnoHZECuZixOdvyHGx+HJl+428S3hDNBJ3RXTYU54
   EhO5dSL7oHFNTjxSRthcEaAx9oWUA6ey0A3NYXAFvWMe7Awug6cFW8Rc7
   2l9Ng83iDGJvEAjT+b0Xx8Y8eg+w7q+kzGeHmTNKh8f5ahmalQH6GSj8o
   Lm4Pu5IAoyJsUeqBhEudyBVt7XbzOD5HH4dzSH16PbXS+OR2reqln9w8C
   onOsZ3t9xOwFtG3QEHJBW/thHQ+tOtBpdKqsTDCoYVr75RRn+VBi1s0KK
   TmHrRGrTmCeu3WbzcS4Sk/Sk+Bba2tEKUeWNvAZo2/0XU18UXkwmaelML
   g==;
X-CSE-ConnectionGUID: LJP0WXcgROCPinBm762koQ==
X-CSE-MsgGUID: u5mDbljmT8SAMHqzX65b9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442061"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442061"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: kAfMKxxoSBaKtVg2gqR1Ag==
X-CSE-MsgGUID: rDaglwt/TWyR1CrQ6NpLaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292215"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2B-0VL8;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:37 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
Message-ID: <20261205072951.hlxr7yKH-lkp@intel.com>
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
[also build test ERROR on linux-review/Xu-Kuohai/bpf-Invalidate-freed-prog-pack-memory-without-holding-pack_mutex/20261203-140921 next-20261203]
[cannot apply to bpf/master tip/x86/core linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-CPUs-that-have-executed-a-BPF-program/20261204-144401
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF program
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: i386-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261205/20261205072951.hlxr7yKH-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205072951.hlxr7yKH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205072951.hlxr7yKH-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/net/virtio_net.ko: symbol 'bpf_pred_flush_enabled' undefined!
>> ERROR: modpost: drivers/net/virtio_net.ko: symbol 'bpf_prog_ran' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
