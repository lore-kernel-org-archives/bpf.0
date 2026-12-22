Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980883;
	b=WKTwnpRxLrfXGsGJj6cBIYnKE8cVYsPLuMPhQxCMHUoYKeku5dtaGc002pYtZ+pnarnp
	 Oh0xa4+FWExGgQgUek/SA2n6OwGXoihiiCt2POIBtPNCeJQuQ8HRIxCq+tWJ0v+5RSjNe
	 XHppofUBAvZ+wsgtDIoL0hQgkECpHNJkTh4t+o2z6uhW52ymYHa4XSKeisEfOde+xYk9D
	 QpVs70x/J28ibNCb3TOfDX9H+URf4oWMlYWo0WenYTmf0cBMZkQnIJlgPNHzaKVQLHo3d
	 QnzKLno251JcTrU2POH1u0q1HUiSuUnYltJyG1gmc0EqxbpiICyTqhceVKU/TW8m/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
	b=Siaxs5u9wkBly8ZOPBFGnbkXKji04ri7R7R0cFpBrT2WS79ViOi/XIck01+X6CbFWqee
	 ABjaAJW4pLpv7dk3eWcULt9NlOOP+cltHBdhncgWT9wshWj0/T2wP/wW/V9khL2FNs2Vo
	 KkApid3HFC+uSlxAXJLBB+svVQKuaAgRwuvi4DfJfORnjryhPV/I8CHYVMpMO9f++eFbW
	 CR1EHPzpxTi7Ia3xkk+bBnMhtXKh/YpNyvpfcx31Szass5pLgHgOCy3H0QjUH2mdu5PfY
	 XvezAujFloMm0xo+cjCKDgO7AVLGQ7jRHb62Jvqf/twLbTHNV2kUH2AqPMWmw38KndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moLUGl8D;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BF6606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 23:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BF6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moLUGl8D
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f743644693so8366265ad.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 15:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980883; x=1798585683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
        b=moLUGl8DX6Wtm35zIT/qMKRxj+X4bmw7Gy7Lp4ym0YmOBnzvSIC4N35kx5H7NxeyxA
         wZqtKX2OZGZFrECYU3GwiJSFP87sZ0TrrBc4LkekwqJcT0MKyIiX5ZaZZ1rmx3CPirUy
         eW+GNWIV3kfMfPhcKCEZHw1r9+A8kV3r+WnMj3FL7pSqf1KSko19KicrtOAz70yO4CM6
         ugDCXvyxZDnzdO3ExS2th5Mx8Ne4kaxZenPsfZyMLa0ORsrZcetb6Ur/gDR3QVulMG9n
         k2KCfeQJedlMopa0JJ7wD4OxTxMzl4Eh6fwQo2ZB2yEHi/zWXH9cYmAUcPWpDQ60PdT4
         aprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980883; x=1798585683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
        b=MS+XIqgPX6kK4PRjsJEV376oRkD5Tk3E39LFCDgOe7LomPWl1krUSNUGKR5Fi8GdPV
         qalAMZtlX+JflKXE+aV6iHOkH2tsQr1j7YvPE4WiYTLqN7YohtwJwkiVcEuAVv2uXEYW
         OvgKh3l27FapH6ZFXvPYvXZLGAAkmxQ8Tvbl7TmsVUl7IHmsOJcYJ89oLPpvlSD0giqt
         SuHVn7JA3npNL9p35pWkai8rt06Vrw/mEn4URGJuMbsxVhsQ/m1bm5wAmblbWzlNEtNc
         rBR54RILa+YxlokWMGprkQO1cYUeTwQCXVLEo++Z+xKvsC7DuoQgOCL1n2TQ6gn1TGKm
         YMaQ==
X-Gm-Message-State: AB4q+uEt86T6OdOJkpkgx+slar1aw6U3teJJFiQhv3QWLIpdj793fRIB
	mtHtk90E4hCfCzlyKMhyMMhUeF1CV4BjRQXGGzQx0V5j5Kuqg4wHIjOOwZSFW2Mb
