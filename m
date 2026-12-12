Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053208;
	b=A95KvYFOT4JAGJFzrNNRryWWAQMpfRSJITf4wPPrujYFfrCgDorSIGC4Kwpcwg8bQdxt
	 hEMffvn3XsdTcju6RFKP1M7cr7MdidYU1XqStC1sAmC6Z4luRxhJfVqYZaPXKVTHStlqS
	 +k66q5TNykGN2EFrrSldnnN1BV4VqejFMcwu/K7sZXvws8TSU4XZxm/Tx1kHt11HZRbuo
	 n7+KOG/x5blDteJ5dYlhK5NP56McG/+70GYYZkQ7cIQLC/9Z4NPtABpZhgovgJn3c1aQx
	 2enuLUhAp4UdpyK+hwtOzDMXzn1Kib/Mq2+SkDagKd7n41RnUIqRv+skgqp9GexqYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=wfxjgZMqYXMiLhd7a779F8uDa88IiX96HKXY0SmyBCI=;
	b=GDa+CwCbvMgGcA5/ZiBi2utcAddf+VCo4Uu3ua233IzG1iiOsZkyC4j0YIUXiEt+lZvU
	 PXzDFHl5JtOs8hSdxGW86a513jc3FcM5fxUCLfb1TRYHGGJ5FQg5rLj7gT74zfB4DcfwY
	 sjCyCJSjO59DEiIumINQWFE0KP+M8OwweSCB0IAD2f3SPuBHra8Q22Xhd8lyJftw4FZXG
	 SYFNQgU54EkoUw30xSGRZY70LIzKADxt2AzgXLbhTuwto9hcSV1TcBMNDjQX0CAxfd7t9
	 wrZREeiA3mwrtS/zE/nN06fS66j3LWkg0yxpjc3Y5vfFJ2TjSoWNB641AxmCEyE1pGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZK3YKTfk;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A43A606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 05:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A43A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZK3YKTfk
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so554411137.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053207; x=1797658007; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wfxjgZMqYXMiLhd7a779F8uDa88IiX96HKXY0SmyBCI=;
        b=ZK3YKTfkU+3dxmkNaCLIKvYROFD7009mI2Zvqqutj2boN8HVKNqsIU3B7xUr7BVyYQ
         s6QyyTFnzUVfeqOL56B0McxrTgQOZBZzXNsmdeot9xUJrkWHJNMkPSY7UhpvxLKMUvRl
         Ho60m163m47N7/qqQyLBta6iq5SyTyMiouQ3KGVMXkg7Hn5HMWD4rSzmBUE5A9FgZlKz
         LkHzA8quH96LeaEp462RI4rFvt2yIQgEIaus65mllHB4mLKI0y0H//TpcGy9Ha2Butwy
         ASYZrZOnQK2J6UM1kUi/uFkNKOda+2tFeDte9kB4DTJpcDmKybbHD6JWuW+UNkOCEF74
         aeOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053207; x=1797658007;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wfxjgZMqYXMiLhd7a779F8uDa88IiX96HKXY0SmyBCI=;
        b=eI5WLSAorjwNKtZPAYpbD5aTecT+VwsadyKqWu0hO52Mlf85R2X/AyDvkEkL5ZD2md
         5gpKQdMVmtlW4cF9GM+MmPgy6W5Eboj1w8yBwppM8DdQvZuIMDfSG7QFl0iDL3MTe6Fe
         m1M59dLl8H6LVOz6sXDVpxU2QqWxsdP8/fN8HP0K6qR/OQXXcrsp5h0P3G/yC4wRTgOo
         8ZLm9ssnnB11tvg79JGzOlQALDZhG/GVIZ0bbNGwQ+35+0p01dekgXQN9CBiyvI6Mt5M
         aze2jimOfwz7PSO+R2vFKyd6hgdpvpJyT59T3juVpPihPUOxVJYZ3Wtv/YYqiYtbLLbd
         hRdA==
