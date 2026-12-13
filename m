Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126376;
	b=QKVCH/eJljtsq1PcOg717DKlPfL4uo/OEZTf8GHbAh7esEwQPenWHEw2KrJiwhQoZ7Pz
	 kFVtlNcfPQZYlQSDfHaw1aiY+6eSLnQF62D5N6WQ9Z4OoLE+ndoDlDRmu0F9ar2M9A/EL
	 KXJC70vaz/YaDPfwNT/t/3Qv+pS9aIPjapCn8yMHDl88q2TAFjkJAlUqUhbezFusIG+jW
	 rjCeo7eHzwFejVjrR0A4TFnJQ4X3BI5ay3q63Q8T/Osf//jfAKwxNFhkEGvG997th1GmW
	 m95/RRWy81y6+pzV1xuKEuzuCE4p/eRLS/y7PSEaLfcVAIYZk0eTe+YK/YnWIjDogtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=y/DvEmRD/ynE38nN0ryBaqyA2CQv1nEoTcbEa/Q4yuU=;
	b=kVluQTumB2OIgAlg/3w3efZGBP+3YsbLX6Y0VCd4h9nc33FvpmbdkHkp+XSDHZiBKBu0
	 yqxkWc4fA0dm3pygX3XWjs4cUV+Ggr0uSSsgTGVonOBYzshyMLuLd36zKc1embwLnP1S7
	 ILG435jxSCXeAzdwEhEw0WO6Hc1wgjv2hQiE2eisq1j++ZT1mA/+GuyJmbpI0AJibafZM
	 MkO5uX31j9Vjn7ENfFrYMefh1BS+legp7aYMcCp1cKz8GNwY6UCECDJzEVvAdc9j1qNhE
	 cfVWPskf2wzDsDCQIxokgZf6T9CbXWYNJyqchVFj0eCbJWL3zBDNwQJOrGezVouTyfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KseN16pn;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C20C606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 01:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C20C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KseN16pn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797126376; x=1828662376;
  h=date:from:to:cc:subject:message-id;
  bh=y/DvEmRD/ynE38nN0ryBaqyA2CQv1nEoTcbEa/Q4yuU=;
  b=KseN16pnyzvl9+9zTqq7UpDiZbJZJj4OsjpBVtHq/HHrFYDxRK3IJwHk
   Cgpd3ea8bjsnnC70Bqd7w9JqdrF0H/xSNuqsV2nW1sAwTZFeL1zGITNck
   Z2DfooQ7vnPihDjBu3aHoRePZbXiLSSD2i6sibk1whaA+uqf+q4ywqAWo
   +D6Ih6em/e6e3YzyK3j3ssagDz9tDvC8imi6X2Xl/5SfhDUsBOjQW2QC9
   aqFpIk8hNY8NRhFg1wsan8/LsrGTKP2HLZGuTjmEqZzQUMSnE6Y2BOOzW
   tKH1DFvrd/6LF9OzU9EEmQ5Nctq0lJXVaMn6gYTelZUc0jvXe9mHT1M0C
   g==;
X-CSE-ConnectionGUID: aoJoWjBbTL6pKglVrfCGxA==
X-CSE-MsgGUID: 85oeKOoyShWYz4F14Gc8Dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6205361"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6205361"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 17:46:16 -0800
X-CSE-ConnectionGUID: KgGTTrBqQzWYbXRZaQlWcA==
X-CSE-MsgGUID: avvg9ZD3ShqG3ByB/QIWyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16851665"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 12 Dec 2026 17:46:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcYfE-000000002J5-31dw;
	Sun, 13 Dec 2026 01:46:12 +0000
Date: Sun, 13 Dec 2026 02:45:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/406]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261213024204.7fNObxjD-lkp@intel.com>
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
TO: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/406] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 32 hours ago
:::::: commit date: 5 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213024204.7fNObxjD-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213024204.7fNObxjD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213024204.7fNObxjD-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
