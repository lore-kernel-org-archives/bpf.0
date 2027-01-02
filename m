Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854915;
	b=451KMZ0Bw/Ieh5vPhkGrJkjEBn0dkMy9XZM6A7cpp5g0/HuWCA054esA+b3C2fH/SEiO
	 Fpxw0N6WwJftQqEhFxcRMZzO/gpuIEtcHDCts5tBBqjqHdfBmOpGGth/x8ziicEZFhmmR
	 n2LQ7KiP3szflXG/GME3Be9x8be7B0efLWWtutTg4i2sWaiRTYaYAfzCnKNZzOirARmV1
	 y6nZqK8UmzLvFhXzYDM1PoNb4ofgcMRfxpnMZp+lvIzgmApRVsLygSndD22NSk5MX0EQv
	 auDVyojUZmJovb7mDx7PRVxngjIMIikyCbQLlUIfZonJP10zLzyrpNcL8TrWC9NmXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
	b=n/sbN/GL+fToR4lRP6zWFvFtAV0Gq4ef8PYX9rZI9/N5BpLrAbPpBQJpxa+7cJU6BPIv
	 iegFJQLtD4CCTGyS8U+woNc9OlPDN4rXz1oTQ00sc0Q1w3oLX+jvhM5IgkdYt4m3dTEK/
	 LSApV2065t9M2INreBp+AXRqe2CTW7fpo6paBwWLUoCdDAqEZE+KpP5K+Ys+FxBxD+8o4
	 Uo9aVwlWBUwUvzkXfH6WuoUaoAGv6W/f+lllgYHLpsr5hm3gD73lwfkcK+82Tlb5CJPKK
	 NmIHXI1235IzeePeL+KGPEl0F1RItblK0Pq4tZme4ktYKIOQAxEZdRftoVie2S+84UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFKsy558;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D963606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 01:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D963606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFKsy558
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so38544885ad.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 17:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854914; x=1799459714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
        b=IFKsy55852wNeubvi/024LnXAz4icmWrNdOAAUxd2syQszZmNKDgk4P5DcBwOanbMJ
         yV79CUzTkLCuic1F11cpM4DKBi1X/E+oRryzxtHtd1QCgR7nYpSm+EuZ1yjYuXpmmzBJ
         d4cem4tnSlvCCh3g20udQoUpTZerUJfJx++WJCadu4yFX/AEKSLoIlY+WCfh7gSW3vAa
         L4w5zyCqfcANtPSNkXMWNfpxme1CAEyWKDpOLc0MLCJIgbVcduPh59E+t6bBrEdwUKk5
         jNWEiJxDreXxaCkEW2ZsdKngK7+4s05D/Vc4AeufbSLmKZdjgXr10xB6eYr3aHgmaS3/
         ykIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854914; x=1799459714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
        b=mPcsD3wpdCQNrut81T+RalbZzcaC0zSxq0CeAi+suz0wkCoYPyU7JbdLc9mE9uWrU1
         ewiQh2jLTFtFLwdi4D7jZgtcu5BuWH2/4FfgmVB0yVOS48HzjxgEF6yoHfIu5oZJZ8SB
         FtolkMgPuzT/QHcP7vrqKZPTTCZPchGNvcMGgRQFG2JxMn6DGb9/H3sZMks+vomrpjKo
         +CKvWfAcYs7D5xDDYSeZGpdDtknZMmpA2mfy7Z+afNTSkr7h2/SUZDlwdImboGd6rrAp
         cOhyBoXBvnUoEjt9exvVIxn2nJ8HDl0HIYSCkqFMUpmKXhK4zwkDiFEAXopNGUN1Figd
         TxOQ==
X-Gm-Message-State: AB4q+uHOefOD51+9NsI5a4CbupnzBgqqARGpH32ZwhpuXNdDwIcX3a01
	cDbw5X/lIJe8NX+SNravCIdNZpZ+o9FaxwsOnKCXIZh2CEUBtTgmKwulzUrEzNIThqYdrQ==
X-Gm-Gg: AZFdTZe7Cjn3attRatgeE88d8Xqyb6H7yUYdrSZmT/xK+ABqwEoTHqlaX7iWBmfUa6I
	I8xiSYD0gYVkm+vlZpghN+2BcvbCmf42L3B5tVyn133rcEuEJPx+XrSYYTyySzs0ZI1tvZA9MeJ
	nj13zIKG3YHKFDRHP8eUJ+GmmxmaGS7z2AjUmK0i5tmPxOt2ssRa+3nw/hhWH6IfcLfZFb73Kmp
	jO7cshX9HB52hzBIFb6cILPpP608rqC1KUrW3CgL5QRcW2twjNCv62gIdmplTKexknVqhnpd6xA
	i0qPnvHcUk8Jd2f0Ak2eJLRfciqFretYFUzxsLdkoskBK6RrjuQzqIpmhtIPVGHt7yZw+5F7vhF
	S5wP/oXyFZXrpwkO0NDqPntcD2bW+JWwtAyKOC8B3ScINF8bS3mUJmBbGawQWhvZY1/k7z2bNQ6
	OHps5p2s2Sdp10RRT2pH/2s32uHNGyWBNvwf2YSen88RigIYDD1nS1xQ/7g6K7d9ArK/GQ0h0rf
	u8LJZiMKXaP/7dIaTfROpCWIEdKz1islU6zi/mTHs8B3IHkjEWD2tiepzW6c+LLMh7OSVusSVfY
	sSQe0T+Gxevi1szkzgXWilUu8pqJ/GcdWNdAKOKxHAcvptFQmuo3BPc8CWRy6xbW/0CO2XgJ71q
	29I+s
