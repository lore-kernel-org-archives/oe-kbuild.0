Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929625;
	b=AgW7rg5egI64LrVZ42l4JZE9gbung/F6QD8HBJZWEP8UnhmTfFUoXH3b3RoSmLYQ/trC
	 g33rZl+FVABMz9e4pWn69x2VFQkQHWDtZBsDKrj91s3sULH1OeSo8y8fp2JymOoq4VZ1h
	 B67Vdgwodv6QS23xX+Aru2QRZZtnhDg7cdT7HoD2vVVgUm93rjrXw7P/056AytBJO0Sxe
	 zEDFl8PL1iIQxpCktYOGp88zD8FIjjocR/OzVQMlJnkamxgmJzc0/khjTjz6rqwksJAje
	 lF7kj1a0bLG++I6NysOTYlf8ubzO3Pd+GoCDPQf7gZzIsaGWD6GGEeWk6M1gFoXCxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929625;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YFuyFLwJ8mbf/QNwgJtLb74wcMbVA+E00i12+DQ+Fsg=;
	b=gwyb+FtrRfBCgfQGyGBRuRhFe3QYRozH45ng2Z/vwGrgF3oEWUTzfafljyM5PiIccswZ
	 rpvULySNZ4/fTbgz2HrX+CewxfSi0Zi0JuMrJR/s7CyF8NN4BIvUkbo+A4BzlR51LwGYb
	 F/+d3QoDEfCjU7S+KCIGEh9G8bJE/fnt2qEHQIfaRtMfJkO87NZTm+WwaaKmChST4wAMb
	 SveP9l2TpV5pFZPlzuucqaHx41WqQJXXt2H4xzzmMT6PXGMV1GwWXT4XVtTjTHDVbGq12
	 N8CJduokSPeyDpdPiSEFpFc+IvoVq5RWHnq/7Q0jNhYAGoPHkG29bO1G9GBmOHCzl1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts1VQ03m;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B16E606A334
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 08:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B16E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts1VQ03m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797929626; x=1829465626;
  h=date:from:to:cc:subject:message-id;
  bh=YFuyFLwJ8mbf/QNwgJtLb74wcMbVA+E00i12+DQ+Fsg=;
  b=Ts1VQ03my7Ur17GqPhKzsg4JFDfeJPTDdj+g/bpjLEHvRDGkP8wRpCc6
   xnJKOJYR3NJHRL7TVGGHXWEMOn2hs+CLrMwLmxDBNatXL4PWGNiabBvTV
   wHYVttwMyKeyJrYpsS7KRJCfyfNJJV8Cx+dfWGbRpxBLJVpdHNbzvNIR3
   +qQqhH4wI9dBYO2nm0yEULTaLjPitpIVhQ1vR68e75QMdIPxZ4bTE+6Ad
   2YT60dJRuM1du1MD5HNWOTGVbkKNUcBAW6VBdxlT+rtA3XTp1bgT377K5
   5msVc6jwLRya4HiWiPeO1Q2vTq9U6wwBY/TWxYR4Gn7w33DDP8y7S/iFQ
   g==;
X-CSE-ConnectionGUID: M5uoJDN6REapUspDKXQL2g==
X-CSE-MsgGUID: cWjX4zFHTXWGaQ89fASdfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6992833"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6992833"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:53:45 -0800
X-CSE-ConnectionGUID: QFriqKBVQYSJHKb+6VzVgw==
X-CSE-MsgGUID: AgpfCjVPSeic2D/UinLqkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18881180"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 22 Dec 2026 00:53:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvcr-000000000jj-1sbU;
	Tue, 22 Dec 2026 08:53:41 +0000
Date: Tue, 22 Dec 2026 09:52:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android13-5.15 9/9]
 drivers/media/dvb-frontends/dib8000.c:288:84: warning: left shift of negative
 value
