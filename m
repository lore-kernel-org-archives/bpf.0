Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585471;
	b=ubUnHk6xnozmR4aemKdu0OPDZpr5epccGI3LomFn+egaGcQKe2fSF06Tp7poTSKiY3XK
	 QroIq/Hg7Otlnb8SuGKt0zjC9uw8mB+G+LI9j1n34azFZyITnm+yYFgeLnOv3RttlPBGS
	 mWnYwsBYvHe/v+iBWc0wffp5ktq1sz9u6i0gsJd6FhQXY8Pg7dPPSKEvrxXWxscjAZ30v
	 p87JhO368A6p4t8OgbFz5324Bmna1UggIVC4hNfwMdgiQEgPtkljh7xBanKrjwPmGYVxI
	 cBZ9/wWMkIDcV6thA34S6Dz8x5GdSDQQj0QegUW3STrBAqxmsQ0lsUkdil2zcKP6EMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585471;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=lYIKD9bM5Pi+xNyrHEo9fANbQdbg4rep9Q/JYBP92j8=;
	b=0DGMNgx6jn/5uU1aVM14brjLeG1U/S9kHDmQj8V7U/3wer4gXLukW2y++3yW5JoupbQm
	 b5oaqUWKkQ5UEE4rR68j1l+bYSdnCps7JiqBqDjCU8NJ+wvamTCL3u3O8edVglF8E/1Z6
	 TOUEUYDMt/SSflns6FIXFWTqQU9dM69tUoaCc7OU7HvVtAZwx1Av0QAaXlAlZ5C3snRQd
	 vbnTTFibbNjlTuufk/wRwDeWFuTLNKuMmLo5K6wpjldDvjvbruDTT14Gi9M+6HoH5X9IP
	 yuqcw7xgb/dPLjS4pbsn8DNy6dx5uuWRaRCBXGY4otdeuQFqG3Ngjw29ULly3RR8WXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iK67Mp1J;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A14E606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A14E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iK67Mp1J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585469;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lYIKD9bM5Pi+xNyrHEo9fANbQdbg4rep9Q/JYBP92j8=;
	b=iK67Mp1J/B9ECIUW1/VAU35ByMTO4jDkDa8wztFpy09/CiaQlMZxKtAYvno+8MmtpwvLOw
	1Rq7aVZuc4KDbCoqS0NVLM1+o1+MeTjD2Mfr4XwJnhlIHU99x9Y8rUN5WRNx6nBPWMygjs
	out83Hn3iK0Cow5E1S91eGyQRt1M2FY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-265-m2_OZb8XPku7-P1TOghdKg-1; Fri,
 18 Dec 2026 09:17:45 +0000
X-MC-Unique: m2_OZb8XPku7-P1TOghdKg-1
X-Mimecast-MFC-AGG-ID: m2_OZb8XPku7-P1TOghdKg_1797585462
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5A8841800371;
	Fri, 18 Dec 2026 09:17:41 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C73E61800488;
	Fri, 18 Dec 2026 09:17:33 +0000 (UTC)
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
Subject: [PATCH bpf-next v3 2/3] bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
Date: Fri, 18 Dec 2026 10:17:09 +0100
Message-ID: <fe59c9dcffc75536b95f4c94a2cd1c4217ce2671.1797585110.git.vmalik@redhat.com>
In-Reply-To: <cover.1797585110.git.vmalik@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com>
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

The BPF JIT-spraying mitigation (introduced by the Fixes: commit) issues
an IBPB when cBPF JIT memory is reused, to drop branch predictions
trained by code that previously occupied that memory. On x86, the flush
is a broadcast via on_each_cpu(), so every cBPF allocation delivers an
IPI to every online CPU. This mostly causes problems on isolated
(nohz_full) CPUs that run latency-sensitive workloads and never load or
run BPF themselves but regressions have been reported also on
non-isolated workloads [1].

The vulnerability is only exploitable by running an unprivileged classic
BPF program that abuses branch predictions trained on a program that
previously occupied the same memory. The previous patch moved
unprivileged cBPF programs into separate packs so we can now limit the
flushes to CPUs that actually ran such a program since the last flush.

Introduce a new per-cpu flag (bpf_pred_dirty) and set it in JIT epilogue
of unprivileged cBPF programs. This makes sure that the flag is only set
on CPUs that actually ran the program. Then, limit IBPB flushes to CPUs
that have the flag set. This completely removes the related IPIs from
CPUs that never run cBPF programs (e.g. nohz_full= CPUs).

