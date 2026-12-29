Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566126;
	b=Q1ldPSYxcual82p9XvDrvqPU7ytlTvFsRzRAD4kZgVOqtFdMjownKBlELf/Rvd1UBB7s
	 dJD02laVU2FCTaqy7EJVif4lQH3jJDIuDWJL54NSax37E3tjwJUBbMDRpQWDIWwWPSMf9
	 6awDzhQSa26+CDt39hrjxNeqeaVn8r8PEcRWcY8XKn76T0CdJrI3JSpEpT4gSA/bQ3NPk
	 7y2hnoQwkYem+7BlijPtzUzVki7kqYJ9Tzqn9Ct/eE9JS7W+Y5NuHV6e6nvjUe5V7Z9cx
	 fN3UvNA1Ne7LZT35A7Nz5IB1xx88GaPWp1TYDn8BYyjDNKAdCdw1z/cZDuYB0M+ba5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lLJSM6q+L1/WcgX4lebNTgHKErehKRFPUUURqVpgrSg=;
	b=EYmtuZfi5qEZlYRArpxeZjBB828PMJUSe6Mlx65KHC7Mt7eETgvin+bi6wuW4LjlRWdP
	 WNjwDWmQcMcIWaKcInXbtGJu1HxpCXfRe+TgMEa8cQAPzcz+8KxAXQhCXIlXGGYSXfhB5
	 8/nu4i6FHpi04tAj2MxjnYAp9hHZBCUIxqPADRky/UyM1pzTo7WQKVKndc9eXhhj8EEnH
	 pCDcJ1SI6Gt6ts2Z/8kE2BZkTpknh5pTco4N4SsPiX49uJuIKc+fYilB6Fw/WCJfILaZm
	 E2tJlbwdsybR8EJCwuoZ2+Gwos1WWH27MR+LEMv2dveTOMKBH+4hx1E3z68AaloIUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2xJtxOf;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8299606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 17:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8299606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2xJtxOf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798566126; x=1830102126;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lLJSM6q+L1/WcgX4lebNTgHKErehKRFPUUURqVpgrSg=;
  b=G2xJtxOfsBm9qTwG/zgLASlyZZdTnKChF5S5/8Hjp7d/dj9hB0bY43Gl
   ajm/Y68iUrlT9obLGSOTe5VTJTYR9byL3FMn3DPZmsRFAoG8BdKM3CdFF
   wU5R3SHQwhj5u1W2UlGV7FObkMXoAlKvwCWRxNqHFqLJX85pQ6PU/o6qF
   FAQPaiih3d1zOVyjyEIlWiwJ2U63EzwJ0b9btps3GF69C80POFU9Xg+nb
   figMCtW/1ww/TO840S9GNuNsFFDWMgCSnd26XxLzVTTKxpTWLef2X9KEM
   gviTwc5n+JiD/cptoboo4kQbQXz/PV9o3zNi2C0LHUItxtVK0JkLpMX/K
   g==;
X-CSE-ConnectionGUID: JqEsr79UTqKw3s7GEezgDw==
X-CSE-MsgGUID: 8HHXo/0YSF64IN4J/nXT9g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7442170"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7442170"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:42:06 -0800
X-CSE-ConnectionGUID: zUshpPzYT9mTOWzsBRMWVg==
X-CSE-MsgGUID: jFbO6MAyRUC7o8B5J4UUFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20186479"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 09:42:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibD0-000000004I7-05pw;
	Tue, 29 Dec 2026 17:42:02 +0000
Date: Tue, 29 Dec 2026 18:41:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v5 5/5] powerpc/kexec: Avoid reversing /cpus nodes in
 update_cpus_node()
Message-ID: <20261229183245.VxUn4vtJ-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261226014100.240260-12-srikar@linux.ibm.com>
References: <20261226014100.240260-12-srikar@linux.ibm.com>
TO: Srikar Dronamraju <srikar@linux.ibm.com>
TO: "linuxppc-dev" <linuxppc-dev@lists.ozlabs.org>
TO: Madhavan Srinivasan <maddy@linux.ibm.com>
TO: Michael Ellerman <mpe@ellerman.id.au>
TO: Nicholas Piggin <npiggin@gmail.com>
TO: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
TO: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
TO: Shrikanth Hegde <sshegde@linux.ibm.com>
TO: Hari Bathini <hbathini@linux.ibm.com>
TO: Sourabh Jain <sourabhjain@linux.ibm.com>
CC: Anushree Mathur <anushree.mathur@linux.ibm.com>
CC: Shivang Upadhyay <shivangu@linux.ibm.com>
CC: Jinjie Ruan <ruanjinjie@huawei.com>
CC: Srikar Dronamraju <srikar@linux.ibm.com>
CC: kexec@lists.infradead.org
CC: Samir M <samir@linux.ibm.com>

Hi Srikar,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 18aa406c518c80e1665c73b7295b7c7a4e296a17]