X-Forwarded-Encrypted: i=1; AL+hErEWqhMlb18IlI5ToLEFdEuMz+8/Nb8USQKXJBG8vIikAzqL+v6lAXJdRjtxbpOP9vH/STg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvpZ6bWa9jmvRSr3/ljF57VPmCOBdghFmTifRpXlxuxbofSoJH
	qmVhPQzvt5HQR2D3ZikqhH2kgiQZNrEt87R0aiPO/co6o85QS7rIyAgq
X-Gm-Gg: AZFdTZf9hbFobKx/RGT6pfBagxXuf/hnsekfRknZ/HiRDCRNmRfFKDlQQM1DjeXt3eY
	GW0Ea0rObzWwuOYOzlVPG2snu/LHTarwt+3rMVemp8yBAMl7h96tbslAXkuaVOsl126DTMKMFfx
	ZjDn4VRP3pwBMKBDH06f3x1jsUqlsNm45p/sHmGHz6h8SIyvMkyvX5mBircANvcZPnGPfMVvWRL
	tAs9CzQ9Y5vlmPWVNKcQiFsgDd9xghBxeXgpL2DoNpxtGW/CNwUeMaKGKQDaJph1Sm2iCmYFWQz
	qZAkOrYMC5wQKzrh178PJ/vox19r+rWrDupzHctv3OkIFRvOJnUh1CB9fCbIaR3z1UZ+Om8ov1a
	gVRyqUj/FUQNRiAypdka8hUzmkjNhu7dzORMmEPPxE6WGr492FkxIrlRq8JIUYb68vRSA+YNyf2
	uPWfEuOxTDcEvn29sToAWAsC9oGRCOUJu3IDUtw7kaFWklF1E7+HMZlAaEDbJzt4OCgX6Rvp5qo
	ru7U69r5iIXXGok2taPSpReFL/TI0ngOWBPHXfjNpzNcZOG3qK+yW6P/Nm5q3fKWLVdIWzkLGBh
	1CJJdkkY+3fhnnd+Egkah2CyhnUaj00NLUfmphPLqa0JKBRY3YM2JR9hagkeU4QxGOdt8M+1F0z
	ImgYJ5pVzEYBiTNl3tFgsFFtobG/H/9tAOg==
X-Received: by 2002:a05:6102:6b09:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7db8cf98236mr130335137.0.1797053206885;
        Fri, 11 Dec 2026 21:26:46 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d330b63sm1734729241.12.2026.12.11.21.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:26:46 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:26:43 -0800
Message-Id: <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "John Fastabend"
 <john.fastabend@gmail.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Thomas Gleixner" <tglx@kernel.org>,
 "Borislav Petkov" <bp@alien8.de>, "Peter Zijlstra" <peterz@infradead.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>, "Pawan Gupta"
 <pawan.kumar.gupta@linux.intel.com>, "Ingo Molnar" <mingo@redhat.com>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter
 Anvin" <hpa@zytor.com>, "Valentin Schneider" <vschneid@redhat.com>, "Tomas
 Glozar" <tglozar@redhat.com>, "Anna-Maria Behnsen"
 <anna-maria@linutronix.de>, "Frederic Weisbecker" <frederic@kernel.org>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Viktor Malik" <vmalik@redhat.com>, <bpf@vger.kernel.org>
In-Reply-To: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com> <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 06:42 AM Viktor Malik <vmalik@redhat.com> wrote:
> To address the issue, introduce an alternative mechanism on nohz_full
> CPUs - flushing before each unprivileged cBPF program execution in
> __bpf_prog_run(). This will allow to omit nohz_full CPUs from broadcast

This still penalizes eBPF.
bpf_pred_flush_enabled is on by default with eIBRS, even without
nohz_full. Every run of XDP, tc, cgroup prog now does:

      jmp   1f                // bpf_pred_flush_enabled
  2:  <call the prog>

  1:  testb $0x4,0x4(%rdx)    // prog->unpriv_cbpf
      je    2b