X-Gm-Gg: AZFdTZcyV7v2NLlajm512oxgcc9lFQJEnrjNDEInbkGexFH3mrJ52fhkwpmrMuw1GtN
	3RHZAAC17vhvm5IeHe8aD8a6SnHBQVoezOJI6KAXuVob62EQiEbWJBVHssQbOXB1jstlJ3guQub
	GRkGVw637Z3QHsmz6w8kRZB/n0BBVgRJM2eeaTisi42JDrKa37u0M++BAndrhliSYX6+VXoj1zI
	evt4Dge1wkgmjuVS7BhSI4ObTv4E66mhO97IwV089J1bqHHYYWl6X+VXJfStecfKyVjIoHtRbOX
	8+x9JPVpxekeDTWg7CaOeCE3thOCIZ9q7vaXEINe+SlTLf7ZsbzjhnT6p6tO9DoWIkE2NJROXsD
	rtpX9GanpQNw6AyiHj4rJ7uR66rlnSyhEFTEcr58Ly2yMD1ySyth+65WfZPoe/nn77j5bQXhQFV
	UYS8cL2C9SjPJHblaiGn7ergMfmpsEYzgE2Eqc0XARBWQYAT1MM+ex5zgyxaTzfD3owY9DtZ3jv
	RUrjjfEK61FnZSDAtlbJ7UndKo4LbNv5wPmIkgv9C7pHRnbE24Tf8e8OL1R0Op2ao/SGemKh2FC
	NfbdFG72MhX3p8ndQ8VGrxRPPgBTu2rO3oE885VbaSCyONbfXOP4HdH0K1iqA9w0TWJe7PigUfo
	azVV+xY2FhMz9eRB1hYkLO6bmAG9dRA361k4sLGkvmOhav8UWhvADugi9LA==
X-Received: by 2002:a17:902:f609:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f771b02182mr29858305ad.0.1797980882714;
        Tue, 22 Dec 2026 15:08:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm77729995ad.59.2026.12.22.15.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:08:02 -0800 (PST)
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
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack write at a variable offset
Date: Tue, 22 Dec 2026 15:07:41 -0800
Message-ID: <20261222230743.19188-1-priya13swarn@gmail.com>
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

An 8-byte store of a bounded scalar to the stack at a variable offset
makes every slot it may reach STACK_MISC, even when all of them held
spilled scalars or zeros, so a safe program is rejected:

  volatile u64 v[4] = {};
  if (x >= 64)
          return 0;
  v[y & 3] = x;
  return table[v[0]];       /* table has 64 entries */

Patch 1 gives each of those slots that holds a spilled scalar or zeros
the union of its value and the stored one, as an 8-byte spill; slots of
data bytes become STACK_MISC as before. Patch 2 adds selftests: the
program above in BPF assembly, and near variants that must stay
rejected.

We found it while comparing C programs with the same programs written in
a language whose compiler inserts the bounds checks, and with a
syzkaller-based generator of BPF programs. It is the write counterpart
of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
stack" (a read at a variable offset); the two do not depend on each
other.

Testing, on bpf-next 6eb627effe3d, x86-64, with and without the series:

- test_progs, test_progs-no_alu32 and test_progs-cpuv4, whole suites
  with -j: no test fails with the series that does not also fail without
  it, apart from mmap and stacktrace_build_id, which fail on and off on
  both kernels. The new tests pass, and the programs they expect to load
  are rejected without the series.
- test_verifier: 780 pass and the same 13 fail with and without the
  series; they need bpf_testmod, which does not load on this machine
  (test_verifier was run with its module load made non-fatal).
- veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
  233,325 load with and without the series; no program changes in
  verdict, instructions or states.
- The range oracle of the generator, which checks each register value of
  a test run against the ranges in the verifier's log: 50,000
  generated graphs, about 2.5 million values, no violation.
- Not run: the test_progs groups that need bpf_testmod; big endian.

Swarn Priya (2):
  bpf: Keep spilled scalars over a stack write at a variable offset
  selftests/bpf: Test stack writes at a variable offset over spilled
    scalars

 include/linux/bpf_verifier.h                  |   7 +
 kernel/bpf/equation.c                         |   6 -
 kernel/bpf/verifier.c                         | 170 ++++++++++-
 .../selftests/bpf/progs/verifier_var_off.c    | 284 ++++++++++++++++++
 4 files changed, 460 insertions(+), 7 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

