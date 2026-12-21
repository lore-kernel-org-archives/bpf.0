Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895702;
	b=KWDFaiHEFGBo4gakDHmiB94Vv6n9X2zoqWk1lbsHoe+n1ocYKZgJnX4Zpdv1yHtwnIH7
	 gowirqLNo7+9aEcBvkVJj79A4VjSHNQMjtFKCxt/eA42vVgvVtHC3dT0hX9pD4mZSdW/h
	 uBG/un8PmbjIMFJABiEtH/bxYpuWK6C3KTdWoUYnJ9rO5JvZ+GllxLjLGAVb4Im95yCB+
	 Fnxh2l+OZSMVAkIuL93w4lIMuyVA0ArtsAXRv1G2PnKwh6hErg8jXCIYpKQxCfH0jexpk
	 zaaRMWqwCQXNMh0xbgf7SgM7BilWyKJqrUwjOeepV0NBJD5WYjo47RM0eniPCD/S/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VdZIA3pTHlhcyty7TPPCy93x8TrKbVvtQXSwi+sL5QY=;
	b=iP6lGr593k/ScLRM1Xkqg6VRNR+urEZ7OoBYlQOve25ROlnh/Z7ktcfBM3NCmsICKZw7
	 WV17KQgRXoeCi5lQroTBX6wEOjp99CCf2GbWEbPgFXP5fc/gB9Z7HLuMKrBVLtHnv/G+Q
	 iIPQ+Gpi/KRu3hmVf7uIonXzqfM5qBByZI5TzES+1oNFnWE635+Kw+JG/WsqWJ+XZhXnV
	 T3IqF9CDXA6rMwhAgvmxgyNemnqBSRhH2U66iADjonB4oYykNcx0SBLjfCxfrKt76HQGv
	 Vdvklos9BvQ0jBKLRl8qBMf1etjddNA3fiLlI7uGpTWAM006wyfD5FzDxq521jtdx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJ3oMgph;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DC8606A339
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DC8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJ3oMgph
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso138707b3a.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895702; x=1798500502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdZIA3pTHlhcyty7TPPCy93x8TrKbVvtQXSwi+sL5QY=;
        b=xJ3oMgph/3VhM6mkGvOIWHn35ZMWUy0Wa07z5GiJKJ7yBTpgp0TK/io9oABD9Etdiq
         q6FskbRCKhL9PDvNiEnAoGE02FBOizn3Ow4GZPmAUfywg7nj+r9DCkffJ47CM7lFSosw
         /KWNRgGsLiRu1k/krNO2VzzdCJjCYdodYsLBjIyPZfLtGsYo5zWgfr7rA2sJH9I6F4NI
         YIivDk1vWU7IBb5miJowAspJvJkZ1vl0+6fY2tJEbsb6WnCd4VK+sPtUwB/DDSISgJ5r
         1LjeNMrQvgMg/3aPKAzuNAWTv/6xzklNRg2IYvD83h3YRFFbzp/OfhXPKYxtDkULVXK1
         tGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895702; x=1798500502;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdZIA3pTHlhcyty7TPPCy93x8TrKbVvtQXSwi+sL5QY=;
        b=pTgxkGZ2cInd2P8P5sTw6j5ts+URFfC3mCW6nltfIWHfRhBB6WWIFV7ZLAQvVtTl5A
         PXG5Evam84XwrawkW9KYtpgp9uDg3QZdsp3/SOpdNZhFmutHTpSZswrDNs58cH19gjA7
         gbWOrkqizEBcG6Bfb+Dlvx6qpcTGB9d+Y6zYkfTl8iM1pZQCKZrK3qnH+igxhSs+YwNS
         6/olcxZ5RQcg8hq/h61x/HlfyzCm0KoxhT7lscpNTLDmOpmRrvOq4DmBbhQOaOPDIKZI
         Etf2rNuRca5QvI59V9q6WACvTT/RKGyuovrYz7cOlcSEzv7QM7YRwsDhhfU4sylV1EWH
         ItWg==
X-Gm-Message-State: AB4q+uE+U72K7sj3gTWFPzRA19ZecVLZ7UvqPNjYMJWbWVuX7wpSI0/+
	SSN7MuMAe1hWtDuLjtm0hC9dPplEmfzOFTnos65R5K3FTdAXmU9pb2Xb4n4+NZZ8
