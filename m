Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620567;
	b=cSuGry1da5alb10NX0r4UNhP3nP5r44J55qdlr0ydq8um82pydllzII1KNkoIH37wJ7t
	 EX3OEYM24K0dNqhaumoaG01v8NPgz9eId2kGgYL+XniwkyvH0zfmyCqfD+YZHjziLiwRc
	 fRYAy09XnQbjv6sCIZeIuM+vTUthUTBwxZE0RQLJV95ZhBeAyLnjzvof3H2t9GrNj3Gk5
	 Nw2SsKnhhoSLQri3dm33b3QtW9quN028Xn9ree+gbulxOn1M5BLeHwPmbs0alQqr69Lju
	 J2u23RFZHRtjnnSbYORyGNhyRoU8GFfnAAE1mVzMLjDbmA76JH1+P6EF7G68yJO2E8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
	b=SFTymiU4PMieuaHzdy9T5I2J+nOgvr8dQZsJjByXJz+oRcw5CZHyC4Q6DC9N3QlX0Egk
	 AlMF3gcA+2Rnnhzt7+BuQ5/hHKwslirRwkOIkzXpT4TQ9eFRj+7GkIfVWjQrR8cIZATFF
	 s4NsottQtxzw8klzuJy/8NM4SRrte8E4KMyQtZ5ul/AqSu5U59ySU8hhvLscgZ4ExZrcZ
	 FopA5iFV537AFR8zZxtW0u1PIh4UgHkuNClXU0kj+KOKUwiJiOLZH9/C1Z1eNnZ+Ix1HM
	 +Dtq4453To0QptDjwcitg24rnqZJGdje7PHMz/1tCqHdcnVSvW2u47T+DxgUQIcRtGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmd13NRt;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874CA606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 05:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmd13NRt
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cddc597d062so1630858a12.3
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 21:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620566; x=1797225366; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
        b=zmd13NRtfW0XQPEUYbwGC78QsvM9+y1cz/bA1GJdSr3R7iCaXnwX9HAoyQvXwxeQ7/
         kFidt6sEZKaUAMFP+sSkjZday7TcZ/ZHawiE6RwlCAQ8hWszeKiyWNwH2k5+Mya016C1
         AS8BMLxUOG6LEZEK0q4EyYSwR6saoY/ROzPRKsWcr0GPj7DrkMc1KAljyA6eImNgftMZ
         cpdv0LdNSjYP2T/6A/asujAFlHI/dYTtZ7vg/Fv4/VCcy+1Fm+IsllC7RLvuOLspyqwe
         bZWpD0juwtcIyNR81DOBu85zg2IBTxz9ZYKb6BL4y4vo0xQfklklyRH5KvAF6IByRZ3H
         0/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620566; x=1797225366;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
        b=l0z1slr61GvKGkMeLrjAy3+jMbWxjw1VG7pL6U8O8FIXc65aQYy3lb9hMihhEIcx1B
         WHaLOZEupszKtHOSeiPG47rFdtCOTYni7DobdUN347yylAvgQwFx7+Uo2eTDaU3M2z0a
         UR9k5BeDlyCXw5FjgC/CohsLrPjp0RpjLP0OOuu/QQ114KitB9MdySfPuVy4bcEjJKZw
         JiwekMYrMYiaWTL3eJ0XRwUBcYE15lPI7T8RtRavIPk65MsfIFPXRBOcUobpL+8PZLzH
         tEYYss3BJkLnOYDPYsHYLbxrJXNWuJmJ92k40JvzsmLrwqBujKiYjV5AptDtARadvNM4
         P8gQ==
X-Forwarded-Encrypted: i=1; AL+hErGKQmmdgBIG6Zn6Smh5Ob29QaNwkurwB5DxVVyhcRBIRiYBLA/pAzKSfIno46iXn/FDtDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z99fkt2kTs+Ai+Sb8GuuJqcYE+95vnYOS5fhbqP7k1Cgs9Hu6Iw
	N8VNJQ1UafSors74tnl7ldg+25yfDUnNrUaKgocUP087grv43Qd0noW2
X-Gm-Gg: AZFdTZfDF7l3zhpHmMC4CrBuLYbUgxG1XgvyQisZu1yn2Tnimx8Ho/fqvQ5IW8r026e
	nwm4H0HmUBUn/iAbqpT93g0EPHniAFdagr4I5pF/QT6VdFlmzfxQOvQUFFIQ1EotldF464NZADh
	1PGPVDFwC2+4RtTjOwYzAJegHlrKhiKgItaizMPK07+w87Datiz3LhNGQUVk+kInWXgqDeVs0rg
	yACiu8w7gYb2+bH1rd6xjDG0JWPH7EsAlTRk3ToxK12+kgJCRJfsRNKIXpXuVbZiA4evINU5uCN
	aindRvaM9lRzHbP7NZE0YaZFFtkPZH6i2Z4vHSQAJckPbHoorP3V8JJGifiIV+E8XrAJstkbBqQ
	L7JA3KVsVyFsGh86TxM27a1yXrxAbU5CRlKTve9tVZ6PnPhjsKEvmsw1uuPtjz4JtCAKONu6zTM
	/29EfdCDhi7pM034u6lf+TsD7QJcBn0FCQgg4n8rsOTFfr1CC1qg0pHNLbxdrus4T2kv4+z15xL
	lzjltJgXgsivdHPUDeiU//uB6h48jfma4jIbLgq5sIoH6VrlMZb3wFmKJjQgOBIPsS4KgGtmVUM
	As6y2cDRjhStN82z83at8Sz4pB3J7m1JdxLJ6LUX2t0BF2RvJcNus2Do7gvlOKQrTxmKsPheLUj
	+3DSXsE8ZnHdffhLIrbUcosX76U6ft30HjQ==
