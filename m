Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678572;
	b=HDNqDlT01BiklMlnwR9KCozRGqGmGUpXBZVkFFNJ3xM4kOvTF4PEbkUSEaH1itd9vAp9
	 NDEapSu6OhrjjBKUE0QUcGyx611zdtXEVfyGQxyBlpDZZU/wdNraaEI13CuV/xGOAzQFP
	 5rwUhZDaM45HY29b6fbVDjis8WUvsxLnOme7Xu1TtAuOrU5wHgK/4e4akRjOMBII8Ux/x
	 SIAJaWJyQOrV88hIgbuVoI0DZF4gZ0PZHJmTA5h6000oYq6RQ39ipslJ9qrlMpvkVBLSd
	 xZGQGHIwoBk47A6sMLRhyjXkylZfKgFs5GNiPjb+MdfRmdQA6vVxh8AsyJm0PqDINAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
	b=OzhUDgQRPeYUxv2P3+t8+NvYfgUvK7waslGRKwe+mOqLWXhynujUWPHh94//krKDtT1D
	 WHZENRI+lzfntcAsigcKfRjZPk5qmiZjpzkTD8XxlUyKIiKQb7MpRxglyw5WYAbqOYdQx
	 5oNsan6mekLsZl1Ov+Elrckbe1FD2PlkJvYqq6UeNfccYn9Fc3aV0kfxPBeUlTnyWKQr9
	 m2+OvPTKllg/Cfqv0Ve7bAhA2aQlafXAyvIdTf6wA838oiq5Z3FBtahCQbO0z4AhSZDVD
	 qCcqywZ/TcQPdKddHqPq6F7nsssXDH54iMcFFjsv3ZXtRX0YsyvhGor0dlp5vZ5wEIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQ5qA8X5;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EC4606A31C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EC4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQ5qA8X5
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so650360a12.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678571; x=1797283371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
        b=YQ5qA8X520ArhcPK1vTppCfcobSzfz1WtHSp8AxqSG/wmJwCfs+7hgG9KBciPYMrLT
         /jf9JXwOCAztyyFvHVUDJK844e2w4uvLcw2fy9Os17ib6DZ5y5dsMnX1N/IwfcNMwbZ+
         RkGk0chCXZGItmk22ppp7Gkp7PHjQwfdGM19Ah3zJR0cxuZTbFNHto/UqcH03LH68Zn3
         0+Vrvc7G3RWUCS8TtjPPT+1yqGvrd7blnl0X5Cj0oGyr72qgwZKc8webY8uNpcHyHEyR
         2rtYVFG99mXS6nYxwNixEa1n1uYpQ55vzSm6U0cxiN7C3cyl3XmulaaA5+d6Wb+HTrAF
         YiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678571; x=1797283371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
        b=WdAbBf5F/XHifhvU7qgxme8rRrqiIvp6+Foidda7OnTR0WPqTzwpiUNJ3MUjvNUwQK
         hrEakANFj1Byc4oRj69ykDtan1hGSXwlCqMVTwRLugy8tQ8zsrqV3Napw1cZlHn0zd4c
         3qBhw8xWvzZJmfu/ZTI4sRhp/vlZ50tN3zngQELb5PfDkDUqxWZvl+dOPHL9Pj7aClvM
         WYqNWnmy6ZtHF1Tcn2kZtvYua9WN8zsT8kKpteAlCJdZw6pvUuE7KJhRp7rQWoNiIMiD
         GoxkxbrvcLcSJZcrLJ9XO4/aYrez5uECmy6FgWswa/7QA7lmO4vtwKDIwANoI3xdvcqb
         dZ4A==
X-Gm-Message-State: APuU4Z/+G24MzgZaZzXnSu0Z8UTvZJfel5OCRTvSqAnnAZ4zFBFXcrXD
	qUQxTzGU+afdk6U37yRY8TUQSp7L7tcGu13lVSRrWOofoatHa3TiaZugSlzcr0ao
