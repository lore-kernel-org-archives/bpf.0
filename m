Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904505;
	b=HrktoJE1yhqv4SD9DREvZSvkqtFDNpN8EXgYIGYbhwY5qV2vLD/VXnI0X0U9TjZ7qVKM
	 tQdojnDwIPDAWW35AW3lcB6i+jiux9gWntdy05VBqBofmEol+CnIQ13emPvKK7ZiV6I6t
	 FB/WUqO5zIqpfD5Y2XDXzatKvD1sHajLo8OdwuUS7d1m2DuzQ3VLzWAFmWjWkeLtUmU4M
	 cwFfgz4Zc+Hrtf/pC7Bfgc+IBj0DL66HNHPx8kAgxg21nwfTPvL02IL6G5EDW1sUe7zFn
	 oHkxl6e83vc77YN2cQAGjVUNF9ceqWbarYR7KU/unyXmw7Uge3eOtiK2oHZLtNmxMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
	b=OgqZsskbGt2d3WX59kpnadtWSwgCTEXJ3cpqZDVm4CdvE2YwhdqnWAPfJksV7wvSJjx+
	 XDDrMqJ7ve1NR8HNzhNefrEIdsQhLcpzq29dwuIWgH4KfajguBE2vEwYu1c68SZHlprUi
	 ZqDtskiOiezeeN2vcMAMcDj+SgcTSEBcHrafrJj6bXIX7hfNXEuLJdZb5gp7xl4CTrlbA
	 fR7R1BzjS7r35UbnlGfq++oKesVC2y7Vt2pPpn8MGPK9z7VuymevB2RYHcFCCCDFXbA7L
	 cvUVa4GTt7/HmILxgHYiJLqMy1fTSlWKPpKzgLwqARZ3Ebn1/a+mYcLu3NncGtXviaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxThgHES;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A40A606A339
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 01:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A40A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxThgHES
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2231365ad.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904504; x=1798509304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
        b=uxThgHESJ+JE6hURsW8z9qNkJGl9pPCz6Mj0NmccGtnmV90WYbdLzDoUNsQJsNqAbP
         SweIx5jdOtPMLUeLne/77hkMjXxdapcyGC4NGvViNcv67Mlw252O8vu2oGEUePPtKNnD
         WdtGITBOPfz0G1cj69wyMiRsfM3sxKG7E5ti2PXyuH4D2x+/z4wGKH6r9hMPsNmltEU2
         22Wcfc3atbuIdlF+KFBZnw/NenqscE5g27Cjg0HhIMKXOKpkis4ElozHrhQav/hJ2tM+
         Wr2fJpEeZry6azy80oY3wYabXeORiHX1sTZ33ftu72qdecr2qKaWZVO1CVf7b6ImRlvl
         xl1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904504; x=1798509304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
        b=M5uBE+M/bSCsIm9xtr3Z4szMFLYyBTvx6on42j08dQRLXO7rzp03iVEcxpC/rMw1nN
         joRYibTo0Zi2dxVCkqpz4Zb8zq976HoRaeOYeqGVpZaTLYEUt6b6UpjjLnMh+nkYtlNw
         F6tqLBWzwaicY6HFMcOGpj49DgVI38gWWx3DLKQmnKdYpoKArvSdrv1z0SRnUx7QEcOF
         ftXyJqxXm68aDFyhCThgEnleys4Zs1B47cGIe4/3z35ch0Wc6ul8P0FIvSUaboPWLOwW
         O3x2/+C3DTI+pw4baKvuaIzZSJbfrNJCoqrND8yFnt7OWZLvdW0EEZ9a25b8CTZk9BHG
         UzBQ==
X-Gm-Message-State: AB4q+uFcCff0ecoJVYS6edK23QsqYwIS5POPe5SqYtqAJxwWD/ZLKa66
	nOb5K9PtSLnXe8zNYQH6n7g/jDULUFizOoInMnULrrJLqJuVhBgeazzrCPCyzKm/
X-Gm-Gg: AZFdTZcZRr4zB5PNnagg6dU6VZwZL+pBPKZ9FA0vGgwqV/49oy7UTb/XPPJ5DwvYDkr
	3/4Qs1ApbJuKTEgWMiJaR9TjF9WI1qCa7bNOH68FR0EHcXcxzawpOvjeAiBkdbJIlKOv/iLbJEa
	td89eYyZwa/COhHZWj9jHt2/eT+cYNOCVMZqIrNfb/xeLd1tZpaSIz+6TPM+ecNc13y02FrnUGd
	Itu96d4v5vRTMKq7gL2Gjaxs9dWmpxYBfCFlcQNUPwarQ57XEv4D0unLd4qch7Xv64Qam1HhzTr
	+9yoEzE6IIWXNN/cGlnzgg97XPSR3NcpgQ6qsBH9aR8J5yUcGYoj3fVS2YII7qMIHDgS6m4tN6m
	iHqH7OCH1Q4Y+WB8tklZ34CvBqYidf2LSQfKRNn5CK3r3hGhsU3gdm6pxHY3Cas37n558MP1kZh
	KGqzbhHxgl0tajSK3RhQj05KVCDfbT7ql9sTSY/RPvtkb3aEhwQjAJhFSWZ/EQQGhvvKg6UOV0B
	4lVm7g8ZD6m02KWTYwNcKImn+uqoeL/RyFQ25qHRKWUMo5jpsjsaYTEjfA0COHZjZeZqmaqwIBm
	dWNnDvE/6kGBRml0zD9xBy4EFcLrqEFS8um6smK7QR5h1MavubrpvC2MwdUuK2UoWH6WMjB3TGy
	euSEvetOjd9d4HVadcOTjvVc3wT86UNsIvoLidgePGA7fbukEbDB5rspGtA==