X-Received: by 2002:a17:903:19e5:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f7722fcca4mr271965835ad.18.1798854914028;
        Fri, 01 Jan 2027 17:55:14 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:13 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 0/3] bpf: Keep what a pass without errors has proven
Date: Sat,  2 Jan 2027 09:54:58 +0800
Message-ID: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

From: JT Wang <skyman-wftw@hotmail.com>

A valid program that works on v7.4 still loads on bpf/master, but then
it can be cancelled in the middle of its work, or it fails with the
context size that it used before. The retry that lowers a raised bound
can lose the proof that a loop ends. This series keeps that proof.

1. What a user sees

A user loads a syscall program and runs it with BPF_PROG_TEST_RUN, as
on v7.4. The program has a short loop that passes ctx plus the sum of
two offsets to a helper, which writes one byte there. The offsets change
together, so the sum is never above 100 and 104 bytes of context are
enough. An outer loop over an iterator runs the short loop many times.
All loops end. On bpf/master one of two things happens:

- A small program is cancelled if it runs for longer than about 250 ms.
  It returns -ECANCELED and its work is not finished. On v7.4 it runs to
  its end, in about 1.2 s in this test.
- The same program with about 20000 more insns runs to its end, but it
  now requires 208 bytes of context. A caller that passes 104 bytes, as
  on v7.4, gets -EINVAL and the program doesn't run.

A plain load gives no sign of either.

2. What is known, and what is not covered

Both effects behind this are described in the tree:

- cd97aa1387d9 ("bpf: Do not let a join raise what a program requires")
  says that a join can raise a bound, and that the program loads and
  then cannot attach or run. So after a pass without errors the verifier
  partitions more, in a small budget.
- The comment of flow_prune_peeled() says that a state can be "pruned
  for the price of may_goto". If that causes an error, the next pass
  doesn't do it.

Neither text covers what happens when both meet:

- The retry of cd97aa1387d9 lowers the bound, but it prunes a peeled
  trip, and the loop gets may_goto. The pass before had a trip count for
  this loop. This is not an error, so nothing undoes it.
- In a large program the small budget is not enough for another pass, so
  the raised bound stays.

It starts with 09c84023b0b4 ("bpf: Verify in passes"). There the small
program stopped early and returned 0. Since ad3abfdd038d ("bpf: Let the
kernel cancel a frame that holds references") it is cancelled.

3. Why it is hard to fix in the retry

Three changes in the retry were tested. The sizes are the smallest that a
test run accepts, in steps of 8. The short loop has up to 63 or up to
255 trips:

                small, 63        small, 255       large, both
  v7.4          104, ends        104, ends        104, ends
  bpf/master    104, cancelled   104, cancelled   208, ends
  A             104, cancelled   104, cancelled   104, cancelled
  B             104, ends        208, ends        104, ends
  C             104, ends        104, cancelled   104, ends
  this series   104, ends        104, ends        104, ends

  A: a larger budget.
  B: A, and no pruning that costs a loop its trip count.
  C: B first, and if that fails, the retry of today.

None of them fixes all cases. C is the best, but the small program with
255 trips is still cancelled.

4. The idea of this series

Two requirements collide in the retry. It has to find a smaller bound,
and it has to show again that each loop ends. The partition that helps
with the first can lose the second.

But the second is already proven. verifier.rst says that a pass without
errors "is a complete proof of the program". Its precision is a guess.
This series draws the line there:

- That a loop ends is true for the program, and later passes keep it.
- The precision belongs to one pass, and the verifier can drop it.

Then a retry only has to lower the bound.

5. The patches

Patch 1 marks the loops that needed no may_goto in a pass without
errors, and later passes don't add it. Loops with rt_bounded are left
out. The commit message explains why this is safe.

Patch 2 scales the budget of the retry with the size of the program. It
comes second, because alone it is A above.

Patch 3 adds selftests, also for a loop that must still get may_goto.

Tests, on x86-64:

- The verifier selftests have no new failures.
- Veristat shows the same verdicts and insn counts for 4416 selftest
  programs, with and without CAP_PERFMON.
- 1500 random programs were run, with loops that end, loops that don't,
  and loops that depend on each other. No program hung. A version that
  marks all loops hangs in the first program, so the test can find this.

Two limits: No real program is known to be affected. And if the first
pass without errors already adds may_goto to a loop that ends, the series
doesn't change that. That needs a separate change.

This series was prepared with AI assistance.

JT Wang (3):
  bpf: Keep the proof that a loop ends in later passes
  bpf: Scale the budget that removes a raised bound
  selftests/bpf: Test retries that remove a raised bound

 include/linux/bpf_verifier.h                  |  3 +
 kernel/bpf/flow.c                             | 22 +++++-
 kernel/bpf/verifier.c                         | 16 +++-
 .../selftests/bpf/prog_tests/syscall.c        | 23 ++++++
 tools/testing/selftests/bpf/progs/syscall.c   | 26 +++++++
 .../selftests/bpf/progs/verifier_passes.c     | 75 +++++++++++++++++++
 6 files changed, 160 insertions(+), 5 deletions(-)

-- 
2.53.0