X-Gm-Gg: AZFdTZdpCNrFpjpCKaYLCSRZCRbc1nwWqwTeB6NQG8ndPh16lUyVZUETs3X19fXChPA
	SCGuM7a7pR+WWIWc8mEW9jeMVSUKT02gJ/v6kRaekML/EKvvaReZnsOifGPDA6e7iqHxrKCncRS
	dr7a5yBXPq7JZaEEDMDowy21ZM7+k9BGB+lgzobTFn11yKvZGMfqzU/B7dov7/5wlNa0sA1ilNE
	Taeq/BFx9aU3wMnhcDVQIgfn3c18CWNQZR7FZ52glHTO+3dO0s8kyWkgxKlIiXJZVX2a05Io4Nf
	S2LSi4XEzPiD5MNWYMGaWbjYdoPExcgAXHJy7Np6tvi7I32o5R48xtABboZk+AnNupHj8dgc2NP
	Qz0yHKBuAyD8EFCBJrXiiyhACfGmRXBvqLXV+oGxDNVRpPJtp3oH0tUPr6VzNLKVREBmwDV+nc1
	lSsVTQgCzBie+NqGw3vrLHHyieJFK8ss4BxvZqckH9mdIBfictawfdJPtg9mGdyj95zT6BbExqC
	WJVr6RisOrUyGP4w/fp5zfVw/uzj/Rc5aTuAqFy0WGXFU2QxDi+BLbpfZH4BPjLaZElsxpbb05N
	MwJ/DhnWDjNBKn6br9FFHArjSt1LzUdFjNMA8VSZhs9r0/AO+nmwyiePK1S02H6Yev9S8JJDGFJ
	5ULSOqIOBCr3AJ7FEFaj1QzQpV/xZRuMynW+dESS0LG7f7kKcKqyhiuY+KA==
X-Received: by 2002:a05:6a00:2da7:b0:8a0:92e5:8856 with SMTP id d2e1a72fcca58-8f274d97e44mr112269b3a.5.1797895701633;
        Mon, 21 Dec 2026 15:28:21 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm6657177b3a.38.2026.12.21.15.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:28:21 -0800 (PST)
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
Subject: [PATCH bpf-next 0/2] bpf: Keep the difference of two numbers that a jump compares
Date: Mon, 21 Dec 2026 15:28:04 -0800
Message-ID: <20261221232806.4149866-1-priya13swarn@gmail.com>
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

A jump that compares two registers refines each with the bounds of the
other, but keeps no relation between them unless a sym already holds
their difference. A bound found later for one of them then does not
reach the other. clang -O2 orders "if (i < len && len <= 64) t[i]" that
way, and the program is rejected; with the checks the other way round
it is accepted (patch 1 has the example).

Patch 1 makes a sym for the difference when the jump compares two
numbers exactly in 64 bits and none exists, so that propagate_bounds()
carries a later bound across. Patch 2 adds selftests.

Testing, on x86_64 with the selftests config, bpf-next 6eb627effe3d
with and without the series:
- The C program of patch 1, built with clang -O2: rejected without the
  series, accepted with it.
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  the four programs the new tests expect to load are rejected without
  the series, and all new tests pass with it. Only seven groups fail,
  in the same way with and without the series (verifier_ctx,
  default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi, private_stack,
  tailcall_jit, zext; bpf_testmod does not load on this machine).
- veristat over the clang-20 objects of bpf-corpus (all projects,
  239104 programs): the same 233325 programs load with and without the
  series. 226 programs change in instructions, 114 up and 112 down;
  in total +0.009% instructions and +0.017% states. The largest
  increases: scx_qmap qmap_set_cmask 257 -> 439 insns, bpfjailer
  bpfj_proc_file_open +23% insns, and +29% states in one obi program.
  The largest decrease: systemd monitor-varlink -21% insns.
- The range oracle of a syzkaller-based fuzzer (each register value seen
  in a test run is checked against the ranges in the verifier's log):
  50,000 generated programs, about 2.47 million values, no violation.

Not handled: jumps that compare only the low 32 bits of numbers that may
not fit in 32 bits, which clang emits for some u32 variables. The new
syms are what costs in qmap_set_cmask.

Not run on big endian.

Swarn Priya (2):
  bpf: Keep the difference of two numbers that a jump compares
  selftests/bpf: Test a bound that reaches a number through a compare

 kernel/bpf/equation.c                         | 73 +++++++++++++++++--
 .../selftests/bpf/progs/verifier_equations.c  | 41 +++++++++++
 2 files changed, 107 insertions(+), 7 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