X-Received: by 2002:a17:902:ef52:b0:2f7:7005:cfd9 with SMTP id d9443c01a7336-2f772128cabmr3906745ad.33.1797904504392;
        Mon, 21 Dec 2026 17:55:04 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:03 -0800 (PST)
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
Subject: [PATCH bpf-next v2 0/6] bpf: Ranges from callbacks, ctx fields, rodata and the stack
Date: Mon, 21 Dec 2026 17:54:11 -0800
Message-ID: <20261222015417.4167978-1-priya13swarn@gmail.com>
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
3. __sk_buff pkt_type and vlan_present, which bpf_convert_ctx_access()
   keeps at most 7 and 1;
4. a read-only map read at a variable offset whose range is less than 256
   bytes wide: the range of the values at those offsets;
5. an 8-byte stack read at a variable offset where every offset is an
   8-byte spilled scalar: the union of those scalars.

Each gives safe C programs that are rejected today. We found them while
comparing C programs with the same programs written in a language whose
compiler inserts the bounds checks; small C programs for each are in the
commit logs, and patch 6 adds a selftest for each, with a near program
that must stay rejected. Ranges 1-4 are given only with bypass_spec_v1;
5 needs it anyway for the variable offset.

Patches 1-5 do not depend on each other; patch 6 tests all five. Patch 4
changes the data of two far-pointer tests (far_rodata in
verifier_barrier.c, far_map_value.c), so that the read they check is
still not decided by the new range.

Changes in v2 (all from the review of v1, thanks to Sashiko and the BPF
CI reviewer):
- All: ranges only with bypass_spec_v1, since a mispredicted branch may
  give a value outside them (patches 1-4; 5 needs it already).
- Patch 2: skip maps with BPF_F_INNER_MAP, whose array at run time may
  have more entries; read the key pointer before the load overwrites its
  register; no range for a sign-extending load.
- Patch 3: only pkt_type and vlan_present (v1 also bounded five 16-bit
  fields, which selftests use as unknown numbers, and broke linked_list);
  pkt_type is 7 on big endian too (v1 failed on s390x).
- Patch 4: fall back to an unknown value when the map's values cannot be
  read (v1 rejected such reads, e.g. from a frozen array with more than
  one entry); charge the scan to the verifier's cost; a loop that cannot
  wrap; the limit is the width of the range, as now stated;
  far_map_value.c updated as well as far_rodata (skipped on -ENOMEM).
- Patch 5: the union is from_unproven if any slot is, and not grown;
  the scan is charged to the verifier's cost; the slots show in the log;
  the comment above check_stack_read_var_off() is updated.
- Patch 6: each table in its own .data.* map, so the rejected programs do
  not depend on variable order (and GCC); exact messages; the accepted
  programs also run with CAP_BPF only, where they must be rejected; new
  tests for the key loaded into its own pointer register, a per-CPU
  array, inner arrays with and without BPF_F_INNER_MAP.
- Comments in the multi-line style.
v1: https://lore.kernel.org/bpf/20261221231643.4148390-1-priya13swarn@gmail.com/

Testing, on bpf-next 6eb627effe3d, x86-64, with and without the series:

- test_progs, test_progs-no_alu32 and test_progs-cpuv4, whole suites
  with -j: no test fails with the series that does not also fail
  without it, apart from mmap and livepatch_trampoline, which fail on
  and off on both kernels in parallel runs and pass when rerun alone.
  The new tests pass, and the programs they expect to load are rejected
  without the series. linked_list, which failed in v1's CI, passes.
- Not run on v2 here: bpf_testmod does not load on this machine, so the
  test groups that need it (among them verifier_ctx and ldsx_insn) and
  test_verifier did not run. Big endian is not run here either; the
  s390x failure of v1 (pkt_type) is fixed in patch 3 but untested.
- veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
  233,325 load with and without the series, none lost or gained. Total
  instructions +0.013%, total states +0.002%; 30 programs verify more
  instructions and 81 fewer. The largest increase is in tracexec's
  execve programs (sys_execve_fentry, clang-20 cpu v3: 3,219 -> 5,505
  instructions, 717 -> 1,219 states): a bpf_loop() callback derives
  values from its index, and with a bounded index they take more trips
  to settle (patch 1).
- The range oracle of a syzkaller-based fuzzer, which checks each
  register value of a test run against the ranges in the verifier's
  log: 50,000 generated graphs (112,368 programs), about 2.47 million
  values, no violation with or without the series. Its coverage of the
  new code is not measured.
- Each patch builds on its own.

Swarn Priya (6):
  bpf: Bound the index that bpf_loop() passes to its callback
  bpf: Bound the key of an array map read in a callback
  bpf: Give ranges to __sk_buff pkt_type and vlan_present
  bpf: Bound a read-only map read at a variable offset
  bpf: Give the union of spilled scalars to a stack read at a variable
    offset
  selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

 include/linux/bpf.h                           |   1 +
 kernel/bpf/verifier.c                         | 188 +++++++++++++++++-
 net/core/filter.c                             |  23 +++
 .../selftests/bpf/prog_tests/far_map_value.c  |  25 +++
 .../selftests/bpf/progs/verifier_barrier.c    |   7 +-
 .../selftests/bpf/progs/verifier_const.c      |  28 +++
 .../bpf/progs/verifier_ctx_rewritten.c        |  37 ++++
 .../bpf/progs/verifier_iterating_callbacks.c  | 180 +++++++++++++++++
 .../selftests/bpf/progs/verifier_var_off.c    |  36 ++++
 9 files changed, 518 insertions(+), 7 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

