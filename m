Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692785;
	b=zZelV1ZMMXv9GFIp7RDla3WlhgoOkakWeM6l+obDqocWqPFJsb4GsW8O6hn9Xcdp4yu0
	 ER5UQNFUjO4R5vhmt3GpYv1cBK7xeTzAfsNJw0EbNEYXCzl0E3Ul5anU62FlUXnU7ci7e
	 2MA6NuJWBZm9sr7slbytvInncyFSCLEBW/5FYwO+xXKVkQnyjCJ5ZlmJ1BKLor9szKyO1
	 QEd3qFlRZulxpfruZd3hlNI9uwegAGgUtSyBGcupaQeyY4pzRVOBcPFUqlbS5/GIgQnh0
	 kORn4vGORO+G1INKVrq83baS/dKVP8ortKPxfYhimngU2q0jwivkFCJWg9kMDaATjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
	b=sF3OsEKy7x0WM55ra2qVUgqH5GksvvgPyuqmy/BVUg2X2F+nM80dBibE0bxfrMskWaNL
	 srTPJpnOv6nxB3JB1UQyFA/zbb3O7Vu+dFv5gI7MukVlgfwwTEvwzo8Ro1A8o1MsFHJku
	 Vzuk8b2wrQ0jKQcjsJa0iedjsAwEPYEv4PXNK9ejTkiHSMJ0MRXD+6ABuVmGJnkinODIo
	 6PcNab/ytnTyGImM/Nz6Tw1eD9xa8OGOeSMNH165PVFVLc4gYJCcgzxo8EUaCdc+Z7KJT
	 SXZ1thrQAiJsujfpFBBimGhEd4RL/ggIzndekWc5l18ag/bxuEBLtS8XjI+uAY++hNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La0eV9Aj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FBE606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La0eV9Aj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so28551155e9.1
        for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 07:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692783; x=1798297583; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=La0eV9AjWL2wLOse6o2VL/JQBqZ3j9bCb3U+O2l008zevVurdAmmuyoVQcwq5L5gWZ
         EcbqIL2DvWkKaTm1Ri5xRWqmcJlBfmybuHWZ7S4Z6VFql/mROkUD1eCZ/57t87dWAcMN
         GDU2goaXop5JoeciVUWz94D6MmPAq4cub6JTqkAIol9wP+ih3AGwipKMqufieVEJAqAE
         C6F+g5Nm4rIGhxfwBqRV2upynAZEtpkxg9YtBPY6viNg2WAE2mE/Mg7qY/6gRH5Gfq+t
         KkiIR9YdNm8aqc0g74WgI7w+oYuB0ejUU1cl0CcmpWvcDvFjTnnAnurHj0U6CtSTeaaT
         zTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692783; x=1798297583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=HRody1rof1nDChKlwvb8W8JqL3phU+pETMvFwf42s97pMDOcasxbfmFp/W2/djp6/3
         I6+3NoK1A7tXZiIKrrTCHmCJphnzqecyHGXhXYk2cQ21duJwV9qnpOil9nw+Uwmg78z7
         YSEtlm+AgjD2taxL8jAYnG5NcDpOwJhqNN1fULhDzeK7sPRp7U9ZyZqq3jMUxYPC0Zsj
         rXHYujlCNf/YAC8fHG9SxzhzqyLkW9ddFekRxrr3Nw5CWxSFRWsQjGGOKsL9DwMjWjwq
         isTCSMBRDsTgPLqvP3vOy8Et1oH2ojlXJThsokctQuJSqikEzk5K+EgF4z0Kq5zpkK2Z
         4HTw==
X-Gm-Message-State: AB4q+uGEkdUM21WjVVi/7cZBqRJkVL0n5D2qlI+wpYa9KMU/w0CzFpav
	z4Z6FR/Y52eOkvRx+ZWZhADgmM5flwTaJpKRi/+6Q/NvKFJkz4SM1q1bBygBhprkwNVOXg==
