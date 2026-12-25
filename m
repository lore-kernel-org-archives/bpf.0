Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204197;
	b=eBIU0dNuhUTGhmdGX1TEBAcSbR3Yxhj1bqY9qmiiCj3DieeqMkjpU51vqUuSDXjWHPcA
	 9Q5CYRWNdfM3gn6pfSMKmZpMVAfajYBeG9MP2InA0+a1VWzn8XdWbGncLiefIx6wbxBs7
	 rTZtIdt7Wcfq3q/ELrqML79Sm7hQNOXZS/vwBj3Ywbnn8+5P+c5wdlSEp2EkenIrYFMWV
	 es9dYD/mqqip42d2nwVvVNCTfWzvCRVHeXh906jPyuDGHAtsR+soj5FRwIIi4dEcNtvHi
	 0qowo+vGOxocd8xO3GnpHcv5xt43+PYMHAKLwl6d3qfmBInu7BcdldErpHPOAg76XEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZG1ah1BkgC2dZs6C+0Ge1iIvEG3rpINtCMLu83KDjF8=;
	b=Gu8Rw6mkPhuy0UdrzTNMMIbJ80ZOWCm7NBnR0sD6awmibtU69bvMoetkq3DYdecuTK2v
	 8RNIrw+MChQIpdheinC8OFbGbpLjtWwCPURQtNL7fXTCVUZjr3h44zEcSAOMBAwELxhdK
	 mep8GKkuh22sDiHjhIB6Ch29QOLKPu4EbbOmAFOkjymJzuR3mBNWJ5s8FrrKT4rXxn/ic
	 ob2R18gmrWyrnOaThrBTji1wdDyjeWblHLja3N9LzgC6AaNjvV4mx0AK2W+/B4nJF9v+I
	 ckjNT771KL3sboQfOhRCuiPDmP16/Qz4y1IGhLgQCCYSy6El468NAL5hsmMLX6X3sJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=xCGe9+v7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ABB606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ABB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=xCGe9+v7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso30519165e9.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204195; x=1798808995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZG1ah1BkgC2dZs6C+0Ge1iIvEG3rpINtCMLu83KDjF8=;
        b=xCGe9+v7qgGcmEBAEufQ7XFB0RX/WZCzRplzegIMKzLs0J0bZ0Rv2pLVhmGalMnCeB
         D26X+3LA3pJcQzcqQEbbDLxQBvdZCGY+rcox/xFBQMsDnZ5D2qIVJpTT+ui0OXyBjPDg
         +oF4TiM0aYkS0ZKhz3jUxz27KHX0s33FZ7CtYmVJhp9lSqGqANPwM40/RySQwRLzr6Au
         UIJAbBkVL+CvGS1uFDMAzgF/Gn67beqEuYPCBzbHX64Uzy+wEtxMIv7YSC8/GpCEb3fe
         wNXCtixLc7JJ9rcdrElOXmiwNlnF2Bktn7QVnS408DfMDYTtnyvSd5PHQhVdGkvoB38x
         RyoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204195; x=1798808995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZG1ah1BkgC2dZs6C+0Ge1iIvEG3rpINtCMLu83KDjF8=;
        b=ENSUfa0N5ZZINnOMfJI/DriLgRZRaBFuhxyMAstikwvU94P5QKuoW40NRfbMvPuPSK
         SoFW5zkEOWxWc84p09IsVxd4g2Wt5cfQh2EE8gokdo36l4fY3JYcIFzo6dZbOt88B62y
         YfligBL2JxRrK4Z8IcVaETVi+z0IRMTmejnb8DTL8KRrtlp47qa2SiEdoJe4bsHf061r
         Ytzh9j8Gg6cU5q68g2Fzro8Up6+Lj91x0GnvUsHZogIbnt8S4J2WOfb4H/NmQqI1yoew
         ywaERgw894OivsU99jFG95blUHXKoqCXjLzGHzQE4UPD10/TYGKl0stVcHh6qAg5f2hI
         wycg==
X-Gm-Message-State: AB4q+uEoagkDbNol1mi2KgOKRE24NmVy2xY+jFwkpca0wRhKIb3XTbpB
	AYx7z9Fq8uGnwTBBt4uWbVcgConI6ak+WNxd3JbZahRotBmTT6ZCtX3iPt2PjSXs+Dh388J90r3
	tGlheuYVJVYo=