A check in __bpf_prog_run() is not an option.

> flushes while keeping the mitigation in place, since unprivileged cBPF
> programs reusing stale branch predictors are the real attack space. For

IBPB before the run is not enough, it seems. The prediction from
the last run stays. Say A and B are unprivileged filters:

  nohz_full CPU                        HK CPU
  IBPB
  sk_filter() calls A
                                       free A
                                       B reuses the chunks of A
                                       IBPB on HK CPUs only
  sk_filter() calls root's filter
    unpriv_cbpf == 0, no IBPB
    predicts A, speculates into B

> +static void bpf_flush_pred_local(const struct bpf_prog *prog);

x86 defconfig doesn't build. The CONFIG_BPF_JIT=n stub is still missing.

>  	cant_migrate();
> +	bpf_flush_pred_local(prog);

In the v1 thread you said it's more efficient than separate packs.
I don't think so. A socket filter does IBPB for every packet.
A seccomp filter does it for every syscall that misses seccomp cache.

Let's give unprivileged cBPF its own packs. eBPF never gets into them.
Then it's enough to mark the CPU in the epilogue of unprivileged cBPF.

What a nohz_full CPU pays:

                            today       v2       diff below
  ------------------------  ----------  -------  --------------------
  eBPF run                  -           3 insns  -
  unprivileged cBPF run     -           IBPB     1 store
  cBPF reuses dirty chunks  IPI + IBPB  -        IPI + IBPB if marked
  cBPF needs a new pack     IPI + IBPB  -        IPI + IBPB

A new pack does flush_tlb_all() in set_memory_rox() anyway.
bpf_mt() can migrate when nft_compat calls it, so the diff pins it.

No need for unpriv_cbpf, the 2nd static call and the exports.

There are no numbers in v1 or v2.
Pls add max latency on the nohz_full CPU, before and after.

Pls respin with this instead of patches 1-4.

diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 4ced10c..c6ed7f7 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/nospec.h>
 #include <linux/prctl.h>
+#include <linux/sched/isolation.h>
 #include <linux/sched/smt.h>
 #include <linux/pgtable.h>
 #include <linux/bpf.h>
@@ -2253,12 +2254,19 @@ static void __init spectre_v2_update_mitigation(void)
 #ifdef CONFIG_BPF_JIT
 static void __bpf_arch_ibpb(void *unused)
 {
+	this_cpu_write(bpf_pred_dirty, false);
 	write_ibpb();
 }
 
+static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
+{
+	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
+	       READ_ONCE(per_cpu(bpf_pred_dirty, cpu));
+}
+
 void bpf_arch_ibpb(void)
 {
-	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
+	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
 }
 
 static bool __init cpu_wants_ibpb_bpf(void)
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 85bae9e..c8d0bc0 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -13,6 +13,7 @@
 #include <linux/bpf_unwind.h>
 #include <linux/bpf_verifier.h>
 #include <linux/memory.h>
+#include <linux/sched/isolation.h>
 #include <linux/sort.h>
 #include <linux/extable.h>
 #include <asm/extable.h>
@@ -4403,6 +4404,13 @@ emit_jmp:
 			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
 				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
 					return -EINVAL;
+				if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
+				    housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {
+					/* mov byte ptr gs:[bpf_pred_dirty], 1 */
+					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
+						    (u32)(unsigned long)&bpf_pred_dirty);
+					EMIT1(1);
+				}
 			}
 			if (r11_off && !bpf_prog->aux->may_goto_in_reg)
 				emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, r11_off);
diff --git a/include/linux/filter.h b/include/linux/filter.h
index c70b9f5..26dd0b1 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1696,6 +1696,7 @@ typedef void (*bpf_jit_fill_hole_t)(void *area, unsigned int size);
 void bpf_arch_pred_flush(void);
 DECLARE_STATIC_CALL(bpf_arch_pred_flush, bpf_arch_pred_flush);
 DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