X-Gm-Gg: AZFdTZdG2HL7pCOzhcI8afbbs4780cPUvucWzVBf/nctt/OXf98IfQhY/rxLvWZXZQz
	irFlWqt86GSp9uwZVazXNPw4p6YMUMT7AT3pAjZrLDe87Llfi4ueh++G+uE/QzmFbR/3VyZlH+7
	k7VB4OoWBUVQfAwH7bsi87eZljjQ3VK0bIwAqgQD15Bt7eIU1qgVNZExGJM9gACuknQZ76SafDG
	W/hEDOdRnjY2eWng5FYRUAXIGO8lIPyXEjmEf3YUrV8lCIWkTX6vUaQQeLdSXq9z4MN8hhulObo
	wyNXiLr510LHudevFRyC1Esadlpp//JdXUG9IqjB+ScKiY0YlmhIZ8bQdekxjY69vrJ7UeajTW5
	qyPR9P0jZ0sah/h0m7pcVPi7l+P7JaR5qxjZEdGQCC4w3xmDtsBA97oRE5Quy31kvC5V0D/DR/0
	+PRVJedcithZkvYUra2mEIWp+NHGvc2ejAVDj4kY0dbjv0sKElXEO2y0BpA9kmtfIqqjZ4mrP8E
	EHiUWCT4OXSOHAlXRsceb3ZUi8gk3Z51F2bvFP6m45mBuC4T4TrfM3wYKxtsHUAsKjabVTyKBgs
	IdM6+wygnc1Okj+3stuf9fppu/Rz9zAtXRgjC1v5BWLD+qP5SGpOG93AI9/7jXznrJfgyLitQ1q
	EhO2LF2Kiu07zWgTjFjY5P4UxXw8VyxO9wQ4sDX5vlA3sQq7/srxIUJDKqLOROBI/Sp0WUDshV3
	KCrHgpY4FtN+lFCQ==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr31623785e9.35.1797692783230;
        Sat, 19 Dec 2026 07:06:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm15047015e9.5.2026.12.19.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:06:22 -0800 (PST)
Date: Sat, 19 Dec 2026 18:06:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Weiming Shi <bestswngs@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219154204.BLuWZhdD-lkp@intel.com>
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
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>
Message-ID: <20261219150618.zZM3bNPJ6iow6_W_inXXz4DVuRWKqVDIY6Ehi_g7ADA@z>

Hi Weiming,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Weiming-Shi/ftrace-Finish-removing-subops-after-a-hash-update-failure/20261218-111905
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261218191904.1532531-2-bestswngs%40gmail.com
patch subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219154204.BLuWZhdD-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219154204.BLuWZhdD-lkp@intel.com/

smatch warnings:
kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)

vim +/fp +1031 kernel/trace/fprobe.c

cad9931f64dc7f Masami Hiramatsu          2022-03-15  1013  int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1014  {
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1015) 	struct fprobe_hlist *hlist_array;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1016) 	int ret, i;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1017  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1018) 	guard(mutex)(&fprobe_mutex);
944240317711bc Weiming Shi               2026-12-18  1019  
944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))

I don't think "fp" can be NULL.  Delete this check.

944240317711bc Weiming Shi               2026-12-18  1022  		fprobe_graph_wait_cleanup();
944240317711bc Weiming Shi               2026-12-18  1023  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1024) 	if (fprobe_registered(fp))
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1025) 		return -EEXIST;
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1026) 
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1027) 	ret = fprobe_init(fp, addrs, num);
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1028  	if (ret)
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1029  		return ret;
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1030  
2c67dc457bc673 Menglong Dong             2025-10-15 @1031  	if (fprobe_is_ftrace(fp))

If it is NULL, we're in trouble.

2c67dc457bc673 Menglong Dong             2025-10-15  1032  		ret = fprobe_ftrace_add_ips(addrs, num);
2c67dc457bc673 Menglong Dong             2025-10-15  1033  	else
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1034) 		ret = fprobe_graph_add_ips(addrs, num);
0de4c70d04a46a Menglong Dong             2025-09-25  1035  	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1036) 		fprobe_fail_cleanup(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1037) 		return ret;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1038) 	}
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1039  
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1040) 	hlist_array = fp->hlist_array;
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1041) 	ret = add_fprobe_hash(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1042) 	for (i = 0; i < hlist_array->size && !ret; i++)
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1043) 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1044) 
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1045) 	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1046) 		unregister_fprobe_nolock(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1047) 		/* In error case, wait for clean up safely. */
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1048) 		synchronize_rcu();
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1049) 	}
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1050) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1051  	return ret;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1052  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

