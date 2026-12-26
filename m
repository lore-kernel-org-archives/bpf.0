Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291294;
	b=vYgzHQFBjnlSXKcnPhznQqx6SI+3yx8uYV0teegnCv4qj4oXT9HaVABhoQK/qTfMzEva
	 kWgCoJnERvAn87i8BQQpJOKbmnv1n1bXZRrsd1el0WY5Zec26Uo/jXb1UzorfaAKHnl1H
	 xuAPYcpdsD44PXoP9PFOOIKDBGPFh6V5Mdq6Qf9IfZSu7Ra31XCsYsHrhkSm4vxOJrfbv
	 MQ8ga+1U4FJdiuBiEC4wH0qnwRWmx+R73sEacT4M7YnNJsU5aKSPownSjetvvwoj7kD7Y
	 p4vja54ubCPSDF7J8ARG0jfEIdQIKGzWDnD843GtVPtoFDK2nKhVGLb0lJtLOOpyDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WLBk1rzixni1EfCibZCwX2IZEmcmSYTKmI8l8hX66WU=;
	b=NgbSzTLni2tVWiOQpiyI+aiTNiUoLmxAwudSI9ZFqrjacTKlbqgFIkWYQvWGmVXiYIQT
	 uNRb0wXRyD6PMir30igimxJZOwp6WviFJa1Mh+8gky4nH8aSuII5Y3OYKHp/O/bD/AzIe
	 rtXXq1hXno+s1ihDw8Zk6kCnFswx3k9QmGNmQqnb4DbjpkAbFRIIc3RRAUx8ITuAhio64
	 L/OmpyC0yo2dVDC3J704U0Z6NMkjg7kGcsBo1KVOIJF2SKdSRS14HRh4FT5KJ2fYUAY3K
	 8LMA9Oc1m1eFV8qGr2yk9PULbN2JfNKzE1YXBd+fKlm8X88vY7riZz+7EJICZoPGxyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b="f/ayQzBu";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6F5606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=f/ayQzBu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27153065e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291292; x=1798896092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLBk1rzixni1EfCibZCwX2IZEmcmSYTKmI8l8hX66WU=;
        b=f/ayQzBu8CjZh6Tp+A95eVoh4CEZZJO0vE/mk49DSyrciaIgql1w+SZRsoGQFRABJv
         HcnFxvSJvmXf+/DUJ4dMBeoh0JKgJlQw0BOVFmgChzXduEAXoYGJQhsUvhXFgLFQHIe7
         b52eKu4s1KghF3RwYR+efos5QTohPVbMn7eW6/g3AOQ9zyqwXme8EgIo79hdpusUSTQh
         OvdN9vu1Zf/7jZfKdHkz/X6JLYgiaCxXuWrO4mcmL99i72Nt0cgCKgfXUdno40p2r8kN
         1uXxpiOfpaw2UihjOL1BVqGkhCpjvF5c+9IpgmEIlFGwwdvDWG/xPEwKCz9ooIP6JK/T
         P/1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291292; x=1798896092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLBk1rzixni1EfCibZCwX2IZEmcmSYTKmI8l8hX66WU=;
        b=iDP49kQCKMDVixYS9rDvwQp5qfyZXqcXMepMK6H1FMp95YM27KjTGGBv9PykfKpizA
         voPmEXvs4P31AZW77cZatT6iP4HL2p8Iakkx/6r6UVGK21U8ZS68rRNxe3aEAWS4kltC
         kXZgp3cM57lY14Iu12fkQIf9gopPbLdei6mwyDwzL0j/PFhlnqPsLPNkOJevI2x9TiiN
         29VUKKhNCU+kJaaz5qAcatUlOQr41sDew3QaPWTSQqgi7EaMDQ5LVKGUPSb/RPw5qjLn
         uraUOtD8ki3mIJirmuRg38e8digKZtI6oP2xzlio3DH0REtO4VpOaGEndq4E+OER4YQl
         r5CQ==
X-Gm-Message-State: AB4q+uEWVScbpQAKsY9uf6yTcq/Xvn7F5CSc/fWi25GdJe+duI1LVdmf
	+hZ4XHdPOdusrmkfxrfCDPib8gkAr8V3oZAjIfmbwU/GiatnATA4lC0r99ED5X7AVAaPTQyL6iR
	49LrVrdzftlY=
