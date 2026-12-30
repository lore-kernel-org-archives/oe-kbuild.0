Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626776;
	b=ykU/mvKt0G0y7QEakIweX90aFmSTYOzDUM3EJtj+x3PJUrM3G2GH1jrPNKz5pxf64AVn
	 byBfaZoI8l5+WsGCq46PdIho0ICzzMJs1GpRh/OQSH1FZCQXtlXoScCSihs/OEriUng54
	 NYNtpzojfjySQ1dvtELlxh2g99/dl1pijBtI2LtGYmznSk5vhKLpNMIlq6gZsz0eurIZ/
	 7Z9veP/Skwiv41gLOlPpiTF++IwGOYE77C/kA/HJGqnGtoZolnt7ud+pg90fxW4MVd/9a
	 RRAIAN5p0Cg7gShmy6WyxDgf7Zbpqmw605DpKCS/m0RjGg+3fBSMW3sr0bqsW1VJ6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=NpL5wwUU0VMu/rN+m6BGCd4N+8Svmcbx9bKPkAoCDSU=;
	b=1ixg394RhE0NY21ti0l5tbiier8kB/BthsRf38LZXGAGeUDaGHHaQ2ciFC+8YUDO3WlY
	 C7jsOlsygAW/9IS16w7klIq6X0yYKgsJSxyWcTXrRaZdqIpdLcfGWN6d5A6s7DUbeVGq3
	 HvkGqXLsUHKTh9b3k85pMaS5+bKAVy2DE3m/vZ4N3vJbygDNv56iMjljW+fVn9gk3+U5/
	 3m91wXd88mh2je6R2H41p/oLPRPZ1yibpEjGIFHY0AliBfgJcp+5rm+dO23lJfGYkPRJe
	 dJ2of9JKyKaSS/qV1AY4QQlqtE/10Z74WFrLVylc9lBeueJTQE+VT880/c4MERUCzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RbcokzDa;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23279606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 10:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23279606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RbcokzDa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798626776; x=1830162776;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XAim4PotyA7H/sibFEF7sUhh68v1QsxHaY+ojW8yI+k=;
  b=RbcokzDacm19RRd3u0EjTLfqN3T1T+XUd7uIBz4vxbZQ/07tbr4SEifd
   wtKgkYcZu4B3Ap0lAcIYxsP/7dkJLcvFfajd/+IWaaL6AyJ5oP0DOrLty
   XgqblxRPZeRjPj4Kh3KriJBg6nMn257csp336sdl1gh5uKF1848JMBI6a
   4Z45OAzdMtJUJfr0c4EyMg2UOX/cBGYntm+5vw3zA4FCCUtOztL7O37K7
   egRW+C2+qYWMD+QTIx1FPIe/G+kPZuLM2jCjsVswTuSNGeZJjBd2gQTdq
   wjibyKE26XIqUo+3H0lApg7XqTsJevG+r/KHahx4/anlJCNeqQx/0OU8B
   w==;
X-CSE-ConnectionGUID: W2a/QCN8TQuwWiRLIR3Gbg==
X-CSE-MsgGUID: srpm/jGST2iOmCD6R7CuYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="2301367"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="2301367"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 02:32:55 -0800
X-CSE-ConnectionGUID: 6UDkgHZuQwyh9jdpQ4FIwQ==
X-CSE-MsgGUID: Zc3wkgDZQ2eXhEvzG+c0oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17847488"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 02:32:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiqzD-000000004af-2QRt;
	Wed, 30 Dec 2026 10:32:51 +0000
Date: Wed, 30 Dec 2026 11:32:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 13/28] KVM: selftests: Add a test for counting
 instructions retired across VM-Exits
Message-ID: <20261230112433.NepFsqSL-lkp@intel.com>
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
:::::: Manual check reason: "likely FALSE maybe-used-uninitialized warning on old compiler"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261229191644.694646-14-yosry@kernel.org>
References: <20261229191644.694646-14-yosry@kernel.org>
TO: Yosry Ahmed <yosry@kernel.org>
TO: Sean Christopherson <seanjc@google.com>
CC: Paolo Bonzini <pbonzini@redhat.com>
CC: Jim Mattson <jmattson@google.com>
CC: Zide Chen <zide.chen@intel.com>
CC: Dapeng Mi <dapeng1.mi@linux.intel.com>
CC: kvm@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Yosry Ahmed <yosry@kernel.org>

Hi Yosry,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 692aec42b44998269c8c70b6160b127308bc9114]

url:    https://github.com/intel-lab-lkp/linux/commits/Yosry-Ahmed/KVM-selftests-Check-max-CPUID-leaf-in-this_cpu_has/20261229-191617
base:   692aec42b44998269c8c70b6160b127308bc9114
patch link:    https://lore.kernel.org/r/20261229191644.694646-14-yosry%40kernel.org
patch subject: [PATCH 13/28] KVM: selftests: Add a test for counting instructions retired across VM-Exits
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: x86_64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261230/20261230112433.NepFsqSL-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230112433.NepFsqSL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230112433.NepFsqSL-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   In file included from include/x86/pmu.h:13,
                    from x86/pmu_exits_test.c:6:
   In function 'kvm_cpu_has_p',
       inlined from 'kvm_pmu_nr_gp_counters' at include/x86/pmu.h:192:2,
       inlined from 'main' at x86/pmu_exits_test.c:162:2:
>> include/x86/processor.h:1121:25: warning: 'max_leaf' may be used uninitialized [-Wmaybe-uninitialized]
    1121 |         return max_leaf >= property.function;
         |                ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
   include/x86/processor.h: In function 'main':
   include/x86/processor.h:1106:13: note: 'max_leaf' was declared here
    1106 |         u32 max_leaf;
         |             ^~~~~~~~
   At top level:
   cc1: note: unrecognized command-line option '-Wno-gnu-variable-sized-type-not-at-end' may have been intended to silence earlier diagnostics

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
