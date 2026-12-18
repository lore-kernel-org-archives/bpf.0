Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585456;
	b=V76WXzzn0uck+Fe5NV1SwFYvCrVKKEoxKKIXbYj5U7dqOmueOdYXcS2ae67cb+rVAQfT
	 4z9XMUUd62aArzZwL3f+ILhkDiFWX7PwhnqrrxOxzmbBqBpzrNf1SP2c659MDyMC91Y7p
	 448WgviENSWJXbXJpWali5AJ4/cf2tL6aWE50EZ09itE3YyDCHbjWE0Nc7oJiRkqkPxIt
	 eDVM90Z5tsjH9Xw91+/P+KUjU/UtzElB1AK5USPMbiEP2KCpRaKSdgkDG5B3xboAVsknH
	 TR/hORIf05pb4hwcwMgU3/lDiSWf93iVJnfgTVOz8uyu/ArqkusKx4kNPEgR0RSdZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585456;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=PBg6QMtIPj4BmZZL7Hx6du1tR3I7VzmuOIHM+45/2/M=;
	b=ASEeJUkQc9HB7UWrLXvfZV6ii0ai8yo8suEPzyzRj627I2m/w+/BIFCipLo1ch2AE7gB
	 AsLvgJxw2RDJFsPOPTNrFZPMI9MgJ2ofMg1YY4IK61FukFG4TbNFueVWOiBX004SwFuLp
	 +IUJ3+X1zKjcvOpP8KfBw8BaNyFX4B5HFb0oZRVgQ1zqFKcFjdlGC29j803yMIwg59iBW
	 i19YPYAdBnRIlMj1ujTX7bSASW/m4kS/Mal2d3P2z3Teb0gSR6L4XRJvFUERVC9yQy60G
	 qlpgiJzcfR4nHToUC1sSiM1rxx5wb0/elDE2+rQq2y86GY3MatVy5UIjNne8uJZsQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq8Z5K6x;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE2F606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq8Z5K6x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585454;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PBg6QMtIPj4BmZZL7Hx6du1tR3I7VzmuOIHM+45/2/M=;
	b=Gq8Z5K6xIV7+Z+K8p/JXdi5YCctsf3BaOAcbblcrwai4wKit03BGild8znlcIDZvN8oe6o
	lb9lvEVJtCoZt60PKTDHe9aHyyBqtxduj7/KhDZllKVzLU6wTciU4Sa+jSzRnsfQ/p6+aY
	RPrqdtn7eQi9lttrQW0bnbljyqTjs2Q=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-594-iIqo03LxPbSkNY__Dql_yg-1; Fri,
 18 Dec 2026 09:17:30 +0000
X-MC-Unique: iIqo03LxPbSkNY__Dql_yg-1
X-Mimecast-MFC-AGG-ID: iIqo03LxPbSkNY__Dql_yg_1797585447
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A10B1954233;
	Fri, 18 Dec 2026 09:17:25 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 662801800488;
	Fri, 18 Dec 2026 09:17:16 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next v3 0/3] bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
Date: Fri, 18 Dec 2026 10:17:07 +0100
Message-ID: <cover.1797585110.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Hi,

we have recently started observing latency spikes on systems with
isolated CPUs when classic BPF programs were loaded in the background
(e.g. by NetworkManager or seccomp). The latencies are caused by the BPF
JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf: Support
for hardening against JIT spraying") and its follow-ups. The reason is
that the IBPB flush is currently broadcast to every online CPU,
including the isolated ones that never run BPF programs.

While recent changes [1] have significantly decreased the frequency of
the IBPB flushes, they haven't eliminated them completely, which still
poses a serious problem for latency-sensitive workloads.

Since performance regressions have been reported [2] for non-isolated
workloads, too, this patch series addresses the problem generally.

The actual attack space is an unprivileged classic BPF program reusing
branch predictors trained on another program previously occupying the
same memory. To keep the mitigation sound while not issuing IBPB flushes
on CPUs that do not run cBPF programs:

1. Separate unprivileged cBPF programs into their own packs (patch #1).
   This ensures that an unprivileged cBPF program can only reuse memory
   from another unprivileged cBPF program.

2. Only issue IBPB flushes on CPUs that ran an unprivileged cBPF program
   since the last flush (patch #2).

A freshly allocated pack may reuse virtual addresses previously used for
module or eBPF code, therefore all CPUs are marked for flushing when a
new cBPF pack is allocated. This is fine because a new pack already does
flush_tlb_all(), which interrupts all CPUs anyways. To avoid doing such
an expensive operation too often on nohz_full CPUs, patch #3 introduces
an optimization that always keeps one cBPF pack around on systems with
nohz_full CPUs.

Below are some numbers from measurements we ran on a 144 CPU machine
with 4 housekeeping CPUs (the rest are nohz_full= CPUs). We ran oslat
monitoring 5 of the isolated CPUs and repeatedly triggered services
running a cBPF program (seccomp or socket filter). This caused several
IBPB flushes (typically one per each 20-40 service invocations):

                without series      with series
-------------   -----------------   --------------------------------
CPUs flushed    always all 144      85% of rounds - 4/4 HK CPUs
per round                           15% of rounds - 3/4 HK CPUs
                                    1 (first) round - 1 isolated CPU
-------------   -----------------   --------------------------------
IBPBs per       1 per round         0
observed CPU
-------------   -----------------   --------------------------------
Max lat on      5-7 us (from IBPB)  7 us (from 2 calls of
observed CPU                        do_flush_tlb_all() per CPU)
-------------   -----------------   --------------------------------

The IBPB flushes practically disappeared from isolated CPUs (with one
exception when an isolated CPU was flushed likely due to running a cBPF
program in a setup phase before going tickless). In addition, not even
all housekeeping CPUs were hit every time (even though the cBPF programs
ran heavily, every 1-5 seconds). The latency now only comes from
flushing TLB, never from IBPB flushes.

Viktor

[1] https://lore.kernel.org/bpf/cover.1796304466.git.xukuohai@huawei.com/
[2] https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/

v2:
- https://lore.kernel.org/bpf/cover.1796999810.git.vmalik@redhat.com/
- Used a different approach of flushing before each execution of an
  unprivileged cBPF program on nohz_full CPUs. This had to be
  implemented in __bpf_prog_run(), which introduced several instructions
  overhead to eBPF programs, too.

v1:
- https://lore.kernel.org/bpf/cover.1796391323.git.vmalik@redhat.com/
- Used a different approach of flushing only CPUs that previously ran
  any BPF program. This was deemed as inefficient because it penalized
  eBPF programs.

Viktor Malik (3):
  bpf: Put unprivileged cBPF in separate packs for JIT-spraying
    mitigation
  bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
  bpf: Keep one cBPF pack allocated for systems with nohz_full CPUs

 arch/x86/kernel/cpu/bugs.c  |  8 +++++++-
 arch/x86/net/bpf_jit_comp.c |  6 ++++++
 include/linux/filter.h      |  1 +
 kernel/bpf/core.c           | 40 ++++++++++++++++++++++++++++---------
 net/netfilter/xt_bpf.c      |  2 +-
 5 files changed, 46 insertions(+), 11 deletions(-)

-- 
2.56.1