The per-CPU marking assumes an unprivileged cBPF program runs with
migration disabled. All cBPF run sites satisfy this except xt_bpf's
bpf_mt(), therefore pin it with bpf_prog_run_pin_on_cpu().

A freshly allocated cBPF pack may reuse virtual addresses previously
occupied by eBPF or a module, so all CPUs are marked dirty when a new
cBPF pack is created. This is fine because a new pack already does
flush_tlb_all() via set_memory_rox(), which interrupts every CPU
regardless.

[1] https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Fixes: a3af84b0fa00 ("x86/bugs: Enable IBPB flush on BPF JIT allocation")
Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 arch/x86/kernel/cpu/bugs.c  |  8 +++++++-
 arch/x86/net/bpf_jit_comp.c |  6 ++++++
 include/linux/filter.h      |  1 +
 kernel/bpf/core.c           | 10 +++++++++-
 net/netfilter/xt_bpf.c      |  2 +-
 5 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 8c2c8310f96f..27dbd24936a2 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -2253,12 +2253,18 @@ static void __init spectre_v2_update_mitigation(void)
 #ifdef CONFIG_BPF_JIT
 static void __bpf_arch_ibpb(void *unused)
 {
+	this_cpu_write(bpf_pred_dirty, false);
 	write_ibpb();
 }
 
+static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
+{
+	return READ_ONCE(per_cpu(bpf_pred_dirty, cpu));
+}
+
 void bpf_arch_ibpb(void)
 {
-	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
+	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
 }
 
 static bool __init cpu_wants_ibpb_bpf(void)
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 3469c7d82277..b3a390c6f8d4 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -4452,6 +4452,12 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
 				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
 					return -EINVAL;
+				if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
+					/* mov byte ptr gs:[bpf_pred_dirty], 1 */
+					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
+						    (u32)(unsigned long)&bpf_pred_dirty);
+					EMIT1(1);
+				}
 			}
 			if (r11_off && !bpf_prog->aux->may_goto_in_reg)
 				emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, r11_off);
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 24400661e1e6..470784237edc 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1708,6 +1708,7 @@ typedef void (*bpf_jit_fill_hole_t)(void *area, unsigned int size);
 void bpf_arch_pred_flush(void);
 DECLARE_STATIC_CALL(bpf_arch_pred_flush, bpf_arch_pred_flush);
 DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
+DECLARE_PER_CPU(bool, bpf_pred_dirty);
 
 void bpf_jit_fill_hole_with_zero(void *area, unsigned int size);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 2a35b34d0adc..c9069337bb46 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1238,6 +1238,9 @@ DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_arch_pred_flush);
  */
 DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 
+/* This CPU may have predictions into unprivileged cBPF packs */
+DEFINE_PER_CPU(bool, bpf_pred_dirty);
+
 #define BPF_PROG_SIZE_TO_NBITS(size)	(round_up(size, BPF_PROG_CHUNK_SIZE) / BPF_PROG_CHUNK_SIZE)
 
 static DEFINE_MUTEX(pack_mutex);
@@ -1310,6 +1313,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	bool flush = false;
 	unsigned long pos;
 	void *ptr = NULL;
+	int cpu;
 
 	/* Flush only for unprivileged cBPF as it may contain a crafted gadget */
 	unpriv_cbpf = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled) &&
@@ -1369,8 +1373,12 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		goto out;
 
 	pos = 0;
-	if (unpriv_cbpf)
+	if (unpriv_cbpf) {
 		pack->unpriv_cbpf = true;
+		/* Any CPU could have run eBPF or a module at these addresses */
+		for_each_possible_cpu(cpu)
+			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
+	}
 
 found_free_area:
 	if (unpriv_cbpf) {
diff --git a/net/netfilter/xt_bpf.c b/net/netfilter/xt_bpf.c
index 849ac552a154..3b202ab65435 100644
--- a/net/netfilter/xt_bpf.c
+++ b/net/netfilter/xt_bpf.c
@@ -90,7 +90,7 @@ static bool bpf_mt(const struct sk_buff *skb, struct xt_action_param *par)
 {
 	const struct xt_bpf_info *info = par->matchinfo;
 
-	return bpf_prog_run(info->filter, skb);
+	return bpf_prog_run_pin_on_cpu(info->filter, skb);
 }
 
 static bool bpf_mt_v1(const struct sk_buff *skb, struct xt_action_param *par)
-- 
2.56.1