X-Gm-Gg: AZFdTZc+PEWDZUY9ebpk7UApQESAVGmxXoLKxjtk6Ecyo38WCV6fBL1WwlJU/DDY21T
	OyyTFvKRlbCKkZw9yUPrN8WVwWG8qqrwFwhzMwc+C8twZvMJqLOgTbRO/0TGrvCl13sdsWbCJY4
	HDt5Cjany6WNGryVQvPAlMtQXuy3EImN3VDNPYAj3jeTU5cS+gv3EzCjhdsXNi8xxICT+jc46YC
	vS9dmbZDyRl2t2Duj0WYWKqUX/GP+iKdktLGTEFsW+kCo1u6TGbJb7JNHQlCvcbyQ9eURwq6Kvp
	F6i+V/jSfN1iMGXBOVI7uiJ9TfCK55BBBcRlvMOWcGXiPlgtRu7xREeWPKDbmQG0VNn56hq5ygo
	97XEMyFzvSn69fefc08sRnqVcwSfGSfTcPEsBJ0vUb355rleT1p8cOIzeGjo2PV3tpUqtmN/mGO
	13yWRhgThHVnVeRhVUZSdybozR7nPETUCXZnARlP6ajBIqgKDf5qHQcL0L8RsTFh8dymqIPfEcV
	H+Ck55AkMNMPltzKWN0jNEf2PJSMlUxEnXrldAySVPzbR+qGs0rWzJtSIs0weNLjy4sYzQ9yjqB
	5GurDmOOlE2OxddIK91eh0sZAUjiOFWDVCeVTKfH3ed7STqFEZoEWgEI53xOlgRE6XCeDOojuAd
	vzj4bSXCk6/lQw4n2W1BL6hRIA9WlVgfViD85MiqPL3l8UjIp+CJhOAPHHfClfFaCuBZoVEhg5l
	Wj8c5JSXymI9YktLZm1HZ0h2h0mX7XLAOMO9zKfSULTnTqO+YV/ZqgnRd+2pa662lUBl+NU3IFn
	RvUuRQVGy3CXLI35Y+L0xGO3mDv08Q9j8uxG8yXbIrdEIRS
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr219081325e9.31.1798291291624;
        Sat, 26 Dec 2026 05:21:31 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:31 -0800 (PST)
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
Subject: [PATCH bpf-next v2 00/15] bpf: Track the length of the packet
Date: Sat, 26 Dec 2026 14:21:11 +0100
Message-ID: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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
(the one of bcc without its perf event output). The loop needs 108 insns.

Cilium and the selftests work around the limit with a second, constant
limit, a check for each byte, a switch over all sizes or inline asm. These
places load without the workaround now, and base refuses them:

  insns, both with the series                  workaround   without
  cilium icmp_wsum.h, checksum of a sample           2470        93
  cilium mcast.h, all IGMPv3 records                  859       744
  test_btf_skc_cls_ingress, any TCP header            578       961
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
accesses and bound the loops. If this is too much, I can send 1-4 first,
then 5-9 without the part of 8 that gives up checked bytes in a loop. That
part needs the length.

13 can wait too: without it the same 26 of the 33 loops below load, with
almost the same median, and the worst needs a little less, 254566 insns and
not 291949. But of 3015 other programs made to be hard 485 load only with
13, and none only without it. Without it 535 are refused only after more
than a million insns, with it 53, on base 200. Without it a loop with a
step above 2 bytes also gets may_goto.

What it costs
=============
The series adds 1061 lines of kernel code and removes 102. No state struct
grows.

 - bcc, cilium, sched_ext and tetragon, 1936 loads on x86-64: none is lost
   and none needs more insns. None is new either, because these projects
   ship what loads today. v1 had the same result for 1409 programs on
   arm64.
 - bpf-corpus, 239104 programs built with clang 20: none lost and none new.
   85 of the 233246 that load need another number of insns, 23 of them
   more, at worst 2368 for 2325. The largest change is a program of obi
   that needs 3821 for 102200.
 - A load takes 0.4% to 0.8% more instructions of the kernel on x86-64,
   counted for each of these projects. The worst program needs 2.5%
   more. I measured the time only with v1, on arm64 without lock
   debugging: 0.3% to 0.9% more, the upper end of the 95% interval was
   1.1%.

