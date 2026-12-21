Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895018;
	b=Vr9IEjV13CJyUxEZ9CrdVNQqUynG/i2TjjAb7gRPVGArHnZ0XEDGY5S1aGfRuVCQLdEZ
	 6qvISWHewRXVRa8SZWNCy5A14QHX9oul/x3Z3GyzyOoJ6GPyKV/e2w3sUe1hZ5an3Jqv8
	 4RuBGo41N7LBUFLxKaeww50vWJyapyKJ7ceZHE1hLKKi8G4hc6lDm1xH8ypZjOjSYXEg0
	 DLtd2vGqquiR5hOtQrAAXIt55ItUJL1tW53kGDyGiC3SsDFpyuqTQ59djN9ByIWvSCFhr
	 cZMqnT1iR2hLRGBPIaq/3/Hij6dOGj34tUPsgSwgj6pqJ7ZF5D5GV8dsRP1jrUEF7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ep3kHxLJKZK04uZrY3hPWx3mfN7wehQGWV9ulF6HyRw=;
	b=MjYiTQfGBGU3RfVr9TQahMaG6KSXJmfXFnixRFWBQMhxPf8i9/mn/xIJxrHgTzXLwwHE
	 XYH1kdkEbdZveIKvaUqyvazo0GEg4N4eMMftAOD4UlYh5mSVAuO10jOVM37J449L9JwVK
	 IzMqQ7nAomufbOZ8R+ktU0YTl5SeyWc1MRxfpzF51s51sOXxp6yLNLErWyspjtpOw2Xgd
	 K4WHKFmJAyFz6WmamL0rz5fD7f4awKXujTL2XBtglFVcGec+3Eraw8dcnVNwDStBUgRbI
	 IBQu+ZO63CTB+qvE6ylSi5dlHsVFftQJx3bx+TsLvtF3PXKlBI0tC7Px7RWyHU56Kxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuHQneGL;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FC5606A334
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FC5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuHQneGL
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so137365a12.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895017; x=1798499817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ep3kHxLJKZK04uZrY3hPWx3mfN7wehQGWV9ulF6HyRw=;
        b=ZuHQneGLjanEA57Hfb8CYrWO3ePzYCz5dN18lB+ESf1MiaJDyPen+51EDF1O9Fg9IM
         ELfoC8qb5XhpGQMdJPtz9ICFdv3P/IzujT/Xw3JeGkZ6Mo+Q0oORDrTBO7Vb9eL1D6/k
         H2HEb7An58gRwuKJyUXpj3hFKLWlKZ3fhPXRgetvv94kbvMXYaO2IoZfqq+QSdNrU1ua
         +aBfB6j7sjqcN3CS0UkJSC0gXcXKznI5Ye0gft9r7b3LY9KBHHDRn/ojJuqcmaYMEBsj
         8bbGtkDYoqmxHNlT0ynfz56V5Rc6jxMIc9SD/AkdErNwZpl5nBy5TSZIdR0OXdGZlbOh
         4SHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895017; x=1798499817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ep3kHxLJKZK04uZrY3hPWx3mfN7wehQGWV9ulF6HyRw=;
        b=EmfH+FtN64pJrcfSNrb0Aza/u1aBoxXSa470e/x15czYPlueFVVYp0nqmHHxbjc2xg
         D0Ha4hlxRKAC91Mps6/nueiMnAfBTzPTB1NkGFSiaDh69TRIG4DbuJx5irhpRnHSQHZn
         9yanD5/Pd+UJJINEUwx+hmoMbXwZfXnMbs5T7Da/zTC+LFT30cOj2bNByJPxehlxwmZV
         AT0tK5xZPNlPhO1lgdg94DfEizG8+nJAkTP0ZoR6EBVkaEL1EG8McSSoyTNFxjtYgvKe
         3dNOcYT/3E0tIoG5Ue83U0E9xZ3UKsqKzSNHvHPkz3RjeMnSDi+mKWLOOEGFotCQm+gV
         3knw==
X-Gm-Message-State: AB4q+uGAxU9GNVlp56kko10s/b2GvzrFjk8xCd+THVPwkv6cOVv/BxVf
	NsuYcknW2bHs740dRpIs9dM27j1OnRcMWzEmoHDMLhRqWIgzj7VbLmAi1+xl02px