+DECLARE_PER_CPU(bool, bpf_pred_dirty);
 
 void bpf_jit_fill_hole_with_zero(void *area, unsigned int size);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc2..f6b3faf 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -20,6 +20,7 @@
 #include <uapi/linux/btf.h>
 #include <linux/ctype.h>
 #include <linux/filter.h>
+#include <linux/sched/isolation.h>
 #include <linux/sched/signal.h>
 #include <linux/skbuff.h>
 #include <linux/static_call.h>
@@ -1185,6 +1186,7 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
+	bool cbpf; /* unprivileged cBPF only, with nohz_full= */
 	/* Chunks that were in use since the last predictor flush */
 	unsigned long *dirty_map;
 	unsigned long bitmap[];
@@ -1204,10 +1206,15 @@ DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_arch_pred_flush);
  */
 DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 
+/* This CPU may have predictions into cBPF packs */
+DEFINE_PER_CPU(bool, bpf_pred_dirty);
+
 #define BPF_PROG_SIZE_TO_NBITS(size)	(round_up(size, BPF_PROG_CHUNK_SIZE) / BPF_PROG_CHUNK_SIZE)
 
 static DEFINE_MUTEX(pack_mutex);
 static LIST_HEAD(pack_list);
+/* Never freed, since a new cBPF pack interrupts all CPUs */
+static struct bpf_prog_pack *first_cbpf_pack;
 
 /*
  * Held by the readers of dirty_map. The map is cleaned before the flush,
@@ -1270,15 +1277,18 @@ out:
 
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
-	bool need_clean;
+	bool need_clean, cbpf;
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
 	struct bpf_prog_pack *pack, *p;
 	bool flush = false;
 	unsigned long pos;
 	void *ptr = NULL;
+	int cpu;
 
 	/* Flush only for cBPF as it may contain a crafted gadget */
 	need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
+	cbpf = need_clean && housekeeping_enabled(HK_TYPE_KERNEL_NOISE) &&
+	       !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);
 	if (need_clean)
 		mutex_lock(&pack_flush_mutex);
 
@@ -1312,6 +1322,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	if (need_clean) {
 		/* Prefer a clean area over a flush */
 		list_for_each_entry(pack, &pack_list, list) {
+			if (pack->cbpf != cbpf)
+				continue;
 			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT, 0,
 							 nbits, 0);
 			if (pos < BPF_PROG_CHUNK_COUNT)
@@ -1320,6 +1332,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	}
 
 	list_for_each_entry(pack, &pack_list, list) {
+		if (pack->cbpf != cbpf)
+			continue;
 		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
 		if (pos < BPF_PROG_CHUNK_COUNT)
 			goto found_free_area;
@@ -1330,6 +1344,14 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		goto out;
 
 	pos = 0;
+	if (cbpf) {
+		pack->cbpf = true;
+		if (!first_cbpf_pack)
+			first_cbpf_pack = pack;
+		/* Any CPU could have run eBPF or a module at these addresses */
+		for_each_possible_cpu(cpu)
+			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
+	}
 
 found_free_area:
 	if (need_clean) {
@@ -1390,7 +1412,8 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
+	if (pack != first_cbpf_pack &&
+	    bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);
 		bpf_jit_free_exec(pack->ptr);
diff --git a/net/netfilter/xt_bpf.c b/net/netfilter/xt_bpf.c
index 849ac55..3b202ab 100644
--- a/net/netfilter/xt_bpf.c
+++ b/net/netfilter/xt_bpf.c
@@ -90,7 +90,7 @@ static bool bpf_mt(const struct sk_buff *skb, struct xt_action_param *par)
 {
 	const struct xt_bpf_info *info = par->matchinfo;
 
-	return bpf_prog_run(info->filter, skb);
+	return bpf_prog_run_pin_on_cpu(info->filter, skb);
 }
 
 static bool bpf_mt_v1(const struct sk_buff *skb, struct xt_action_param *par)

pw-bot: cr
