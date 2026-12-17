Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544098;
	b=bkhkhrBDS4GZbohBvdfE7dN2CCh3J7Y0O7/H78hoInmIJ/bGhByp8hgv4Q1eSepfiGq0
	 /Bl9ERrRimdE2OQsE5M0tw6juUhOQIL9QuhO6qmSxiVSsC4xV9NDaJ9XWHlpEzoaq2w//
	 QMvNV0krPDdBq2S+7IpBS5MN9j3N8WXWZVEipBsHRTZ0QKl8xnA8+S6ZT0wAssgtDk5b+
	 jN3MgDeBfz8unI+MARz8ay9TV33jCghLSo+WwW10GyTfo+fLH9h7Fie6OgTGQC/jkdjk9
	 krlIZVreqOY+aZPeICYkuaxATD1q8zkjIWtNBqzwtr2Fs5FIL6B8kmtP4Fgl7I/nrxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544098;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=rouLNufm8LO/n1ed6vH4mfT2UG1GtE7EvcDwMehsolc=;
	b=U0wT9a7C8jXDwjnwXRu9GMh0ULHsNnLgBuC7UHLXYkfMKvpkDFMz8HSlRevn/5eesrvj
	 jLa90QtteQxa4Kg3crLOO4ce+XOz/M7rLMqUYxKiBFYst1q2lupjUfrkLmnozCAr08ZLI
	 3/eQzWHq9ta6xBiZU66AUmbkkmNDACQFzR7/8Dl+dpgLcX7rrg6Yjr4Z/X4IDDR1Hxo8S
	 0Isj0hdO2TTexfLtnkJJuhCCHfc9zJrK4+yh+vUJbG1qOqYHWMRLFuhi0/JeWSL9kavlj
	 72GYAe39N/TMsonN6702n/zO0sUKRHQ8JY8NAKAZ7wmdaCvKG63U15SbMqpd8pHNrow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlxPoRUv;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0BB606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 21:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlxPoRUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797544098; x=1829080098;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rouLNufm8LO/n1ed6vH4mfT2UG1GtE7EvcDwMehsolc=;
  b=PlxPoRUv1lmUgC+gA/tb1uGsQWjr4ylKQLNcWSvcl9MCyMitFtZVbnlJ
   LtEmItBd0Wkoc3w6bWJmwWuZbJaoa8nTfUvZOISWQS/RNbr9bac2xgSay
   b0zpoa0xS3uPstR+dWAYqxnckDQuS8shKdeWjEoYO0YnIPTw2AREVknKS
   EFJhuQIOGNxE+i5FlBDK7FYlkSpP+B4DLjzkjZ8bLGesnBsp1drtXraoE
   r40HaHkl9gpZPTEQCWMvG6HgXMoZvdRFi4/99W9HRjG75zNzL054fxql1
   ELeVsJgyCnwfsFJIV2PFG/3YJLt3a72hdlRuFx2LYjenk56kIOcfF6+wD
   g==;
X-CSE-ConnectionGUID: sK2gpd0zSgqylXIBvtOFFg==
X-CSE-MsgGUID: +J3BQfjGSwCbLzq0/HN7cQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6681786"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6681786"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:48:17 -0800
X-CSE-ConnectionGUID: 4RlMDL2qRpWGA6QiDqE9BQ==
X-CSE-MsgGUID: n703FquHR8m9tuMHN2lLXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17919421"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 17 Dec 2026 13:48:15 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeJKe-00000000OZf-1TNT;
	Thu, 17 Dec 2026 21:48:12 +0000
Date: Fri, 18 Dec 2026 05:48:06 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2] cpufreq: Allow a terminator after a full-length
 driver name
Message-ID: <20261218054402.vhcXfDgL-lkp@intel.com>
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
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
References: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
TO: Anggara Putra <anggaraputra87.ap@gmail.com>
TO: linux-pm@vger.kernel.org
CC: rafael@kernel.org
CC: viresh.kumar@linaro.org
CC: linux-hardening@vger.kernel.org

Hi Anggara,

kernel test robot noticed the following build errors:

[auto build test ERROR on rafael-pm/linux-next]
[also build test ERROR on rafael-pm/bleeding-edge amd-pstate/linux-next amd-pstate/bleeding-edge linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Anggara-Putra/cpufreq-Allow-a-terminator-after-a-full-length-driver-name/20261203-224750
base:   https://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git linux-next
patch link:    https://lore.kernel.org/r/CALo22m3zGuEk3%2B%2B3g4JNrvH8OcGB0C%2Bj1PLBmKPgqEM4TsnVhA%40mail.gmail.com
patch subject: [PATCH v2] cpufreq: Allow a terminator after a full-length driver name
:::::: branch date: 2 weeks ago
:::::: commit date: 2 weeks ago
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261218/20261218054402.vhcXfDgL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project efc8d1c02a1b2efdf2d531c2fc5c371139635f79)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218054402.vhcXfDgL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218054402.vhcXfDgL-lkp@intel.com/

All errors (new ones prefixed by >>):

   llvm-nm: error: rust/helpers/helpers.o: No such file or directory
>> error[E0308]: mismatched types
   --> rust/kernel/cpufreq.rs:940:15
   |
   940 |         name: Self::copy_name(T::NAME),
   |               ^^^^^^^^^^^^^^^^^^^^^^^^ expected an array with a size of 17, found one with a size of 16

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