X-Gm-Gg: AZFdTZf5yxRX3Qb2tKR9iT5dRw642L6aznDG3xjTKrgaoZXVrRhY+7FfTTZ2WciZ4sV
	KnhO8BhVxdEfUjTzPYOQg+/r0pxBzZFaYs6wrln1RlLq4Wvt1nsqErCXlQE6Dkq56HZVk/5sGe+
	bE1kgkzP3bH1mHpm4pNcBU72rCS+cen3Kc5jSYc+cToz6t1Yqsm8BJwIp7U7mOMpYzekoLsU70C
	9bPsy9JkriGUldm/dGacvPqKSPlcK/+W7fibCq8eQiB5HQYavrqy8i+rWV+u/805c57h7f8K4aC
	laVnHtFtBaiRCeAv0/iIrv2vOLY0E52K2CnjPb5S5KhfS2Ut0PGjPuc9CtkoucwIE41N14GHipr
	j1g4XxP4SY8jE5NWffcjtTNgIEJgvKYHL7dpm5WAbXJ0uR3cFNF+Nir+yogkLPCeQ9JHzhkR/XZ
	XZyX1MGh11+DGfccuHq9qvS8Q1tcwWL1VDEp7SVqPJhu0wINEi45uY0H8TcSoLAv63AM+/TQ+n9
	A7brI2MN2aTvn8+1sOG08noSGkElBoHHsZJ+j42EnrypbEeC7kJMjEP4NmhQwyaJvms6jucmti/
	g0cFrUXcn/ZvlZI+Ob/i5AUzYr54WvAhCBxXrQ+yff5hHzHaY5tYNhlmIeeMXTeaCoGrJfzwqHJ
	Pot/Zizt+n8OP/EESaiLEqwepWrtBVFJ5/oHW1Zotvhknpy6QlRz5OK+Kul5J+xicBSPnf9PSmm
	3arceQA5IEXgZMoRNWlLvEiV5yOq4RvlxbyLgdL5+g2AlaKIIMmsfIRrnlD4d6e7c=
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr198788015e9.4.1798204194566;
        Fri, 25 Dec 2026 05:09:54 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.09.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:09:54 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	priya13swarn@gmail.com
Subject: [PATCH bpf-next 00/15] bpf: Track the length of the packet
Date: Fri, 25 Dec 2026 14:09:34 +0100
Message-ID: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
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

The verifier refuses this program, although its check is complete:

  __u16 len = ...;
  if (p + len > data_end)
	return TC_ACT_SHOT;
  bpf_csum_diff(0, 0, p, len, 0);	/* invalid access to packet */

It remembers how many constant bytes a check has proven, and not that len
itself fits. For the same reason it refuses data_end - data as a size, and
loops over the packet that only data_end stops:

  for (p = data; p + 8 <= data_end; p += 8)
	sum += *(u64 *)p;

bcc has had an open issue about this since 2019 [1] and aya since May [2],
both for a checksum with bpf_csum_diff(). Alexei described the limit in
2019 [3] and again in November [4]. Both programs load with this series
(the one of bcc without its perf event output). The loop needs 88 insns.

Cilium and the selftests work around the limit with a second, constant
limit, a check for each byte, a switch over all sizes or inline asm. These
places load without the workaround now, and base refuses them:

  insns, both with the series                  workaround   without
  cilium icmp_wsum.h, checksum of a sample           2470        93
  cilium mcast.h, all IGMPv3 records                  859       743
  test_btf_skc_cls_ingress, any TCP header            580       964
  bpf_flow (6 programs), no 64k limit                2981      8896

In most places that I tried the direct form needs more insns, at worst 1058
for 105. On 60000 random packets each, the first two rows give the results
of cilium's code, with one difference: for an IGMPv3 report that is cut
short cilium adds the records before the cut, and the direct form adds
none. I only loaded the others. The one for mcast.h needs a barrier_var().
For the first two, a loop with a constant limit loads today, with 57 and
181 insns. Base gives up if that limit is large enough for every packet.

How it works
============
Since the series "bpf: Verify in passes, with equations in the state"
(merge 9867c61abbd4) the verifier can relate two numbers. This series makes
data_end - data one of these numbers. A jump against data_end relates the
offset of the pointer to it. An access is allowed if offset + size is not
above it.

Patches 1-4 stand alone and can go in first, but with only these a loop
over single bytes is refused after 1.3 million insns, today after 39. 5
only saves load time. 6-9 find more bounds for all memory. 10 makes sure
that the length is between 0 and 2^29 - 1: a sockmap buffer could be one
byte longer, and a flow dissector program on a DSA conduit could get a
data_end before data. The verifier relies on this now. Native XDP drivers
trust the length that the device reports. 11-13 add the length, use it for
accesses and bound the loops. If this is too much, I can send 1-4 and 5-9
first.

