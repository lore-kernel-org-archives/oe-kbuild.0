Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566726;
	b=HDnBU5yWFDUta2hoOQp55xUkKwTykhV8BOn8Ql0U7GfwHvMF7+ysKRW3KO9KdpUQ2+oj
	 n078g477lNDh7Yd7DJ3wUlZubUHmtWP2wLFc7fI8tTDn8QDpNo953OEEz/lHNbgWDUh+M
	 PkgKWcObYujgoWmJ318SpxQv27yJhPhp/WBiXyjM5rjspwsTJWZ0L+JeCzmuLsgQxhUAe
	 CoV7TcrdsULy7xlyHqIYOgzp+G/1I/nUmCy6nMFoXh32XQcMcgPTIXyzcelL6525Mzwgr
	 rfVt5/CML+Tol9Q5W2IsMS1wNJWy0I6GhSsbNfUna7r94UxpeNP7+/eV28Vp8tABqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=r5keE3rpW05WmcPqmmoW6cgqDMWuVjM7OTgAKKJde68=;
	b=raORghntMiT15EnmrohoEpb144a/nXv+E1ZguJtWtkRJlptQKADxJK2v77QM90sXIJ5V
	 NjVBrGYd+D2yJjYv7tdeSZ705S4rHWO7Cd5wwLrFT2V/u0ABnTvd/G7tgxo2AlSjHnR8X
	 12/wAwUb+n/QDi5C6DDGMnH+8RmtYhHBAqXD4XyGnpXSDNSScKSU8CzoQ6tEzFviZQzhb
	 WzXLhaYP0zsgoc3xo85YfGjWbdpTLdiSfm1oncQaMOiqpt9G/TJVNMJWqRtA3JOeCaJ0G
	 ZkX7Na5DNAOcMRWYhzOyJ0iLFI8NXVC8Rb25DH5I2CZZ+3LzwD5s1/end3z/IN9Jhpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWQSUOc8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7541F606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 17:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7541F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWQSUOc8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798566725; x=1830102725;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=r5keE3rpW05WmcPqmmoW6cgqDMWuVjM7OTgAKKJde68=;
  b=HWQSUOc89F5N3OmETpPVO4P8q8Fv/lDPYCePAz8YfGcrWOvY6wPb3266
   y3kfHm/nxIW/JTAU8iefHFnYv9WndTXB/An9bLH97jnESd/UxF0z03qAg
   xSW775llp1eHdbKaT2rZdOEYRHFWhQsr8zEunUWe4pOK2VCUSaB0JOymp
   eHIwiAo5C9octQCoakv8SRfLQd43dK18VSV9W5ubO60ZU5CTQnWsWW1qv
   EKa0IjXikyDmcPVGmj8zlyZqB7pIf34BjPxJ3zQpqL5xAfgALv7gm2yBy
   wWrdo6d5hgiuFVfn85GCeIsevCZagDxrZYzc3ofOYvkSHn9Aa0lhvbIhN
   w==;
X-CSE-ConnectionGUID: gT9sGiCVSHOooeqRAWRD1g==
X-CSE-MsgGUID: pUunEPDETbiugVYF2dOfIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7637401"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7637401"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:52:05 -0800
X-CSE-ConnectionGUID: AQx0B866QLCqL/cKYNURug==
X-CSE-MsgGUID: KiF18MjBRcCOgthxgqWcWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20782181"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 09:52:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibMg-000000004IF-0X1X;
	Tue, 29 Dec 2026 17:52:02 +0000
Date: Tue, 29 Dec 2026 18:52:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41
Message-ID: <20261229184757.jmUw5G8b-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261229094756.105166-2-notmissinge@gmail.com>
References: <20261229094756.105166-2-notmissinge@gmail.com>
TO: Akshat Chandra <notmissinge@gmail.com>
TO: jic23@kernel.org
TO: linux-iio@vger.kernel.org
CC: dlechner@baylibre.com
CC: nuno.sa@analog.com
CC: andy@kernel.org
CC: robh@kernel.org
CC: krzk+dt@kernel.org
CC: conor+dt@kernel.org
CC: devicetree@vger.kernel.org
CC: Akshat Chandra <notmissinge@gmail.com>

Hi Akshat,

kernel test robot noticed the following build errors:

[auto build test ERROR on jic23-iio/togreg]
[also build test ERROR on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Akshat-Chandra/dt-bindings-iio-chemical-Add-Sensirion-SGP41/20261229-151754
base:   https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
patch link:    https://lore.kernel.org/r/20261229094756.105166-2-notmissinge%40gmail.com
patch subject: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: csky-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229184757.jmUw5G8b-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229184757.jmUw5G8b-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229184757.jmUw5G8b-lkp@intel.com/

All errors (new ones prefixed by >>):

>> make[3]: *** [Documentation/devicetree/bindings/Makefile:26: Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.example.dts] Error 1
   make[3]: *** Deleting file 'Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.example.dts'
   make[3]: Target 'dt_binding_check' not remade because of errors.

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: ignoring, error parsing file
--
>> Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml:18:12: mapping values are not allowed here
--
>> Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml:18:12: [error] syntax error: mapping values are not allowed here (syntax)
--
>> Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: error loading YAML: mapping values are not allowed here
     in "Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml", line 18, column 12

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
