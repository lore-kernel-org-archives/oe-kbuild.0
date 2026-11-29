Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922016;
	b=NyElWZ/ikp/nzfpDamM2HsnF7U9w+ygxZMrENIMNjIcsaRYtED7xCMv3teotvOoThiva
	 jB/03ViO1BBMzZt11tajmOBHQaj4ko1uHVx5kHbL+KTiVZQl+vHMuB+sGuZIBqCNldM0v
	 8txi1I3gT8ofjZAeELb0W3MxM/pzH7Y471MUEqz90NVTTFHNJ8dX/s4740q0IbF+ZNvb+
	 GoyuxsrHqLJur3Ylg6u2q2Wnhv2RJZaB8oJC1IP0bso+Rb/iVYI8jslqSP79lpJdcpdRh
	 JoK2Jc7AelA9afXGwOYlE986RbY2Jne+aMC3GjMiS93qwSgSRWbPHVZ9/K6F9EfeYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ewbBWF0VUF8M8fMpylG9d+fMRi5ZRPrUfqCQJR5Wgtc=;
	b=t6KHbM9hkNJXd1RqCgXMk6mbHCFrlHg4wpgT6Fdpj/Vc45wPoGE9T1lGNmYupQkqdPAU
	 3NVi4NFeMlAlCWXoq04LSYDNsLMXJNRw1L41Xoeqx9EYDtm+wcoYLCTIeURN+GYF6J5Gg
	 zEZ+z7118ztTQfnBwWMp3JhJBLlV/2xKVWr5H0wpC3wop85td/UApYqt/SN1j0eD/il+j
	 krhcKTjO9ZkSYcxJ60LJRMxzrxxe8IJVWchZVOyUKcN3m9LaF2A2MUvOdy3KhTj1tq74c
	 vdN5rIB3OUCBOjZerzyIRngWcKPPMM70cuGWfnz/VAvV8mNASm7a8EP3eWjXQXkDQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nptn7VPe;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622DB606A339
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 03:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nptn7VPe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795922012; x=1827458012;
  h=date:from:to:cc:subject:message-id;
  bh=xBPoqTndVlp0TWbvoqAvuECKsY9czPJcFofnV90HO90=;
  b=Nptn7VPedJPaAzNpF9iA+5/84R8E7KHcd1Hr5itj/aap26C0pFTHGFd1
   Sghq6AAJPdkfEWZMMW5p4G5buSZWCe6wCbtHzA5rVliexJ3Jd2VvtPCfj
   3CEqbDU4MYvlpD95z2Yk3hFQJsvpJabpfKn4CX2mxT9BorSH45TgkiRMM
   tizWUekJrPsMN1BSalOk3uLuHgROcyG9sJWGrVoHqMsZ8Mf3aOEh15WJG
   N3rUfS/mw4dYOF6en0vVRfEbFpqguioJHR3pd1Gs3bzdzAbtvtQWCYjII
   oDTHLb9hbpbidkGqWO9X60HKjQ2HFjDT9JqiiwGUX2LbgxY/5wIJQjYd4
   g==;
X-CSE-ConnectionGUID: pKKXAAmORBKOugZVPYVWyQ==
X-CSE-MsgGUID: NkKDbEozQ5aHh/loEozVvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4687691"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4687691"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 19:13:31 -0800
X-CSE-ConnectionGUID: e/cVeF4TT5+/99pkKr7j1Q==
X-CSE-MsgGUID: eRq+U7OcRgiu5+m4JqGjXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="14330836"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 28 Nov 2026 19:13:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXVLb-000000000v0-3TYa;
	Sun, 29 Nov 2026 03:13:03 +0000
Date: Sun, 29 Nov 2026 04:12:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rw-misc:muse-wip 8/9] drivers/mtd/muse.c:892:16: error:
 call to undeclared function 'task_tgid_vnr'; ISO C99 and later do not support
 implicit function declarations
Message-ID: <20261129040859.5EM7iUPM-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Richard Weinberger <richard@nod.at>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rw/misc.git muse-wip
head:   77047033a75a5bf807b2376d08edd9ce12ed67ec
commit: c1a3aa10457c384873e85a0f50cb8a5065689c3a [8/9] mtd: Implement MUSE - MTD in userspace
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: hexagon-randconfig-r2310-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129040859.5EM7iUPM-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129040859.5EM7iUPM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129040859.5EM7iUPM-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> drivers/mtd/muse.c:892:16: error: call to undeclared function 'task_tgid_vnr'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     892 |         mc->creator = task_tgid_vnr(current);
         |                       ^