X-Gm-Gg: AZFdTZcELhrinEYa/yfjHh/cfBAHoB9kOhvmpBMFU+aWh4EeSwyT1gvfUl1DJxX1pFS
	CNCyZhMK6GXYtxcpvBwDNdYxoSlWOgzXd+GcL+Chytbwyt6zIATU/6NHPHtot39P0y4UDP3Ov11
	PeqIBmUDvSRuvI+cb/JS/0SO3jac2mUKdAGld9k0fUUI5OT7n78vKx71pLhSgRusO6zAZMxENsx
	ZhjpRnDB0vKDiSD/3muW6v4PnRHB8m7VPbgp92LcA198iD8F/wfIeKFjFvz2BKLzAQz+AXZWU6G
	cx8Mrj4j9BhH+Hmf0KWlNzEbC+XxA60LJ0p+ag9hXMWRDfpoycuyk4FUtmY2XjTSoM+AVtzaSSY
	w/ixmOrp4PheI2nzoyiTW2sJhys4klxgZo5+JbZTGvgvnJ6kXuuwrQlHVLZdWlQx0PQBBskFHO4
	AUOqbBlsg+YQa+8Y++QEvNw0+LNU5qKOF8v6suFCHvURQjLEbYywWagGB8PqMgZlj6WoEIwI9L8
	h0GZ1UCbtHvHzAcsN3pyXRH1p/wLknfSIJZeXp2BmF5iywids16aagCk5KBaQZDsyN0pb3WmVgJ
	WpKAUzDaRP7EztWyU9qX5BgVMfpUTTCJ2RqFdFnrKhUwAMxRUilxOJTDNpzglTZC4Sav5E9jVsL
	BbWHcziX6YAfZsyrbyFgCX04JDswYtH5Zuyd7Ost1MgUdp1eAuy3NayVRykRitwY=
X-Received: by 2002:a05:6300:67c2:b0:400:476a:77f5 with SMTP id adf61e73a8af0-4155ef10b9amr12924873637.7.1796678571456;
        Mon, 07 Dec 2026 13:22:51 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:50 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half of a slot closer to FP
Date: Mon,  7 Dec 2026 13:22:23 -0800
Message-ID: <20261207212227.1207691-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The verifier tracks a spill only at the start of an 8-byte stack slot.
A 4-byte store into the other half, closer to FP, makes that half
STACK_MISC, so the stored value is unknown when it is loaded back.

Compilers put two 32-bit variables in one slot: clang and gcc do so at
-O0 for plain C locals, and at -O2 for volatile ones. We
found the case with programs generated by our own compiler. A minimal
socket filter, which uses the reloaded value as the bound of an index:

  r6 = 0
  *(u64 *)(r10 - 16) = r6
  *(u64 *)(r10 - 24) = r6
  *(u64 *)(r10 - 8) = r6
  call bpf_get_prandom_u32
  w1 = 3
  *(u32 *)(r10 - 4) = r1    ; accepted with r10 - 8 here
  w2 = *(u32 *)(r10 - 4)    ; and here
  w0 &= 255
  if w0 > w2 goto out
  r0 <<= 2
  r3 = r10
  r3 += -24
  r3 += r0
  r0 = *(u32 *)(r3 + 0)
out:
  r0 = 0
  exit

is rejected today (log of this program on bpf-next):

  invalid variable-offset read from stack R3 var_off=(0x0; 0xfffffffffffffffc) off=0 size=4

On little endian, the half of a slot closer to FP holds the high 32
bits of the slot:
- patch 1 gives a 4-byte fill of that half, from an 8-byte scalar
  spill, the high 32 bits of the spill;
- patch 2 makes a 4-byte scalar store into that half, when the other
  half holds the low 32 bits of a scalar spill, an 8-byte scalar spill
  of both halves;
- patch 3 keeps the high 32 bits of an 8-byte spill at a checkpoint
  where only that half is alive (today the spill becomes STACK_MISC);
- patch 4 adds tests.
Big endian is unchanged.

This is an RFC for two questions:

1. Is the verification cost acceptable? veristat over the selftests
   (8049 programs), without (A) and with (B) the series:

   File / program                      Insns A  Insns B  States A  States B
   bpf_qdisc_fq bpf_fq_enqueue             408      484       136       163
   bpf_qdisc_fq bpf_fq_init                167      243        47        74
   bpf_qdisc_fq bpf_fq_reset               297      553        98       195
   plain_c_bpf_qdisc_fq (same three as bpf_qdisc_fq)
   test_tcp_custom_syncookie             12913    21093      4671      8647
   profiler1 ..._sys_enter_kill           3628     3635       573       580
   profiler2 ..._sys_enter_kill            833      849       231       239
   verifier_trip_count
     clamp_nested_unrolled_loop_...         13       15         9        10
   for_each_hash_map_elem test_pkt_access  123      119        44        42
   xdp_lb_bench                           4276     4276       806       811
   mmap_inner_array add_to_list_...         33       33         9        10
   test_sockhash_kern bpf_prog2             35       35         8         9

   Four programs go from failure to success, all in the changed or new
   selftests: addr_offset_to_skb_data, imprecise_scalar_spill_half_dead,
   spill32_into_high_half and spill32_into_high_half_checkpoint. No
   other program changes its verdict, instruction or state count.

   The increases come from loops that store a 32-bit value into the
   half closer to FP. Without the series the slot is STACK_MISC at
   once; with it, the slot is a scalar that widening takes several
   iterations to make unknown. In bpf_fq_init, fp-16 is 1, then
   {1, 0x100000001}, then [1, 2^63-1], then unknown. In
   tcp_custom_syncookie, the store to r10 - 60 makes the loop at insn
   239 widen 48 times, against none without the series. Patch 3 adds
   no cost of its own: without it, the numbers above are the same.
   One way to reduce the cost would be to merge only when the slot is
   not written inside a loop, or to widen such a slot to STACK_MISC at
   once; we would like your view before trying.

2. Should the other half be tracked as well? A 4-byte store into the
   half farther from FP still keeps a 4-byte spill, and the half closer
   to FP is lost. Keeping both there would make the slot differ from
   the stored register, so its equation would have to be forgotten; an
   earlier version that did so made verifier_trip_count tests much
   slower to verify. Is an equation over the low 32 bits of a slot
   something you would want? Likewise, a store into the half closer to
   FP when the other half holds STACK_MISC could make a spill whose low
   32 bits are unknown; we left it out, as we have no program that
   needs it.

Testing, on x86_64 with the selftests config, the same build with and
without the series:
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  with the series, all pass except 7 groups (below). Without it, the
  same 7 groups fail, plus the 7 tests that need the series: the 3
  changed expectations and the 4 new tests that check the tracking.
- test_progs (all tests): no test fails with the series that passes
  without it. Without the series, livepatch_trampoline and
  stacktrace_build_id also failed once.
- veristat over 168 programs from our compiler: no verdict changes, 10
  instruction count changes, 9 of them downwards.
- Not run: big endian, where the series changes nothing; the changed
  expectations are selected by __BYTE_ORDER__.

The 7 verifier groups that fail on this machine (verifier_ctx,
default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi, private_stack,
tailcall_jit, zext) need bpf_testmod, which does not load here
(register_btf_kfunc_id_set returns -EINVAL with pahole v1.31). They
fail the same way without the series.

Swarn Priya (4):
  bpf: Fill the high half of an 8-byte scalar spill
  bpf: Track 4-byte spills into the half of a slot closer to FP
  bpf: Keep the high 32 bits of a spill whose other half is dead
  selftests/bpf: Test 4-byte spills into the half of a slot closer to FP

 include/linux/bpf_verifier.h                  |   1 +
 kernel/bpf/states.c                           |  17 +-
 kernel/bpf/verifier.c                         | 116 ++++++++
 .../selftests/bpf/progs/verifier_equations.c  |  14 +
 .../selftests/bpf/progs/verifier_spill_fill.c | 263 +++++++++++++++++-
 5 files changed, 402 insertions(+), 9 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.0

