Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775094;
	b=1jxHE2vaMMEpWE1pFav7U87bbxja092u5SWVzgSlpA5bOP397PdFNpkq9IIPr9wUaDRz
	 q98jLsCTyJMaezm36whA4fBsymMaIqrDdPkkm2ReyOIlctUZFfYKtsMoa3otL+JYSHY4u
	 3lQ7bCXr8CMnQDxVcPHXkqvpJVuy3NuXbRsAYtgFiCURNSk5oRRhvHsfyso2+C4+rgmHI
	 NEkez94ucqnFHzp0+Lg+BC3DnemVmjZCsipbIH8D4eWBQ8fOYp6cO3dfD/C7r/fwD8HjC
	 +0n2DRLkXwA1BhuPuAH5hGbl4tZ4U5OGoyvc4535DJ8FYSG+fkrPlgqnLPPcKm03SxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775094;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=KuK/SiTOgzNoR1Ot4NrQslegz9MI1cLLpk/KLsrVRwk=;
	b=Dsgu3Uv8rY883PAhraBA4MLP5thagW5OglCUGsoXmOAUFk35DEu8iXHehllx687qY/Kd
	 T9hQNEeCmoVmCyFO8rI07W/BMr3/HSFpwVbAX+GgWTqCJ1tjN3aiLwNKi+r9C4l+WBLiX
	 e8gWacRseVB7Y+4my1wYirkQKah7MlFd9yHYpZbTSuuEfVTNJMxj+HvfuGDLwdDIIugc4
	 QYhwVzbJzpDmGzeQ1F4csI20lHL7SJqj7BaK19lu0yJdTlM4QnIrc0sQCXKpwIU2fNRP6
	 dAJD3UvXi7uW5jivSM7l4Z0dSTTGs2uGYW2dCk3Opb0mhh0Z/hL7WFm96PJ5JN3G2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFbEKiF8;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BBF606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 13:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFbEKiF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797775094; x=1829311094;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=KuK/SiTOgzNoR1Ot4NrQslegz9MI1cLLpk/KLsrVRwk=;
  b=QFbEKiF8oGJzvFSqWwXM7bLC3wzLw2HGa6sADP572vj2Wg793/buWVIF
   gqQapzX5WCaDK93o8uioHrWmZp95rfEFKlJvL+Tpa3oJLMH+JxWMAbNFX
   DEpzTXddjyNDnM4e0wH5pGJp0KTeDDvYsJe9tIHh5OnrYnqh/y8ZQXUjN
   SAbW0FzyBsRuy4+mxQs3sx/LZjGPq/rYR59RuvCu+g+a8NSenBa/ysuhZ
   1Pr1wq8UnMvIavoCqlRTHEHi9XLvlnvqpY8uI8NDwEgH9VAg0eVHtvn1m
   CyiTTv78JxjiOY4QVHqeeCLs131ywS/Id3HrIqs84zpL9M+s/MU/BDtou
   Q==;
X-CSE-ConnectionGUID: X/+p/JSKQE62TvN6Xvewdg==
X-CSE-MsgGUID: VZuf6n8OSJOCOOXfoDtDaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6886772"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6886772"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 05:58:13 -0800
X-CSE-ConnectionGUID: CGgkySBVTlGiMiJtIbl40A==
X-CSE-MsgGUID: uXzMKSQ9RY2PtPGp3q8L9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18721893"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 20 Dec 2026 05:58:13 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfHQQ-0000000006d-1NQv;
	Sun, 20 Dec 2026 13:58:10 +0000
Date: Sun, 20 Dec 2026 14:57:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220145400.IzmuDp8k-lkp@intel.com>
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
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: dri-devel@lists.freedesktop.org
CC: jani.nikula@intel.com
CC: jeevan.b@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: x86_64-randconfig-2101-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220145400.IzmuDp8k-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220145400.IzmuDp8k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220145400.IzmuDp8k-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'i2c_bit_algo' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