>> drivers/mtd/muse.c:972:7: error: call to undeclared function 'capable'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     972 |         if (!capable(CAP_SYS_ADMIN))
         |              ^
>> drivers/mtd/muse.c:972:15: error: use of undeclared identifier 'CAP_SYS_ADMIN'
     972 |         if (!capable(CAP_SYS_ADMIN))
         |                      ^
>> drivers/mtd/muse.c:1001:6: error: incomplete definition of type 'struct file'
    1001 |         file->private_data = fud;
         |         ~~~~^
   include/linux/shm.h:9:8: note: forward declaration of 'struct file'
       9 | struct file;
         |        ^
>> drivers/mtd/muse.c:1036:31: warning: tentative definition of variable with internal linkage has incomplete non-array type 'struct file_operations' [-Wtentative-definition-incomplete-type]
    1036 | static struct file_operations muse_ctrl_fops;
         |                               ^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
>> drivers/mtd/muse.c:1049:17: error: incomplete type 'struct file_operations' is not assignable
    1049 |         muse_ctrl_fops = fuse_dev_operations;
         |         ~~~~~~~~~~~~~~ ^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
>> drivers/mtd/muse.c:1050:16: error: incomplete definition of type 'struct file_operations'
    1050 |         muse_ctrl_fops.owner = THIS_MODULE;
         |         ~~~~~~~~~~~~~~^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
   drivers/mtd/muse.c:1051:16: error: incomplete definition of type 'struct file_operations'
    1051 |         muse_ctrl_fops.open = muse_ctrl_open;
         |         ~~~~~~~~~~~~~~^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
   drivers/mtd/muse.c:1052:16: error: incomplete definition of type 'struct file_operations'
    1052 |         muse_ctrl_fops.release = muse_ctrl_release;
         |         ~~~~~~~~~~~~~~^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
   drivers/mtd/muse.c:1054:16: error: incomplete definition of type 'struct file_operations'
    1054 |         muse_ctrl_fops.unlocked_ioctl = NULL;
         |         ~~~~~~~~~~~~~~^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
>> drivers/mtd/muse.c:1036:31: error: tentative definition has type 'struct file_operations' that is never completed
    1036 | static struct file_operations muse_ctrl_fops;
         |                               ^
   include/linux/printk.h:758:21: note: forward declaration of 'struct file_operations'
     758 | extern const struct file_operations kmsg_fops;
         |                     ^
   1 warning and 10 errors generated.


vim +/task_tgid_vnr +892 drivers/mtd/muse.c