Bad cases
=========
56156 different programs, most of them written or generated to be hard for
the verifier and the others from the selftests, load as follows: 12636 with
base, 26085 with the series. None is lost, and the worst needs 3.3 times
the insns, 2494 for 761. Later I searched for programs that load on base
and not with the series. There are some:

 - Three or more nested loops over plain numbers. They can need far more
   insns, and some that load today are refused. The loops do not read the
   packet. Patches 6, 7 and 9 cause most of this, and their messages have
   examples. Of these three only patch 6 needs CAP_PERFMON. The limits are
   about 32 or more. The worst that still loads needs 4330166 insns for
   20526. One that base loads with 146586 is refused after 4839601. Patch
   11 has a case too, with the usual packet check in front: four loops of
   up to 15 trips need 50532 insns for 3749. All this is rare: of 22400
   random nests none is lost and one more loads. 10 nests like those in
   real code, each with 5 limits and in 2 forms, need the same insns. A
   search that changed the worst programs again and again lost 8 of 4640.
 - A loop that needs more than 64 checked bytes in each trip, but moves its
   pointer only once in many trips. With 300 bytes checked before the loop,
   100 in it, and a move in every 1000th trip base needs 5225 insns, and
   the series gives up after 1912011. Patch 8 causes this. I tried 3592
   loops that are made to hit such rules. Base loads 3307 of them. Three
   are lost: two of this kind, and one with three pointers that are each
   made from the one before, which base loads with 2694314 insns. The worst
   of the others needs 6.7 times the insns, 41932 for 6245, because of
   patch 9. 163 more load. Without CAP_PERFMON base loads 1445 of them, and
   none is lost.
 - A loop that reads only in front of its pointer and seldom moves it. I
   tried 570 loops that read this way, 127 of them move the pointer in each
   trip. Base loads 403. Two are lost because of patch 8, one of them needs
   3664 insns on base. 22 more load. Five of the others need more than 10
   times the insns. The worst moves its pointer only after 500000 trips and
   ends when its count of moves gets to 60. It needs 4067020 insns for
   2716, because of patch 13. Loops like it that end at 400 and not at 60
   need 4.2 million insns on base too.
 - One of 41257 random programs that are not in the numbers above. Base
   loads 2991 of them. The lost one has two nested loops over numbers. Base
   needs 1662 insns, the series gives up after 529077. Patch 11 causes
   this. The worst that loads on both needs 9 times the insns, 4167 for
   464. One of a later random set needs 1132855 for 335584.

Other costs:

 - Loops that load can be expensive. An LLM that had not seen the patches
   wrote 33 loops from memory, like those in real projects. No kernel had
   loaded them before the code of v1 was final. Base loads none, the series
   26. Half of the 26 need more than 1700 insns, and a parser with a loop
   in a loop needs 291949. I had aimed for a median of 1000 and at most
   20000. An earlier set had missed that too. The search in
   flow_prune_with_pkt_len() (patch 13) comes from that set.
 - Those 33 loops can be written for base. A limit of 1500 trips alone is
   enough for 3 of them, the others also need more checks, an offset in
   place of the pointer or a barrier_var(). The 26 then need a median of
   1112 insns on base in the first form that loads, and 385 in the cheapest
   form that was found. So for many loops the series saves the rewrite and
   the limit, but no insns.
 - Many loops over the packet that are refused either way are refused much
   later, after up to 8.5 million insns and several seconds (20 seconds in
   an early CI run, with KASAN). Base often stops after a few hundred or a
   few thousand insns. Some of these loops are correct, for example some
   nested loops to data_end.
 - A loop to data_end that moves on in each trip gets no may_goto. A random
   program with such a loop around one of up to 2^32 / 12 trips ran for 12
   minutes. Base has this too: two nested loops over numbers with up to
   2^32 - 1 trips each load there without may_goto. Random programs caused
   RCU stall reports, on base too.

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
   data_end. In a CI run of an early v1, 11 of 43 correct programs in the
   new loop test were refused then, so most of its loops are skipped with
   GCC. See patch 14.
 - On LoongArch a loop that only data_end stops is refused. The tests that
   need such a loop are skipped there. I did not run anything on LoongArch.
 - More cases are in verifier.rst.

Tests
=====
test_verifier and the verifier tests of test_progs ran on x86-64 after each
patch. Five existing tests expect a refusal although the program is safe.
Patches 2, 11 and 12 change them, nothing else fails. The new tests also
pass with a JIT that cannot walk the stack, as on s390x. In the CI of
kernel-patches/bpf the default, no_alu32 and cpuv4 builds pass on x86-64,
arm64 and s390x, the GCC builds on x86-64, and the ASAN builds on x86-64
and arm64. The CI also compares 826 programs of cilium, sched_ext, wprof,
retsnoop, blazesym and the selftests with base: none is lost, and the
number of states changes by at most 0.7%.

An SMT solver proves the arithmetic of the equations, not the C code.
equation.c itself ran 300000 random sequences of insns against real
numbers. Of 300000 random programs the verifier accepted 123463. A fuzzer
ran these in an interpreter with exact bounds, 37038900 runs in all, and
found no access out of bounds. For v2 I also made 80000 random programs
without loops that load in front of or behind data_end, and compared each
verdict with all lengths of the packet: none of the 59794 wrong ones loads.
Of the 20206 safe ones base loads 5340 and the series 19907.

I put 15 mistakes into the checks. The tests notice 14. The other one drops
the test of the offset against BPF_MAX_VAR_OFF in patch 12. I know no
program that gets unsafe by this: the end of an access must not be above
the length, and that is at most BPF_MAX_VAR_OFF - 1.

The numbers of insns here were measured with this version on x86-64, on the
base of the series, 204d9a62039b, if nothing else is said.