Message-ID: <20261222094345.pZ8uTLYI-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   a46dd4fc014978d9b0555bef8f82137db21bf1e0
commit: dc88d019ea6936e6219d23f9d839ca4267510257 [9/9] Kbuild: move to -std=gnu11
:::::: branch date: 14 hours ago
:::::: commit date: 4 weeks ago
config: arm-randconfig-r2105-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222094345.pZ8uTLYI-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222094345.pZ8uTLYI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222094345.pZ8uTLYI-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/dvb-frontends/dib8000.c:288:84: warning: left shift of negative value [-Wshift-negative-value]
     (832 << 5) | 0x10, (912 << 5) | 0x05, (900 << 5) | 0x12, (832 << 5) | 0x10, (-931 << 5) | 0x0f, (912 << 5) | 0x04, (807 << 5) | 0x11,
                                                                                       ^~
   drivers/media/dvb-frontends/dib8000.c:289:9: warning: left shift of negative value [-Wshift-negative-value]
      (-931 << 5) | 0x0f
            ^~
   drivers/media/dvb-frontends/dib8000.c:298:84: warning: left shift of negative value [-Wshift-negative-value]
     (699 << 5) | 0x14, (607 << 5) | 0x04, (944 << 5) | 0x13, (699 << 5) | 0x14, (-720 << 5) | 0x0d, (640 << 5) | 0x03, (866 << 5) | 0x12,
                                                                                       ^~
   drivers/media/dvb-frontends/dib8000.c:299:9: warning: left shift of negative value [-Wshift-negative-value]
      (-720 << 5) | 0x0d
            ^~
   drivers/media/dvb-frontends/dib8000.c:303:84: warning: left shift of negative value [-Wshift-negative-value]
     (664 << 5) | 0x0c, (925 << 5) | 0x03, (937 << 5) | 0x10, (664 << 5) | 0x0c, (-610 << 5) | 0x0a, (697 << 5) | 0x01, (836 << 5) | 0x0e,
                                                                                       ^~
   drivers/media/dvb-frontends/dib8000.c:304:9: warning: left shift of negative value [-Wshift-negative-value]
      (-610 << 5) | 0x0a
            ^~
   drivers/media/dvb-frontends/dib8000.c:308:8: warning: left shift of negative value [-Wshift-negative-value]
     (-955 << 5) | 0x0e, (687 << 5) | 0x04, (818 << 5) | 0x10, (-955 << 5) | 0x0e, (-922 << 5) | 0x0d, (750 << 5) | 0x03, (665 << 5) | 0x0f,
           ^~
   drivers/media/dvb-frontends/dib8000.c:308:66: warning: left shift of negative value [-Wshift-negative-value]
     (-955 << 5) | 0x0e, (687 << 5) | 0x04, (818 << 5) | 0x10, (-955 << 5) | 0x0e, (-922 << 5) | 0x0d, (750 << 5) | 0x03, (665 << 5) | 0x0f,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:308:86: warning: left shift of negative value [-Wshift-negative-value]
     (-955 << 5) | 0x0e, (687 << 5) | 0x04, (818 << 5) | 0x10, (-955 << 5) | 0x0e, (-922 << 5) | 0x0d, (750 << 5) | 0x03, (665 << 5) | 0x0f,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:309:9: warning: left shift of negative value [-Wshift-negative-value]
      (-922 << 5) | 0x0d
            ^~
   drivers/media/dvb-frontends/dib8000.c:313:84: warning: left shift of negative value [-Wshift-negative-value]
     (638 << 5) | 0x0d, (683 << 5) | 0x02, (638 << 5) | 0x0d, (638 << 5) | 0x0d, (-655 << 5) | 0x0a, (517 << 5) | 0x00, (698 << 5) | 0x0d,
                                                                                       ^~
   drivers/media/dvb-frontends/dib8000.c:314:9: warning: left shift of negative value [-Wshift-negative-value]
      (-655 << 5) | 0x0a
            ^~
   drivers/media/dvb-frontends/dib8000.c:318:8: warning: left shift of negative value [-Wshift-negative-value]
     (-707 << 5) | 0x14, (910 << 5) | 0x06, (889 << 5) | 0x16, (-707 << 5) | 0x14, (-958 << 5) | 0x13, (993 << 5) | 0x05, (523 << 5) | 0x14,
           ^~
   drivers/media/dvb-frontends/dib8000.c:318:66: warning: left shift of negative value [-Wshift-negative-value]
     (-707 << 5) | 0x14, (910 << 5) | 0x06, (889 << 5) | 0x16, (-707 << 5) | 0x14, (-958 << 5) | 0x13, (993 << 5) | 0x05, (523 << 5) | 0x14,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:318:86: warning: left shift of negative value [-Wshift-negative-value]
     (-707 << 5) | 0x14, (910 << 5) | 0x06, (889 << 5) | 0x16, (-707 << 5) | 0x14, (-958 << 5) | 0x13, (993 << 5) | 0x05, (523 << 5) | 0x14,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:319:9: warning: left shift of negative value [-Wshift-negative-value]
      (-958 << 5) | 0x13
            ^~
   drivers/media/dvb-frontends/dib8000.c:323:8: warning: left shift of negative value [-Wshift-negative-value]
     (-723 << 5) | 0x13, (910 << 5) | 0x05, (777 << 5) | 0x14, (-723 << 5) | 0x13, (-568 << 5) | 0x0f, (547 << 5) | 0x03, (696 << 5) | 0x12,
           ^~
   drivers/media/dvb-frontends/dib8000.c:323:66: warning: left shift of negative value [-Wshift-negative-value]
     (-723 << 5) | 0x13, (910 << 5) | 0x05, (777 << 5) | 0x14, (-723 << 5) | 0x13, (-568 << 5) | 0x0f, (547 << 5) | 0x03, (696 << 5) | 0x12,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:323:86: warning: left shift of negative value [-Wshift-negative-value]
     (-723 << 5) | 0x13, (910 << 5) | 0x05, (777 << 5) | 0x14, (-723 << 5) | 0x13, (-568 << 5) | 0x0f, (547 << 5) | 0x03, (696 << 5) | 0x12,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:324:9: warning: left shift of negative value [-Wshift-negative-value]
      (-568 << 5) | 0x0f
            ^~
   drivers/media/dvb-frontends/dib8000.c:328:8: warning: left shift of negative value [-Wshift-negative-value]
     (-940 << 5) | 0x15, (607 << 5) | 0x05, (915 << 5) | 0x16, (-940 << 5) | 0x15, (-848 << 5) | 0x13, (683 << 5) | 0x04, (543 << 5) | 0x14,
           ^~
   drivers/media/dvb-frontends/dib8000.c:328:66: warning: left shift of negative value [-Wshift-negative-value]
     (-940 << 5) | 0x15, (607 << 5) | 0x05, (915 << 5) | 0x16, (-940 << 5) | 0x15, (-848 << 5) | 0x13, (683 << 5) | 0x04, (543 << 5) | 0x14,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:328:86: warning: left shift of negative value [-Wshift-negative-value]
     (-940 << 5) | 0x15, (607 << 5) | 0x05, (915 << 5) | 0x16, (-940 << 5) | 0x15, (-848 << 5) | 0x13, (683 << 5) | 0x04, (543 << 5) | 0x14,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:329:9: warning: left shift of negative value [-Wshift-negative-value]
      (-848 << 5) | 0x13
            ^~
   drivers/media/dvb-frontends/dib8000.c:333:84: warning: left shift of negative value [-Wshift-negative-value]
     (612 << 5) | 0x12, (910 << 5) | 0x04, (864 << 5) | 0x14, (612 << 5) | 0x12, (-869 << 5) | 0x13, (683 << 5) | 0x02, (869 << 5) | 0x12,
                                                                                       ^~
   drivers/media/dvb-frontends/dib8000.c:334:9: warning: left shift of negative value [-Wshift-negative-value]
      (-869 << 5) | 0x13
            ^~
   drivers/media/dvb-frontends/dib8000.c:338:8: warning: left shift of negative value [-Wshift-negative-value]
     (-835 << 5) | 0x12, (684 << 5) | 0x05, (735 << 5) | 0x14, (-835 << 5) | 0x12, (-598 << 5) | 0x10, (781 << 5) | 0x04, (739 << 5) | 0x13,
           ^~
   drivers/media/dvb-frontends/dib8000.c:338:66: warning: left shift of negative value [-Wshift-negative-value]
     (-835 << 5) | 0x12, (684 << 5) | 0x05, (735 << 5) | 0x14, (-835 << 5) | 0x12, (-598 << 5) | 0x10, (781 << 5) | 0x04, (739 << 5) | 0x13,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:338:86: warning: left shift of negative value [-Wshift-negative-value]
     (-835 << 5) | 0x12, (684 << 5) | 0x05, (735 << 5) | 0x14, (-835 << 5) | 0x12, (-598 << 5) | 0x10, (781 << 5) | 0x04, (739 << 5) | 0x13,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:339:9: warning: left shift of negative value [-Wshift-negative-value]
      (-598 << 5) | 0x10
            ^~
   drivers/media/dvb-frontends/dib8000.c:353:8: warning: left shift of negative value [-Wshift-negative-value]
     (-924 << 5) | 0x17, (910 << 5) | 0x06, (774 << 5) | 0x17, (-924 << 5) | 0x17, (-877 << 5) | 0x15, (565 << 5) | 0x04, (553 << 5) | 0x15,
           ^~
   drivers/media/dvb-frontends/dib8000.c:353:66: warning: left shift of negative value [-Wshift-negative-value]
     (-924 << 5) | 0x17, (910 << 5) | 0x06, (774 << 5) | 0x17, (-924 << 5) | 0x17, (-877 << 5) | 0x15, (565 << 5) | 0x04, (553 << 5) | 0x15,
                                                                     ^~
   drivers/media/dvb-frontends/dib8000.c:353:86: warning: left shift of negative value [-Wshift-negative-value]
     (-924 << 5) | 0x17, (910 << 5) | 0x06, (774 << 5) | 0x17, (-924 << 5) | 0x17, (-877 << 5) | 0x15, (565 << 5) | 0x04, (553 << 5) | 0x15,
                                                                                         ^~
   drivers/media/dvb-frontends/dib8000.c:354:9: warning: left shift of negative value [-Wshift-negative-value]
      (-877 << 5) | 0x15