c1a3aa10457c3848 Richard Weinberger 2020-11-27   836  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   837  static void muse_process_init_reply(struct fuse_args *args, int error)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   838  {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   839  	struct muse_init_args *mia = container_of(args, struct muse_init_args, args);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   840  	struct muse_conn *mc = mia->mc;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   841  	struct muse_init_out *arg = &mia->out;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   842  	struct mtd_info *mtd = &mc->mtd;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   843  	struct muse_mtd_init_ctx *init_ctx = NULL;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   844  	int ret;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   845  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   846  	init_ctx = kzalloc(sizeof(*init_ctx), GFP_KERNEL);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   847  	if (!init_ctx)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   848  		goto abort;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   849  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   850  	init_ctx->mc = mc;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   851  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   852  	if (error || arg->fuse_major != FUSE_KERNEL_VERSION || arg->fuse_minor < 48)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   853  		goto free_ctx;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   854  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   855  	mc->max_read = max_t(unsigned int, arg->max_read, 4096);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   856  	mc->max_write = max_t(unsigned int, arg->max_write, 4096);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   857  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   858  	ret = muse_parse_mtdreq(mia->info, args->out_args[1].size, mtd,
c1a3aa10457c3848 Richard Weinberger 2020-11-27   859  				&init_ctx->pd);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   860  	if (ret)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   861  		goto free_ctx;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   862  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   863  	mtd->_erase = muse_mtd_erase;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   864  	mtd->_sync = muse_mtd_sync;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   865  	mtd->_read_oob = muse_mtd_read_oob;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   866  	mtd->_write_oob = muse_mtd_write_oob;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   867  	mtd->_get_device = muse_mtd_get_device;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   868  	mtd->_put_device = muse_mtd_put_device;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   869  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   870  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27   871  	 * Bad blocks make only sense on NAND devices.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   872  	 * As soon _block_isbad is set, upper layer such as
c1a3aa10457c3848 Richard Weinberger 2020-11-27   873  	 * UBI expects a working _block_isbad, so userspace
c1a3aa10457c3848 Richard Weinberger 2020-11-27   874  	 * has to implement MUSE_ISBAD.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   875  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27   876  	if (mtd_type_is_nand(mtd)) {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   877  		mtd->_block_isbad = muse_mtd_isbad;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   878  		mtd->_block_markbad = muse_mtd_markbad;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   879  	}
c1a3aa10457c3848 Richard Weinberger 2020-11-27   880  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   881  	mtd->priv = mc;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   882  	mtd->owner = THIS_MODULE;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   883  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   884  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27   885  	 * We want one READ/WRITE op per MTD io. So the MTD pagesize plus
c1a3aa10457c3848 Richard Weinberger 2020-11-27   886  	 * the out-of-band area needs to fit into max_write/max_read
c1a3aa10457c3848 Richard Weinberger 2020-11-27   887  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27   888  	if (mc->max_write < mtd->writebufsize + mtd->oobsize ||
c1a3aa10457c3848 Richard Weinberger 2020-11-27   889  	    mc->max_read < mtd->writebufsize + mtd->oobsize)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   890  		goto free_name;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   891  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  @892  	mc->creator = task_tgid_vnr(current);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   893  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   894  	kfree(mia->info);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   895  	kfree(mia);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   896  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   897  	INIT_WORK(&init_ctx->mtd_init_work, muse_init_mtd_work);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   898  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   899  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27   900  	 * MTD can access the device while probing it.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   901  	 * e.g. scanning for bad blocks or custom partition parsers.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   902  	 * So we need to do the final step in a different process
c1a3aa10457c3848 Richard Weinberger 2020-11-27   903  	 * context. Otherwise we will lockup here if the userspace
c1a3aa10457c3848 Richard Weinberger 2020-11-27   904  	 * side of this MUSE MTD is single threaded.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   905  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27   906  	schedule_work(&init_ctx->mtd_init_work);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   907  	return;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   908  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   909  free_name:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   910  	kfree(mtd->name);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   911  free_ctx:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   912  	kfree(init_ctx);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   913  abort:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   914  	kfree(mia->info);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   915  	kfree(mia);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   916  	fuse_conn_abort(mc->fc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   917  }
c1a3aa10457c3848 Richard Weinberger 2020-11-27   918  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   919  static int muse_send_init(struct muse_conn *mc)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   920  {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   921  	struct muse_init_args *mia;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   922  	struct fuse_args *args;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   923  	int ret = -ENOMEM;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   924  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   925  	mia = kzalloc(sizeof(*mia), GFP_KERNEL);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   926  	if (!mia)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   927  		goto err;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   928  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   929  	mia->info = kzalloc(MUSE_INIT_INFO_MAX, GFP_KERNEL);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   930  	if (!mia->info)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   931  		goto err_mia;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   932  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   933  	args = &mia->args;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   934  	mia->mc = mc;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   935  	mia->in.fuse_major = FUSE_KERNEL_VERSION;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   936  	mia->in.fuse_minor = FUSE_KERNEL_MINOR_VERSION;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   937  	args->opcode = MUSE_INIT;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   938  	args->in_numargs = 1;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   939  	args->in_args[0].size = sizeof(mia->in);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   940  	args->in_args[0].value = &mia->in;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   941  	args->out_numargs = 2;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   942  	args->out_args[0].size = sizeof(mia->out);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   943  	args->out_args[0].value = &mia->out;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   944  	args->out_args[1].size = MUSE_INIT_INFO_MAX;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   945  	args->out_args[1].value = mia->info;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   946  	args->out_argvar = true;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   947  	args->end = muse_process_init_reply;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   948  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   949  	ret = fuse_conn_send_bg(mc->fc, args, GFP_KERNEL);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   950  	if (ret)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   951  		goto err_info;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   952  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   953  	return 0;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   954  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   955  err_info:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   956  	kfree(mia->info);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   957  err_mia:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   958  	kfree(mia);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   959  err:
c1a3aa10457c3848 Richard Weinberger 2020-11-27   960  	return ret;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   961  }
c1a3aa10457c3848 Richard Weinberger 2020-11-27   962  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   963  static int muse_ctrl_open(struct inode *inode, struct file *file)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   964  {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   965  	struct muse_conn *mc;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   966  	struct fuse_dev *fud;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   967  	int ret;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   968  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   969  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27   970  	 * Paranoia check.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   971  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27  @972  	if (!capable(CAP_SYS_ADMIN))
c1a3aa10457c3848 Richard Weinberger 2020-11-27   973  		return -EPERM;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   974  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   975  	mc = kzalloc(sizeof(*mc), GFP_KERNEL);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   976  	if (!mc)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   977  		return -ENOMEM;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   978  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   979  	mutex_init(&mc->ref_mutex);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   980  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   981  	mc->fc = fuse_conn_new_dev(&init_user_ns, muse_conn_release, mc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   982  	if (!mc->fc) {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   983  		kfree(mc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   984  		return -ENOMEM;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   985  	}
c1a3aa10457c3848 Richard Weinberger 2020-11-27   986  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   987  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27   988  	 * From now on mc is freed via muse_conn_release() as soon the last
c1a3aa10457c3848 Richard Weinberger 2020-11-27   989  	 * reference on the connection is gone.
c1a3aa10457c3848 Richard Weinberger 2020-11-27   990  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27   991  	fud = fuse_conn_install_dev(mc->fc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   992  	if (!fud) {
c1a3aa10457c3848 Richard Weinberger 2020-11-27   993  		ret = -ENOMEM;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   994  		goto err_conn;
c1a3aa10457c3848 Richard Weinberger 2020-11-27   995  	}
c1a3aa10457c3848 Richard Weinberger 2020-11-27   996  
c1a3aa10457c3848 Richard Weinberger 2020-11-27   997  	ret = muse_send_init(mc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27   998  	if (ret)
c1a3aa10457c3848 Richard Weinberger 2020-11-27   999  		goto err_dev;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1000  
c1a3aa10457c3848 Richard Weinberger 2020-11-27 @1001  	file->private_data = fud;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1002  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1003  	return 0;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1004  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1005  err_dev:
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1006  	fuse_dev_put(fud);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1007  err_conn:
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1008  	fuse_conn_put(mc->fc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1009  	return ret;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1010  }
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1011  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1012  static int muse_ctrl_release(struct inode *inode, struct file *file)
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1013  {
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1014  	struct muse_conn *mc = fuse_conn_priv(fuse_conn_from_file(file));
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1015  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1016  	mutex_lock(&mc->ref_mutex);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1017  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1018  	 * Make sure that nobody can gain a new reference on our MTD.
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1019  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1020  	mc->want_exit = true;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1021  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1022  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1023  	 * If the MTD has no users, remove it right now, keep it otherwise
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1024  	 * until the last user is gone. During this phase all operations will
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1025  	 * fail with -ENOTCONN.
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1026  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1027  	if (mc->mtd_users == 0)
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1028  		muse_remove_mtd_async(mc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1029  	else
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1030  		fuse_conn_put(mc->fc);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1031  	mutex_unlock(&mc->ref_mutex);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1032  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1033  	return fuse_dev_release(inode, file);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1034  }
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1035  
c1a3aa10457c3848 Richard Weinberger 2020-11-27 @1036  static struct file_operations muse_ctrl_fops;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1037  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1038  static struct miscdevice muse_ctrl_dev = {
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1039  	.minor = MISC_DYNAMIC_MINOR,
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1040  	.name  = "muse",
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1041  	.fops = &muse_ctrl_fops,
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1042  };
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1043  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1044  static int __init muse_init(void)
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1045  {
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1046  	/*
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1047  	 * Inherit from fuse_dev_operations and override open() plus release().
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1048  	 */
c1a3aa10457c3848 Richard Weinberger 2020-11-27 @1049  	muse_ctrl_fops = fuse_dev_operations;
c1a3aa10457c3848 Richard Weinberger 2020-11-27 @1050  	muse_ctrl_fops.owner = THIS_MODULE;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1051  	muse_ctrl_fops.open = muse_ctrl_open;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1052  	muse_ctrl_fops.release = muse_ctrl_release;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1053  	/* Like CUSE, MUSE is not prepared for FUSE_DEV_IOC_CLONE */
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1054  	muse_ctrl_fops.unlocked_ioctl = NULL;
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1055  
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1056  	return misc_register(&muse_ctrl_dev);
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1057  }
c1a3aa10457c3848 Richard Weinberger 2020-11-27  1058  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
