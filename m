Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939000;
	b=4ndFVFQcr3HGhglYQwjGzMpwFys9snFruI5iftCszGfvEGVZ66qFZz6OmeGigmIAoFv2
	 OYDfimZOgKfF61JtDCunEk7qSClihrkR7vS2Q/i0zKiQ9ISU2tzTrctuwmvDsFk+Avg0E
	 9lZyZqxC2bkuDzXgUAlgGGQQOBJTPk2mL6IQJgPNUZ251QOIkZTuPDNE+I4SiLLHoUjks
	 CaBcqa8/YXEU+IzHMufC9coGoJ0tTXsbCYPa6ESDYlVon1DulVt7tkCzcIJSBjuM+LjOc
	 ATwba2y9PlyaOndnLtZW2eLgOnmLUbsdcxzGlqT5B8K4Q3czMbPPr92sUsEAaVHun5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939000;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=crTlkUxUFvXDTkkTa+RnZ+G8sxx8gTwGoZoc0VMhmns=;
	b=hxuRmQCpR340cwZA19IWR//zOEqQVAf8LDCNYjGl+t8hCd7uv1+dUkakZNIodE5/q5xj
	 GAnG7myEp0pDHxNvNYwedXCOE0Bxs75mZs5gWJNIo0AYrK0OMFoxW0nEurT4QT9x37db3
	 oesObrQfKOF882mSe2zlIMx3XBocSAEChnmn5RvbOVuAupP9uOeCKKU5rnZaBgDr7LNX3
	 Ax6PJod+BgO9mfygRkG3cQsAXE6/xRFdsNv1ery9LCezn8WyRPDk+29mtJs5nvPCqwSkD
	 KM3g86lo5i72OGgXWsrAk7W7ybvBXOg4Pj0YzUV6Xb0Qcl6LZQbFFYyFBFimLBNORYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="d/SEFMYV";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60029606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60029606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d/SEFMYV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797939000; x=1829475000;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=crTlkUxUFvXDTkkTa+RnZ+G8sxx8gTwGoZoc0VMhmns=;
  b=d/SEFMYVN4rApdvN6alH5y7MaZC/uYuh2rkhuF3vlHK2zIB9AcXseaIX
   AOwBbLqed9CO9kyihxWPKTCwHKnRaUru5QEdKpqspZo/Dr/UDWKx/CqUm
   cMobv8UMFBUEVZ3N4G3LY9QGOqHA3GdPR17ihWaV3orL2RInzQ/S2i9Jg
   eK2Y/DNmsT/uPFo8bBJ/i5wGF0oZzLzGatuGfEp3yR1zEucjKatMtWj34
   hTipg9gFDtw+9k0DyjzyxkucUEGfEwKS2VyJPcY9TXp5NgHYTSdawkBbX
   9ufQpfBOFf0ZkdB397IwycyLdQWoDPXYT+orkc32v7pxYRtwII0YfWFEC
   g==;
X-CSE-ConnectionGUID: XbecPAi7SMGJgqmtuFsGmg==
X-CSE-MsgGUID: tGWqAJUkSwWNYwvk4ZVsOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7068316"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7068316"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:29:59 -0800
X-CSE-ConnectionGUID: 4JJMCSrRQYO3cyHMTnZqAw==
X-CSE-MsgGUID: T4adkPvoQdOARiiPj9Bzdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18956831"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 22 Dec 2026 03:29:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfy44-000000000oF-0Tle;
	Tue, 22 Dec 2026 11:29:56 +0000
Date: Tue, 22 Dec 2026 12:29:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
 updates
Message-ID: <20261222121926.wMmNn10J-lkp@intel.com>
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
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: arm-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222121926.wMmNn10J-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222121926.wMmNn10J-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222121926.wMmNn10J-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: kernel/bpf/dispatcher.o: in function `bpf_dispatcher_change_prog':
>> dispatcher.c:(.text+0x2e4): undefined reference to `synchronize_net'
>> arm-linux-gnueabi-ld: dispatcher.c:(.text+0x2f8): undefined reference to `synchronize_net'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