X-Received: by 2002:a05:6a21:4987:b0:408:5b33:81a2 with SMTP id adf61e73a8af0-41562922e02mr7597131637.56.1796620565605;
        Sun, 06 Dec 2026 21:16:05 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm4579727a12.4.2026.12.06.21.16.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:16:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 05:16:04 +0000
Message-Id: <DNE8U59ZT843.1UKB50FHOLDBK@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>
Subject: Re: [PATCH bpf-next 0/6] bpf, arm64: Reduce instruction sync IPIs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
In-Reply-To: <cover.1796545068.git.xukuohai@huawei.com>
References: <cover.1796545068.git.xukuohai@huawei.com>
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

On Sun, Dec 06, 2026 at 01:23 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
> program with multiple subprograms can trigger this synchronization
> once for every subprogram during loading.

There is not a single number in the series.
Pls add the load time of a prog with many subprogs.
For the free path pls run the test from the log of commit 3c61cdf2d32c.

> So defer instruction sync until all JIT images have been created and
> the program is ready to execute. Apply the same approach to trampoline
> creation so struct_ops can sync multiple trampolines with one IPI
> broadcast.

I like the idea, but two versions of every helper is kinda heavy.

can we drop bpf_arch_text_copy_nosync() and let bpf_arch_text_copy()
on arm64 skip the IPI ?
After the series only bpf_dispatcher_update() calls the sync version.
arm64 has no arch_prepare_bpf_dispatcher() and never gets to the copy.
Nothing calls aarch64_insn_set() after patch 6 either.
Only aarch64_insn_copy() has a user that needs the IPI:
module_write_place().

Patch 2 adds the sync right after arch_protect_bpf_trampoline() in all
three callers. On arm64 that hook is 'return 0'. The IPI can go there.

IPI broadcasts on arm64:

                                today   series  diff below
  ----------------------------  ------  ------  ----------------
  load a prog with N subprogs   N       1       1
  free it                       N       0       0
  update of a trampoline        1       1       1
  struct_ops map with M progs   M       1       1 per image page

A struct_ops map has 8 image pages at most.

Then no need for 'bool sync', __aarch64_insn_copy(),
__aarch64_insn_set(), the weak fallback, patch 2,
most of patches 4 and 5.

The generic part compiles on x86-64. The arm64 part is not compiled:

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb9..33d4ebe 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,8 +8,9 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);

 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);

 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c..0b58ffb 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -126,7 +126,7 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);

-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);

 	return addr;
 }
@@ -144,14 +144,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
 }

 /**
- * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
+ * aarch64_insn_copy_nosync - Copy instructions into (an unused part of) RX memory
  * @dst: address to modify
  * @src: source of the copy
  * @len: length to copy
  *
  * Useful for JITs to dump new code blocks into unused regions of RX memory.
+ * The caller has to kick_all_cpus_sync() before the new instructions can run.
  */
-noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
 {
 	/* A64 instructions must be word aligned */
 	if ((uintptr_t)dst & 0x3)
@@ -160,15 +161,24 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 	return __text_poke(text_poke_memcpy, dst, src, len);
 }

+noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+{
+	dst = aarch64_insn_copy_nosync(dst, src, len);
+	if (dst)
+		kick_all_cpus_sync();
+	return dst;
+}
+
 /**
- * aarch64_insn_set - memset for RX memory regions.
+ * aarch64_insn_set_nosync - memset for RX memory regions.
  * @dst: address to modify
  * @insn: value to set
  * @len: length of memory region.
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
+ * Other CPUs are not forced to refetch. Nothing is supposed to run there.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 3ac2875..e4f7744 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -353,7 +353,7 @@ static void jit_fill_hole(void *area, unsigned int size)

 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;

 	return 0;
@@ -3283,11 +3283,16 @@ bool bpf_jit_supports_arena_args(void)

 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }

+void bpf_arch_text_synchronize(void)
+{
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -3957,6 +3962,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)

 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	/* All trampolines of the image are copied and none of them runs yet */
+	bpf_arch_text_synchronize();
 	return 0;
 }

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f8d419..ccf1c0f 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4504,7 +4504,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);

+/*
+ * Other CPUs may still hold old insns after bpf_arch_text_copy().
+ * Call bpf_arch_text_synchronize() once before the new text can run.
+ */
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);

 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 4249abb..ade7585 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)

 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Once for the images of all subprogs */
+	if (prog->jited)
+		bpf_arch_text_synchronize();
 }

 /* The jit engine is responsible to provide an array
@@ -4072,6 +4076,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return ERR_PTR(-ENOTSUPP);
 }

+void __weak bpf_arch_text_synchronize(void)
+{
+}
+
 int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 {
 	return -ENOTSUPP;
diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c22..a49c3d3 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 			return;
 		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
 			return;
+		bpf_arch_text_synchronize();
 	}

 	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);

Also pls cc linux-arm-kernel on respin.

pw-bot: cr
