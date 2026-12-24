Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122846;
	b=ZcmbpXHARhzmcaE069gq29riZZig3PZSQKA7Wqq+L/CTKZclN7erTwNpoHXkUPBY2DKf
	 qdyquCaGWFMKd6S6YgfUWX00o9Xiajj4rVr0+aw6idIQ3inalrL7QSDl82TcQRc2+Eljn
	 QvwZ6ROAedEv/nqRo+dqDf8fjli0wq9CWNeaIyC3kKn7OYxowqm0XZQWUFcvbaMHt9Yop
	 i5ZJQZZnt/zp4Z7ArtpmzUBEA8Lb3+cBHMaiwVCXuku7H/4LDcEaXIdQ9oXCTLVR78iuw
	 s4XVJmAsUANbHFMfOB32FUEkWSrpWartzha6n+7gKm2VkDH28N3qYVbRwMM2Haer/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122846;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=6XS9nrXxbkUygGSs4FcqTl8eqSLVNlG8DyWbm2WT1uE=;
	b=y5pZt35gfi4eiqoFOptpm4GMiqFDhkMWQ/gu+i74yNPVQr2CU06s9atvUf4/rUSbXWhY
	 /H5vgDtgT1PpL4iQgRi2Gw72F34ydMv6h7IZelXs46/JRgrDVbn8bfS0ZfKtyIBdipNjd
	 hnVw3PMg+1I56oj6GdeXKdV4maXbkQ1Rt66H2oDr/3lKz3SRrTePr8KPH+FH6yz4i1X9V
	 epGaU6X7kUCNUJszNOxnl49yUYyup2kyes/qZDLqF7mHOwbJDf6IdCkST6S+dPaL90f7q
	 60xdFapAZmi+mCwDEdDDTOq2JSP7I++k3DdONt6edxxD3adXDQQLsS3x1yawf07lMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nD+avCG+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A61606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 14:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nD+avCG+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798122845; x=1829658845;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=6XS9nrXxbkUygGSs4FcqTl8eqSLVNlG8DyWbm2WT1uE=;
  b=nD+avCG+7HmGz2neWBMZ85GdckCCGzfgA3Hn1c91wRHjJSIYxuoXtMrh
   8OIuZNDtNNtcrmVCWKphELc7nOvAGqajKLIBBgQte8g4k8Ja4QdTnN0HG
   4H/HNqBspOuj0LSd3DQd7L4z2sF1GruO+dT7exCywgN+aYh7Tg8RTkX+k
   jCkCzmUebeExGFCArkmsRhp6MMkXfEe+OzwV/s+FjUDILundj0nmlF9/D
   bUfQNV1m6PRIaFVgZJoI2xO9X3m16zrUk6twUXZqhN6Ylaz9EiQeikaNh
   A1gRch8Q/aVJXaTTw5WBgT9GSgymEurBm9RUzQ7i+veXRLIoEYy1Zg+/B
   g==;
X-CSE-ConnectionGUID: Jqz+C38BQuS2/A34Uek0RA==
X-CSE-MsgGUID: pg1w0SgHSNCkYq5Jrk/9zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7163424"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7163424"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 06:34:05 -0800
X-CSE-ConnectionGUID: Rh25QMP/THibFzNPRVDwJQ==
X-CSE-MsgGUID: Q8WhpThtS966buGN5OJ5vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21202606"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 06:34:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgjtJ-000000001rv-1g7t;
	Thu, 24 Dec 2026 14:34:01 +0000
Date: Thu, 24 Dec 2026 15:33:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
 updates
Message-ID: <20261224152820.rIiymaav-lkp@intel.com>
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
In-Reply-To: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
References: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
TO: Qiliang Yuan <qiliang.yuan@linux.dev>
TO: Alexei Starovoitov <ast@kernel.org>
TO: Daniel Borkmann <daniel@iogearbox.net>
TO: John Fastabend <john.fastabend@gmail.com>
TO: Andrii Nakryiko <andrii@kernel.org>
TO: Eduard Zingerman <eddyz87@gmail.com>
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
TO: Martin KaFai Lau <martin.lau@linux.dev>
TO: Song Liu <song@kernel.org>
TO: Yonghong Song <yonghong.song@linux.dev>
TO: Jiri Olsa <jolsa@kernel.org>
TO: Emil Tsalapatis <emil@etsalapatis.com>
TO: Ihor Solodrai <ihor.solodrai@linux.dev>
TO: "David S. Miller" <davem@davemloft.net>
CC: netdev@vger.kernel.org
TO: Jakub Kicinski <kuba@kernel.org>
TO: Jesper Dangaard Brouer <hawk@kernel.org>
TO: Stanislav Fomichev <sdf@fomichev.me>
CC: bpf@vger.kernel.org
CC: Nikolay Aleksandrov <razor@blackwall.org>
CC: Qiliang Yuan <qiliang.yuan@linux.dev>

Hi Qiliang,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6eb627effe3d01088c29ad34b9d9434141efd8a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Qiliang-Yuan/bpf-Use-synchronize_net-for-XDP-dispatcher-updates/20261221-045725
base:   6eb627effe3d01088c29ad34b9d9434141efd8a3
patch link:    https://lore.kernel.org/r/20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f%40linux.dev
patch subject: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher updates
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-randconfig-2002-20261222 (https://download.01.org/0day-ci/archive/20261224/20261224152820.rIiymaav-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224152820.rIiymaav-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224152820.rIiymaav-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: kernel/bpf/dispatcher.o: in function `bpf_dispatcher_change_prog':
   dispatcher.c:(.text+0x30c): undefined reference to `synchronize_net'
>> dispatcher.c:(.text+0x30c): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `synchronize_net'
>> aarch64-linux-ld: dispatcher.c:(.text+0x478): undefined reference to `synchronize_net'
   dispatcher.c:(.text+0x478): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `synchronize_net'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