13 can wait too: without it the same 26 of the 33 loops below load, with
the same median, but the worst needs 464694 insns and not 292200. Of 3015
other programs made to be hard 464 load only with 13. Without it 509 are
refused only after more than a million insns, with it 47, on base 200.
Without it a loop with a step above 2 bytes also gets may_goto.

What it costs
=============
The series adds 1029 lines of kernel code and removes 90. No state struct
grows.

 - bcc, cilium, sched_ext and tetragon, 1409 programs that load on arm64
   and 1936 loads on x86-64: none is lost and none needs more insns. None
   is new either, because these projects ship what loads today.
 - bpf-corpus, 239104 programs built with clang 20: none is lost and none
   is new. The worst that loads needs 0.8% more insns.
 - Load time on arm64 without lock debugging: bcc 0.7%, cilium 0.9%,
   sched_ext 0.5% and tetragon 0.3% more. The upper end of the 95% interval
   is 1.1% or less. On x86-64 I only counted instructions of the kernel:
   0.4% to 0.8% more for each project, 8% for the worst program, which is
   small (160 thousand for 149 thousand).

Bad cases
=========
About 85000 programs were written or generated to be hard for the verifier.
Later I searched for programs that load on base and not with the series.

 - There are some: three or more nested loops over plain numbers, with
   limits of about 32 or more. They can need far more insns, and some that
   load today are refused. No packet is involved. The worst that still
   loads needs 4333230 insns for 20526. One that base loads with 146586 is
   refused after 4839409. Patches 6, 7 and 9 cause this, and their messages
   have examples. It is rare: of 22400 random nests none is lost and one
   more loads. 10 nests like those in real code, each with 5 limits and in
   2 forms, need the same insns. A search that changed the worst programs
   again and again lost 7 of 4640.
 - Loops that load can be expensive. An LLM that had not seen the patches
   wrote 33 loops from memory, like those in real projects. No kernel had
   loaded them before the code was final. Base loads none, the series 26.
   Half of the 26 need more than 1700 insns, and a parser with a loop in a
   loop needs 292200. I had aimed for a median of 1000 and at most 20000.
   An earlier set had missed that too and led to the last change in patch
   13.
 - Those 33 loops can be written for base. A limit of 1500 trips alone is
   enough for 3 of them, the others also need more checks, an offset in
   place of the pointer or a barrier_var(). The 26 then need a median of
   1112 insns on base in the first form that loads, and 385 in the cheapest
   form that was found. So for many loops the series saves the rewrite and
   the limit, but no insns.
 - Of the 85000, one loads today and is refused with the series: a random
   one with two nested loops. Base needs 1662 insns, the series gives up
   after 529069.
 - Of the others in the 85000 that load the worst needs 9 times the insns,
   4167 for 464. In a later random set one needs 1132857 for 335584.
 - Many loops over the packet that are refused either way are refused much
   later, after up to 8.5 million insns and several seconds (20 seconds in
   an early CI run, with KASAN). Base often stops after a few hundred or a
   few thousand insns. Some of these loops are correct, for example some
   nested loops to data_end.
 - A loop to data_end that moves on in each trip gets no may_goto. A random
   program with such a loop around one of up to 2^32 / 12 trips ran for 12
   minutes. Random programs caused RCU stall reports, on base too.

What is not done
================
 - Without CAP_PERFMON most of the new forms stay refused, six test loops
   later than today, after up to 1.8 million insns.
 - An unbounded __u32 is too large for these checks. If len is a __u32, the
   first program must also test it against a constant limit.
 - Clang makes forms of correct code that are refused: a 32-bit copy of
   data_end (a 64-bit length helps), arithmetic with data_end (see the next
   point), and a loop up to n = bpf_ntohs(h->n) if clang tests h->n for 0
   and not n (barrier_var(n) helps).
 - 7 of the 33 loops above are refused. In two of them clang computes with
   data_end, although the source only compares. In two a length is counted
   down while the pointer moves on, and the read is not proven. The other
   three have an index from a table, from another loop, or one that counts
   up to 0. With a constant limit and more checks base loads all 7.
 - GCC unrolls all loops for BPF by default, and it can compute with
   data_end. 11 of 43 correct programs in the new loop test are refused
   then, so most of its loops are skipped with GCC. See patch 14.
 - On LoongArch a loop that only data_end stops is refused.
 - More cases are in verifier.rst.

Tests
=====
test_progs and test_verifier run in guests on arm64 and x86-64. Nothing
fails that passes on base, except tc_edt in the last run. It tests timing,
and alone it passes 5 of 5 times on both kernels. Five existing tests
expect a refusal although the program is safe. Patches 2, 11 and 12 change
them. In the CI of kernel-patches/bpf the default, no_alu32 and cpuv4
builds pass on x86-64, arm64 and s390x, the GCC build on x86-64, and the
ASAN builds on x86-64 and arm64. The CI also compares 826 programs of
cilium, sched_ext, wprof, retsnoop, blazesym and the selftests with base:
none is lost, and the number of states changes by at most 0.6%.

