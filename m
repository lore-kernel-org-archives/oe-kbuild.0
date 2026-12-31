Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701358;
	b=Lkg+WB0f05aoEHZckdj4tsKFs43V6RE9V/VPYEx9iCpl3nBO0XYlzgtTsplEevtPH0Q3
	 AsS6p1OHMJJ5zoEHOQpx3ordm1UWi2JCnI9GZQS91j/ZO2M8UoxesKJmTzuYYy/eeygrO
	 HqujoWQMzF7hc/NSVQcszXTUOAmsRx2jrOYqE8HqtPjSNhLTJKQWZnUJ1VHy5fIIMx9e8
	 eCSf/ut9iX7TDoF4e1ksh6wqMgLoZHvoDeK2UIy7NeU/UvwakqG+PwwO6ORYHl9d6DQ26
	 rXiJf9iWwnw5WpfYgJWEHcx00fLJNAMjTDcVg/4FiK1YO+SgqC2RKFsHqycNl48sWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701358;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=M7pA+BGWiBuMRb+dwa/St4diSrJyECVCyZkS3nSpGx8=;
	b=kPApYErSwc46p8N16gezzDHpUXbWToEUsjmguHMGwWad1TEW/G3qtXprGcEPT0oPOPxJ
	 vyPcpOBa3veseKz6aHROO9TT+Uq/aLXJKm9YQZdV6624/Zhr+ENuNq6BPlL5+VI78ir3k
	 BCUyBRy1UUw/sGO7vcQNcUlaTkkMDVafIBRGeixSvSlTRCE55yHK2iI8ynEDF0oNMRCqC
	 Q1DzClEbA8ScQUbM8YHno36oRwzR99fnptbx0vP4OGccnywHttNW5SrhrKQL4ybYxSf0m
	 tAV/qxVHSmkOnkp24ZvcUdIYXuC/WsIrrJTAYPaPaguQnOEe7yLeckcpjL5bR82/YLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lBW3gsZk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A67606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 07:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lBW3gsZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701357; x=1830237357;
  h=date:from:to:cc:subject:message-id;
  bh=M7pA+BGWiBuMRb+dwa/St4diSrJyECVCyZkS3nSpGx8=;
  b=lBW3gsZkID1BtkBmrhpYKgsXXYjxan8lEd1MUKuhixn1DvsYyebnnf4Z
   NyeNnD25/DtbRwh/XBp8JAjXzEqDnWcJf9B+preDEb9AbjxU9pEcdB1rN
   2ZSwtjKVgNkf6impG4fuqtWaH0foD6hCYML7RWUO+1ycS3XYokdZU6RNu
   HPOWkil0LxWX1NQghMaDTj392DtufxUVy2g/6WUWGasw5HAbcG5BFDYFs
   H/o+JU2AG1mRmK1yTz9upiHyMldgF9y6eumE45nEtQYZzwSkiLCwMvOQH
   +ND8Z5PFtoTAmxMbU804OsHeokNaT7E/oBbDJXUpSoN2274zXFoN4lHQ7
   A==;
X-CSE-ConnectionGUID: k4YOwYKvRLKAL3DGE/SAHw==
X-CSE-MsgGUID: LZHvBpFbSEmkOLEsk+CPiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7637081"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7637081"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:15:57 -0800
X-CSE-ConnectionGUID: vDvAno8kSDaCd0y3MTtn2g==
X-CSE-MsgGUID: xhYinz5MTv65pvOBmlSFdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21148100"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 23:15:55 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjAO9-000000000Kh-0WUD;
	Thu, 31 Dec 2026 07:15:53 +0000
Date: Thu, 31 Dec 2026 08:15:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [sudeep-holla:b4/ffa_ns_sgi_gicv3 2/7]
 Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml:
 properties:arm,secure-donated-ns-sgi-ranges:items:0: 'anyOf' conditional
 failed, one must be fixed:
Message-ID: <20261231081109.Y6WgkNZC-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sudeep Holla <sudeep.holla@kernel.org>
CC: linux-doc@vger.kernel.org

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git b4/ffa_ns_sgi_gicv3
head:   abed28468494ba018b5c371dd0bbcefe8360b44e
commit: ddd64f0bf3688a020e3ff47632db514a8d67da73 [2/7] dt-bindings: interrupt-controller: Add support for secure donated SGIs
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: mips-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231081109.Y6WgkNZC-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231081109.Y6WgkNZC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231081109.Y6WgkNZC-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml: properties:arm,secure-donated-ns-sgi-ranges:items:0: 'anyOf' conditional failed, one must be fixed:
   	'items' is a required property
   	'minItems' is a required property
   	'maxItems' is a required property
   	from schema $id: http://devicetree.org/meta-schemas/items.yaml
   Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml: properties:arm,secure-donated-ns-sgi-ranges:items:1: 'anyOf' conditional failed, one must be fixed:
   	'items' is a required property
   	'minItems' is a required property
   	'maxItems' is a required property
   	from schema $id: http://devicetree.org/meta-schemas/items.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