--
   drivers/tty/serial/8250/8250_core.c: In function 'serial8250_request_rsa_resource':
>> drivers/tty/serial/8250/8250_core.c:351:38: warning: left shift of negative value [-Wshift-negative-value]
     unsigned long start = UART_RSA_BASE << up->port.regshift;
                                         ^~
   drivers/tty/serial/8250/8250_core.c: In function 'serial8250_release_rsa_resource':
   drivers/tty/serial/8250/8250_core.c:372:39: warning: left shift of negative value [-Wshift-negative-value]
     unsigned long offset = UART_RSA_BASE << up->port.regshift;
                                          ^~


vim +288 drivers/media/dvb-frontends/dib8000.c

77e2c0f5d471e2 drivers/media/dvb/frontends/dib8000.c Patrick Boettcher 2009-08-17  286  
4c70e074f8c496 drivers/media/dvb/frontends/dib8000.c Olivier Grenie    2011-01-03  287  static const s16 coeff_2k_sb_3seg_0dqpsk_1dqpsk[8] = {
77e2c0f5d471e2 drivers/media/dvb/frontends/dib8000.c Patrick Boettcher 2009-08-17 @288  	(832 << 5) | 0x10, (912 << 5) | 0x05, (900 << 5) | 0x12, (832 << 5) | 0x10, (-931 << 5) | 0x0f, (912 << 5) | 0x04, (807 << 5) | 0x11,
77e2c0f5d471e2 drivers/media/dvb/frontends/dib8000.c Patrick Boettcher 2009-08-17  289  		(-931 << 5) | 0x0f
77e2c0f5d471e2 drivers/media/dvb/frontends/dib8000.c Patrick Boettcher 2009-08-17  290  };
77e2c0f5d471e2 drivers/media/dvb/frontends/dib8000.c Patrick Boettcher 2009-08-17  291  

:::::: The code at line 288 was first introduced by commit
:::::: 77e2c0f5d471e2b14140f0695a1b6a718f318dd7 V4L/DVB (12900): DiB8000: added support for DiBcom ISDB-T/ISDB-Tsb demodulator DiB8000

:::::: TO: Patrick Boettcher <pboettcher@dibcom.fr>
:::::: CC: Mauro Carvalho Chehab <mchehab@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