Changes in v2
=============
v1: https://lore.kernel.org/bpf/20261225130949.55536-1-sebastian@sebastiandrazsky.com/

They come from the reviews of v1 by sashiko-bot and bot+bpf-ci, and from
tests of the changes.

 3:  Each new pass decides again if a 32-bit jump stays one. A pass that is
     only repeated keeps the decision: after a restart, for the log, or for
     the driver of an offloaded program. Speculative states and the
     path-sensitive run do not decide it. A jump that an earlier main
     program came to keeps its code. v1 could change it back.
 6:  A part of a jump table with one target can be an argument of a call
     again. v1 could refuse that. Each way to a form counts once against
     the limit of the search, and not in each round again. No search for a
     size that is a constant and fits, or for a sum without syms.
 7:  A jump that no trip changes gets its equation if one of the numbers is
     "constant - number". v1 refused a program that bpf-next loads.
 8:  After 16 joins that made a checked range smaller, each one takes half
     of the bytes that are left, and the last 64 go one by one. v1 dropped
     the whole range after 16 trips, and refused loops that bpf-next loads
     because of this. So did the rule that I named in my answer to the
     review. Metadata and programs without CAP_PERFMON keep the range as
     today. "rX -= r10" gets an equation.
 9:  Only the quotient of a truncation asks for another pass.
 11: No BUILD_BUG_ON(). If KMALLOC_MAX_SIZE is too large, the length is not
     tracked. The end of a trip looks at each sum once. The clean-up looks
     at the bounds of the length, not at those of its sym. A rule for
     "p == data_end" in a loop is gone, it did more harm than good.
 12: An access through a pointer that a jump found at or behind data_end
     asks the equations first.
 13: No limit for a pointer from the jump itself. It is not needed: of
     63110 programs none is lost without it, and the others need 1% more
     insns. The second threshold is only for pointers that have a length,
     so not for metadata or without CAP_PERFMON.
 14: before_packet_bad tests its rule now. Weak kfuncs. Tests that cannot
     pass on LoongArch are skipped there. pkt_jmp32 passes if the JIT
     cannot load programs that share a function. New tests for most of the
     changes above, for two stacks, and for programs that share a 32-bit
     jump.
 15: The sentence about programs without CAP_PERFMON was wrong. Some others
     are more exact, and the text follows the changes above.

Related work
============
A patch by Swarn Priya [5] keeps the difference of two numbers after an
ordered compare and after "==". Patch 7 does it only if an unproven insn
needs one of them, and after "==" only in a loop. The author has withdrawn
v1 and announced a v2 with a similar condition. Both series change
bpf_equations_jump(), mine in patch 11, and I can rebase. In [6] the same
author asks if a patch for "if (end - data < x + 4) return;" is wanted.
This case loads with the series.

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

 Documentation/bpf/verifier.rst                   | 167 +++-
 include/linux/bpf_verifier.h                     |  38 +-
 kernel/bpf/equation.c                            | 758 ++++++++++++++++--
 kernel/bpf/equation.h                            |  35 +-
 kernel/bpf/equation_join.c                       |  30 +
 kernel/bpf/flow.c                                |  36 +-
 kernel/bpf/join.c                                |  46 +-
 kernel/bpf/liveness.c                            |  13 +
 kernel/bpf/precision.c                           |   7 +-
 kernel/bpf/verifier.c                            | 191 ++++-
 net/core/filter.c                                |   6 +-
 net/core/flow_dissector.c                        |   3 +-
 .../testing/selftests/bpf/prog_tests/pkt_jmp32.c |  69 ++
 .../testing/selftests/bpf/prog_tests/verifier.c  |  10 +
 tools/testing/selftests/bpf/progs/bpf_misc.h     |  10 +
 .../selftests/bpf/progs/pkt_jmp32_shared.c       | 218 ++++++
 .../bpf/progs/verifier_direct_packet_access.c    |  12 +-
 .../selftests/bpf/progs/verifier_equations.c     |  25 +-
 .../testing/selftests/bpf/progs/verifier_gotox.c |  43 ++
 .../selftests/bpf/progs/verifier_partition.c     |   2 +
 .../selftests/bpf/progs/verifier_pkt_args.c      | 336 ++++++++
 .../selftests/bpf/progs/verifier_pkt_change.c    | 262 +++++++
 .../selftests/bpf/progs/verifier_pkt_len.c       | 724 ++++++++++++++++++
 .../selftests/bpf/progs/verifier_pkt_loop.c      | 766 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_related_sizes.c | 463 +++++++++++
 tools/testing/selftests/bpf/verifier/calls.c     |   4 +-
 26 files changed, 4155 insertions(+), 119 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c
 create mode 100644 tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_args.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_change.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_len.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_related_sizes.c

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