An SMT solver checks the arithmetic, not the C code. A fuzzer runs accepted
programs in an interpreter with exact bounds. The tests notice each of
twelve mistakes that were put into the patches.

Most numbers here were measured on 6eb627effe3d, before two last fixes in
patches 6 and 10. The nested loops over numbers were measured on the base
of the series, 204d9a62039b. There I also ran the tests, the projects,
bpf-corpus and most of the hard programs again, on x86-64 and without the
load time. All verdicts and insns are the same. On arm64 only the CI ran on
this base.

Related work
============
A patch by Swarn Priya [5] keeps the difference of two numbers after an
ordered compare and after "==". Patch 7 does it only if an unproven insn
needs one of them, and after "==" only in a loop. The author has withdrawn
v1 and announced a v2 with a similar condition. Both change
bpf_equations_jump(), and I can rebase. In [6] the same author asks if a
patch for "if (end - data < x + 4) return;" is wanted. This case loads with
the series.

An LLM wrote the code, the tests and the texts, and ran the tests.

[1] https://github.com/iovisor/bcc/issues/2463
[2] https://github.com/aya-rs/aya/issues/1562
[3] https://lore.kernel.org/bpf/20190723204615.a6tia3f6fipdoht2@ast-mbp/
[4] https://lore.kernel.org/bpf/DN25VVZI22A9.1KXUP775JTIJB@gmail.com/
[5] https://lore.kernel.org/bpf/20261221232806.4149866-1-priya13swarn@gmail.com/
[6] https://lore.kernel.org/bpf/20261221233650.4151522-1-priya13swarn@gmail.com/

Sebastian Drazsky (15):
  bpf: Clear the upper half after a 32-bit operation on a pointer
  bpf: Let "p < data_end" prove one byte
  bpf: Compare packet pointers with a 64-bit jump
  bpf: Find with the equations that a branch of >= is never taken
  bpf: Add a constant to a scalar without a copy in memory
  bpf: Search the equations for the largest offset of an access
  bpf: Relate two numbers that a jump compares
  bpf: Keep the difference of two pointers into one object
  bpf: Bound the part that a truncation drops
  bpf: Keep the length of a packet between 0 and 2^29 - 1 bytes
  bpf: Track the length of the packet in the equations
  bpf: Check packet accesses against the length of the packet
  bpf: Bound the pointers of a loop that only data_end stops
  selftests/bpf: Test sizes and loops that depend on the packet length
  bpf, docs: Describe the length of the packet in the equations

 Documentation/bpf/verifier.rst                   | 160 +++-
 include/linux/bpf_verifier.h                     |  35 +-
 kernel/bpf/equation.c                            | 764 +++++++++++++++++--
 kernel/bpf/equation.h                            |  35 +-
 kernel/bpf/equation_join.c                       |  30 +
 kernel/bpf/flow.c                                |  34 +-
 kernel/bpf/join.c                                |  26 +-
 kernel/bpf/liveness.c                            |  13 +
 kernel/bpf/precision.c                           |   7 +-
 kernel/bpf/verifier.c                            | 166 +++-
 net/core/filter.c                                |   6 +-
 net/core/flow_dissector.c                        |   3 +-
 .../testing/selftests/bpf/prog_tests/pkt_jmp32.c |  37 +
 .../testing/selftests/bpf/prog_tests/verifier.c  |  10 +
 .../selftests/bpf/progs/pkt_jmp32_shared.c       |  86 +++
 .../bpf/progs/verifier_direct_packet_access.c    |  12 +-
 .../selftests/bpf/progs/verifier_equations.c     |  25 +-
 .../selftests/bpf/progs/verifier_partition.c     |   2 +
 .../selftests/bpf/progs/verifier_pkt_args.c      | 322 ++++++++
 .../selftests/bpf/progs/verifier_pkt_change.c    | 262 +++++++
 .../selftests/bpf/progs/verifier_pkt_len.c       | 697 +++++++++++++++++
 .../selftests/bpf/progs/verifier_pkt_loop.c      | 681 +++++++++++++++++
 .../selftests/bpf/progs/verifier_related_sizes.c | 384 ++++++++++
 tools/testing/selftests/bpf/verifier/calls.c     |   4 +-
 24 files changed, 3697 insertions(+), 104 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c
 create mode 100644 tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_args.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_change.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_len.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_related_sizes.c

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