url:    https://github.com/intel-lab-lkp/linux/commits/Srikar-Dronamraju/crash-Add-crash_update_hotplug-helper-for-arch-specific-image-updates/20261226-071100
base:   18aa406c518c80e1665c73b7295b7c7a4e296a17
patch link:    https://lore.kernel.org/r/20261226014100.240260-12-srikar%40linux.ibm.com
patch subject: [PATCH v5 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: powerpc64-randconfig-r2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229183245.VxUn4vtJ-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229183245.VxUn4vtJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/powerpc/kexec/core_64.c:637:3-14: ERROR: probable double put.

vim +637 arch/powerpc/kexec/core_64.c

f543a70c0577e8 Srikar Dronamraju 2026-12-26  564  
0857beff9c1ec8 Sourabh Jain      2024-03-26  565  /**
0857beff9c1ec8 Sourabh Jain      2024-03-26  566   * update_cpus_node - Update cpus node of flattened device tree using of_root
0857beff9c1ec8 Sourabh Jain      2024-03-26  567   *                    device node.
0857beff9c1ec8 Sourabh Jain      2024-03-26  568   * @fdt:              Flattened device tree of the kernel.
0857beff9c1ec8 Sourabh Jain      2024-03-26  569   *
0857beff9c1ec8 Sourabh Jain      2024-03-26  570   * Returns 0 on success, negative errno on error.
932bed41217059 Sourabh Jain      2024-05-10  571   *
932bed41217059 Sourabh Jain      2024-05-10  572   * Note: expecting no subnodes under /cpus/<node> with device_type == "cpu".
932bed41217059 Sourabh Jain      2024-05-10  573   * If this changes, update this function to include them.
0857beff9c1ec8 Sourabh Jain      2024-03-26  574   */
0857beff9c1ec8 Sourabh Jain      2024-03-26  575  int update_cpus_node(void *fdt)
0857beff9c1ec8 Sourabh Jain      2024-03-26  576  {
932bed41217059 Sourabh Jain      2024-05-10  577  	int prev_node_offset;
932bed41217059 Sourabh Jain      2024-05-10  578  	const struct fdt_property *prop;
f543a70c0577e8 Srikar Dronamraju 2026-12-26  579  	struct device_node *cpus_node, *dn, **cpu_nodes;
f543a70c0577e8 Srikar Dronamraju 2026-12-26  580  	int cpus_offset, cpus_subnode_offset, nr_cpus, i, ret = 0;
0857beff9c1ec8 Sourabh Jain      2024-03-26  581  
0857beff9c1ec8 Sourabh Jain      2024-03-26  582  	cpus_offset = fdt_path_offset(fdt, "/cpus");
0857beff9c1ec8 Sourabh Jain      2024-03-26  583  	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
0857beff9c1ec8 Sourabh Jain      2024-03-26  584  		pr_err("Malformed device tree: error reading /cpus node: %s\n",
0857beff9c1ec8 Sourabh Jain      2024-03-26  585  		       fdt_strerror(cpus_offset));
0857beff9c1ec8 Sourabh Jain      2024-03-26  586  		return cpus_offset;
0857beff9c1ec8 Sourabh Jain      2024-03-26  587  	}
0857beff9c1ec8 Sourabh Jain      2024-03-26  588  
932bed41217059 Sourabh Jain      2024-05-10  589  	prev_node_offset = cpus_offset;
932bed41217059 Sourabh Jain      2024-05-10  590  	/* Delete sub-nodes of /cpus node with device_type == "cpu" */
932bed41217059 Sourabh Jain      2024-05-10  591  	for (cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset); cpus_subnode_offset >= 0;) {
932bed41217059 Sourabh Jain      2024-05-10  592  		/* Ignore nodes that do not have a device_type property or device_type != "cpu" */
932bed41217059 Sourabh Jain      2024-05-10  593  		prop = fdt_get_property(fdt, cpus_subnode_offset, "device_type", NULL);
932bed41217059 Sourabh Jain      2024-05-10  594  		if (!prop || strcmp(prop->data, "cpu")) {
932bed41217059 Sourabh Jain      2024-05-10  595  			prev_node_offset = cpus_subnode_offset;
932bed41217059 Sourabh Jain      2024-05-10  596  			goto next_node;
932bed41217059 Sourabh Jain      2024-05-10  597  		}
932bed41217059 Sourabh Jain      2024-05-10  598  
932bed41217059 Sourabh Jain      2024-05-10  599  		ret = fdt_del_node(fdt, cpus_subnode_offset);
0857beff9c1ec8 Sourabh Jain      2024-03-26  600  		if (ret < 0) {
932bed41217059 Sourabh Jain      2024-05-10  601  			pr_err("Failed to delete a cpus sub-node: %s\n", fdt_strerror(ret));
932bed41217059 Sourabh Jain      2024-05-10  602  			return ret;
0857beff9c1ec8 Sourabh Jain      2024-03-26  603  		}
932bed41217059 Sourabh Jain      2024-05-10  604  next_node:
932bed41217059 Sourabh Jain      2024-05-10  605  		if (prev_node_offset == cpus_offset)
932bed41217059 Sourabh Jain      2024-05-10  606  			cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset);
932bed41217059 Sourabh Jain      2024-05-10  607  		else
932bed41217059 Sourabh Jain      2024-05-10  608  			cpus_subnode_offset = fdt_next_subnode(fdt, prev_node_offset);
0857beff9c1ec8 Sourabh Jain      2024-03-26  609  	}
0857beff9c1ec8 Sourabh Jain      2024-03-26  610  
932bed41217059 Sourabh Jain      2024-05-10  611  	cpus_node = of_find_node_by_path("/cpus");
932bed41217059 Sourabh Jain      2024-05-10  612  	/* Fail here to avoid kexec/kdump kernel boot hung */
932bed41217059 Sourabh Jain      2024-05-10  613  	if (!cpus_node) {
932bed41217059 Sourabh Jain      2024-05-10  614  		pr_err("No /cpus node found\n");
0857beff9c1ec8 Sourabh Jain      2024-03-26  615  		return -EINVAL;
0857beff9c1ec8 Sourabh Jain      2024-03-26  616  	}
0857beff9c1ec8 Sourabh Jain      2024-03-26  617  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  618  retry:
f543a70c0577e8 Srikar Dronamraju 2026-12-26  619  	nr_cpus = 0;
932bed41217059 Sourabh Jain      2024-05-10  620  	for_each_child_of_node(cpus_node, dn) {
f543a70c0577e8 Srikar Dronamraju 2026-12-26  621  		if (of_node_is_type(dn, "cpu"))
f543a70c0577e8 Srikar Dronamraju 2026-12-26  622  			nr_cpus++;
0857beff9c1ec8 Sourabh Jain      2024-03-26  623  	}
0857beff9c1ec8 Sourabh Jain      2024-03-26  624  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  625  	cpu_nodes = kcalloc(nr_cpus, sizeof(*cpu_nodes), GFP_KERNEL);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  626  	if (!cpu_nodes) {
932bed41217059 Sourabh Jain      2024-05-10  627  		of_node_put(cpus_node);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  628  		return -ENOMEM;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  629  	}
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  630  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  631  	i = 0;
f543a70c0577e8 Srikar Dronamraju 2026-12-26  632  	for_each_child_of_node(cpus_node, dn) {
f543a70c0577e8 Srikar Dronamraju 2026-12-26  633  		if (!of_node_is_type(dn, "cpu"))
f543a70c0577e8 Srikar Dronamraju 2026-12-26  634  			continue;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  635  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  636  		if (i >= nr_cpus) {
f543a70c0577e8 Srikar Dronamraju 2026-12-26 @637  			of_node_put(dn);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  638  			while (i > 0)
f543a70c0577e8 Srikar Dronamraju 2026-12-26  639  				of_node_put(cpu_nodes[--i]);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  640  			kfree(cpu_nodes);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  641  			goto retry;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  642  		}
f543a70c0577e8 Srikar Dronamraju 2026-12-26  643  		cpu_nodes[i++] = of_node_get(dn);
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  644  	}
f543a70c0577e8 Srikar Dronamraju 2026-12-26  645  	/* Update nr_cpus in case nodes were detached between the two walks */
f543a70c0577e8 Srikar Dronamraju 2026-12-26  646  	nr_cpus = i;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  647  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  648  	/*
f543a70c0577e8 Srikar Dronamraju 2026-12-26  649  	 * Sort in descending hardware CPU ID order so fdt_add_subnode()
f543a70c0577e8 Srikar Dronamraju 2026-12-26  650  	 * inserts them into the FDT in ascending order, even after DLPAR
f543a70c0577e8 Srikar Dronamraju 2026-12-26  651  	 * add/remove operations have reordered of_root's child list.
f543a70c0577e8 Srikar Dronamraju 2026-12-26  652  	 */
f543a70c0577e8 Srikar Dronamraju 2026-12-26  653  	sort(cpu_nodes, nr_cpus, sizeof(*cpu_nodes), cpu_node_cmp, NULL);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  654  	for (i = 0; i < nr_cpus; i++) {
f543a70c0577e8 Srikar Dronamraju 2026-12-26  655  		ret = add_cpu_node_fdt(cpu_nodes[i], fdt);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  656  		if (ret < 0)
f543a70c0577e8 Srikar Dronamraju 2026-12-26  657  			break;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  658  	}
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  659  
f543a70c0577e8 Srikar Dronamraju 2026-12-26  660  	for (i = 0; i < nr_cpus; i++)
f543a70c0577e8 Srikar Dronamraju 2026-12-26  661  		of_node_put(cpu_nodes[i]);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  662  	kfree(cpu_nodes);
f543a70c0577e8 Srikar Dronamraju 2026-12-26  663  	of_node_put(cpus_node);
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  664  	return ret;
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  665  }
f543a70c0577e8 Srikar Dronamraju 2026-12-26  666  #endif /* CONFIG_KEXEC_FILE */
8883aa2e461ac5 Srikar Dronamraju 2026-12-26  667  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