X-Gm-Gg: AZFdTZdakJfrRcl2HIxBrcKOMutwY63gte2pt09P3iyMvwVFVWPrIuZmqLDMvPPYKra
	hI2+HldfoCnztsHroLYPdl7ovKTzAvxqdKVn+Vw92J3WmXNhtr+T369+YLaZwMvCgbeBWlnhWGH
	B6kad6g9RoiGf5IKsDu24MYeOjWPXD569QJ50OqsBn06WJFhHctfbPy+43B74LdVdsSiWCGgarr
	qn44W2T77uFILy2cLmVhtaTn8nGDmnZy5y2RITC6cy0Vvliki7Y2sdSnHZURbf8/Vfx7H8/zNyY
	ccn0mwFQojrwsTYDUqQiQfVBMabUw+iPu0HRHAtJUUzAJGHrYh98XvsNW5uPnjtj91tSlzF0HL9
	EhrqdU+mHqH7UxrPTe9J6czt7CHMwajReZ+RrLshUeZWYXcJzuNi8dC05WqhheBBUkIdmBGrjFQ
	UaJEC4o5EsWeZLWtWZ2mo9G8jXUDweJVkJq5X1W9RaISNhegfSv6LN3zenGoYKdATSmyDTEbIqL
	SvAK4eZfS2gP7Iae8l2ue9HcmOnDw8zEmHqoU8iu0Ss2AUVcriborx5wfmgeM4id9PtVC/HAGJL
	XsqLEy6AeoZpmEx1U3gYRdL/mnupj2ZJRzujLfTNkDlo8JY5SfX8MC3THlOfmST+B0JFB6Z6jvj
	gSSLyKXOtlu57CGLR/xlu9Guip/jbvC1AIkXlOLtXftsUbWC4S3/92LTF8g==
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr171722637.70.1797895017423;
        Mon, 21 Dec 2026 15:16:57 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:57 -0800 (PST)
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
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/6] bpf: Ranges from callbacks, ctx fields, rodata and the stack
Date: Mon, 21 Dec 2026 15:16:37 -0800
Message-ID: <20261221231643.4148390-1-priya13swarn@gmail.com>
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

The verifier gives an unknown value to five kinds of reads whose range it
can know from what it already tracks:

1. the index bpf_loop() passes to its callback: below nr_loops;
2. the key of an array map in a callback: below max_entries;
3. __sk_buff fields that bpf_convert_ctx_access() reads from narrower
   fields: pkt_type is at most 7, vlan_present 0 or 1, queue_mapping,
   protocol, vlan_proto, vlan_tci and tc_index at most U16_MAX;
4. a read-only map read at a variable offset that takes at most 256
   values: the range of the values at those offsets;
5. an 8-byte stack read at a variable offset where every offset is an
   8-byte spilled scalar: the union of those scalars.

Each gives safe C programs that are rejected today. We found them while
comparing C programs with the same programs written in a language whose
compiler inserts the bounds checks; small C programs for each are in the
commit logs, and patch 6 adds a selftest for each, with a near program
that must stay rejected.

Patches 1-5 do not depend on each other; patch 6 tests all five. Patch 4
changes the data of the far_rodata test in verifier_barrier.c: the read
there now gets the range of the table, which decides the compare whose
code the test looks for.

Testing, on bpf-next 6eb627effe3d, x86-64:

- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier: the
  same 7 groups fail with and without the series (verifier_ctx,
  default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi, private_stack,
  tailcall_jit, zext; bpf_testmod does not load on this machine); the six
  programs the new tests expect to load are rejected without the series,
  and all new tests pass with it.
- veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
  233,325 load before and after, none lost or gained. Total instructions
  +0.01% (188,037,329 -> 188,062,199), total states +0.002%. 30 programs
  verify more instructions and 78 fewer. The largest increase is in
  tracexec's execve programs (sys_execve_fentry, clang-20 cpu v3: 3,219
  -> 5,505 instructions, 717 -> 1,219 states): a bpf_loop() callback
  derives values from its index, and with a bounded index they take more
  trips to settle (patch 1).
- The range oracle of a syzkaller-based fuzzer (each register value seen
  in a test run is checked against the ranges in the verifier's log):
  50,000 generated programs, about 2.47 million values, no violation,
  with and without the series.
- Each patch builds on its own. Not run on big endian; patch 4 reads the
  map with bpf_map_direct_read(), in the CPU's byte order, as the read at
  a constant offset does.

Swarn Priya (6):
  bpf: Bound the index that bpf_loop() passes to its callback
  bpf: Bound the key of an array map read in a callback
  bpf: Give ranges to __sk_buff fields read from narrower fields
  bpf: Bound a read-only map read at a variable offset
  bpf: Give the union of spilled scalars to a stack read at a variable
    offset
  selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

 include/linux/bpf.h                           |   1 +
 kernel/bpf/verifier.c                         | 143 +++++++++++++++++-
 net/core/filter.c                             |  23 +++
 .../selftests/bpf/progs/verifier_barrier.c    |   6 +-
 .../selftests/bpf/progs/verifier_const.c      |  26 ++++
 .../bpf/progs/verifier_ctx_rewritten.c        |  35 +++++
 .../bpf/progs/verifier_iterating_callbacks.c  |  72 +++++++++
 .../selftests/bpf/progs/verifier_var_off.c    |  32 ++++
 8 files changed, 334 insertions(+), 4 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

