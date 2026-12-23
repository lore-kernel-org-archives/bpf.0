Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002724;
	b=ug2GcrhsuCFBTg7RWqHES08C0D2uwmriAfFzzM/slyBDCyA6i4Elm18AfpcsjP5I3MJC
	 zfu6dNyfMWoIeOEg7DLZQARGAsym5bDzDW5CiIpJ8XpLhKd/LmO8um2azwDjaxIkv1MCg
	 BWHKA4Xc7k0Q4JlFol6nOaBGNhUWRjHg4EmOHlsTFY29CRLNX+Dwrb/3dEJT/Dgc+tvar
	 mWTlZL8SYabtIU5H8gNvCM7lfKOiLcoLrCbqUzu9LnUdn8b7lixxn+ElkAqLbowbIQiVq
	 J6msdujlBdhZmipeD6ZzRNcvD1u9cLapvXzqbA60wRycTDAEVrZa9TGIWXcMmGHSg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xklSaK9HkMc+yyYrUW1WKtUSIyqNmAKFLLN8zsdDSho=;
	b=luf+K1H1weOvCHzPotYiArUOtAj2Gj0F3JhUxTC6P3G7NBbvNyIbtnpGJt9lM18lw1Vd
	 lrql2+xnunUiRDGS1m602/XCmVNrAfl696iUgA+IxrKZzO/JjgxlTIMyxPhYfb6zDt3C6
	 fAFjuGGq9eJX+aks7TwYKapEqfB0ylW5uifsKdgcojZssrH0dM6144BNvK83iNxyQ17aO
	 9szcyN0UCjPVq9YjFuqvm0typeiLbImuqG2q0d+tyRZelj3sy6+a1dsh24R/3XoSnDro3
	 1HiSrDzRxl8g6+big8yu3MIwSUzWEI0g04dz3SuUV4CtnZMQU5FJgY0Ca2J8BNCHfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwyKZ4FL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA7D606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA7D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwyKZ4FL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso14162995e9.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002722; x=1798607522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xklSaK9HkMc+yyYrUW1WKtUSIyqNmAKFLLN8zsdDSho=;
        b=nwyKZ4FL21INLn1Y5nZmJkfZ3RYTebRqhbYS/FkFbEsLg0GVQ5ku64gyXCb6UmHjN7
         lze/UYBngnWxP148sTiPQ1OAaDmiu+vG6lvUjliFZnU9NdtFHcFYaexu/ldr/JGSAhng
         GtivEjnclwYsNtpo1VxzxjbORB6ZkWcPefW5GdmNrNi+gOy90LaniTtF5K9SazxL/fjE
         4JMTEeV+uEgDVv66MR/vXk+ossH4SBDeKt6ROF9YYaJaj2qvvWdmBM2eZkMTDFYhIwID
         VDsETmkJ6qvh5dqTiuzHTaw1OR/LvOi9N0JaoubwpSA9WVJeNID1CsqRRWclP3OhPOAw
         WMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002722; x=1798607522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xklSaK9HkMc+yyYrUW1WKtUSIyqNmAKFLLN8zsdDSho=;
        b=njFjQLjGbWSBRAgJHuNWMZK9oMxrYbP+nBfBNUXJWlvrhq3EWUdoXubMfOjAYiV6Vx
         26AyZODCXpN6IPurjiBTeJmbUq9EOyxL4dq0QtLElA6uA+yeQNguIubu/kkdob43xXMD
         y6PQgG56YtVMVB0UqMXTORzIpgz37UX0EJNOcxN/2nNWFX333DPfrPvkzyQsZefDYLu/
         tt307ouH9KUmLUKZTEzte8pVxd6kQ69XN8PKt7dBpLzn73tgysAJj4hYlfS5a1VjbiPu
         OKAToFjStk2gBO+SQcVbEHOCLekDvYi3UO2rj3KLkjrrh8Ax+iRHNNdJEqAQNY7hd+17
         bESg==
X-Gm-Message-State: AB4q+uFSGo+F4xW6AAfCsJvw84kn2sRWf5OUwFHCSDbNhaJwGOnPS5Rw
	dm/gnkF7+l9pjLfx2O7ArPi69RjSi6IDBU7Os7i+/z7bwtGgPW4d/47cXx4Z3MqaL4A=
X-Gm-Gg: AZFdTZemJYKMaplM7oMobqWdnm+L5k4puWbtWtiERh0Auk1TIGgrtDv6TddUaihKF0R
	cOdZPEle/n/MC27HZc3PA33r9rl79fiGdeGGLcPGWUisCtqrDDHMgAbs6AvUjnJGDEECGq5PvwB
	DGj9A8Jra8WhJ28PDC4g1rAiVMd99UlNXWQhrdnbdMzaImFEZcmZRLRYna/2hsmoEVHgCr6YgZY
	+UUY+V9/rk2X+c66ZDeVIG55uMOXZYSVBMmqc0lIOQapqXiTrQs9lsYOGCb+ohTv0fGsWL4oRMF
	kH05sxWBtEzK94sioyYX36Yf5lWOT29C7iuEIKRyReVX6M29LhFY/pSz4p0rqBncU9OwOlyYu8Q
	P1J2ikGrbt8K5rQxK/uaIVFEL4NVeBiDav3hSyMSZOPChPDhqUiV4/aYezBkJZRZjgMfJNOymkJ
	xjAwLcBiLHtmZimFTUY5oDLS51LDwhnfdeUPNSoorug47ubwrRoODFDX/vLEsyVEMOKbOZuK3MN
	tkrhJEyOW8UWLJC1kw0feTVv2Z88bMmT+pkKVyvAKKhExvZTTpv3j91KUXBJbFbXH3KWijGDzdq
	g6N02yVFhklKH3XDUc+Dr4pUm89z1A8RoAdAh4nBDYX3VuK33HXKwb7PNp4o7SnkcjRy8X9/X/q
	kzpB6fAT4Y6MQEBEYTjXN6E4eEHgMVsW/mwA5gIDc/pUgYPIrxvNr6v1U3gson1K7p9Im4i+DOu
	wr7uCwrtHuL0St/V45FxpMvm1qbY1bwjhLK3Kp3VB1Aboe9TtDSZdi0CBZx/1HIO4AvnQ4/lm3V
	okc/wATAUAb3wrLi4MrOUT1VcpB0Id7ALLblXa9casgK4pZqV+KtL1Od+W5TjjY/BVzmQuQMBLr
	/gSGi0HzfnBs9ru1DcXm74QuE1gT6Pc=
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr66981585e9.9.1798002722442;
        Tue, 22 Dec 2026 21:12:02 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:12:01 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 4/6] bpf: Protect loaded instruction pages before verification
Date: Wed, 23 Dec 2026 07:10:29 +0200
Message-ID: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

Make the instruction mapping read-only after import and before
verification. Allocate the header pages and instruction pages for JIT
functions as two contiguous ranges in one allocation. Prepare the
private function copies, protect the instruction range once and map each
function with its header for both JIT passes.

On riscv64, use the data write operation under the text mutex. The
verifier edits non-executable BPF instructions. Native JIT code still
goes through the instruction cache synchronization path.

The option defaults to off. Small programs can cost an extra page, and
the permission change can split large direct mappings. The JIT function
views require extra virtual address space and page tables. Direct-map
permissions follow the architecture policy.

Link: https://github.com/KSPP/linux/issues/154
Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 arch/riscv/net/bpf_jit_core.c |  13 ++++
 include/linux/bpf.h           |   3 +
 include/linux/bpf_verifier.h  |   4 +
 kernel/bpf/Kconfig            |  16 ++++
 kernel/bpf/core.c             | 129 ++++++++++++++++++++++++++++++++
 kernel/bpf/fixups.c           | 136 +++++++++++++++++++++-------------
 kernel/bpf/syscall.c          |   9 ++-
 7 files changed, 257 insertions(+), 53 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_core.c b/arch/riscv/net/bpf_jit_core.c
index 2188788dc25a29c9a8ca9e72c3bc179f720390f6..d33b2da033fdfd0d504f43c31685096e579ffa0b 100644
--- a/arch/riscv/net/bpf_jit_core.c
+++ b/arch/riscv/net/bpf_jit_core.c
@@ -278,6 +278,19 @@ u64 bpf_jit_alloc_exec_limit(void)
 	return BPF_JIT_REGION_SIZE;
 }
 
+#ifdef CONFIG_BPF_PROG_INSN_RO
+/* The verifier edits data. Only native JIT text needs an I-cache broadcast. */
+int bpf_arch_copy_insns(void *dst, const void *src, size_t len)
+{
+	int ret;
+
+	mutex_lock(&text_mutex);
+	ret = patch_insn_write(dst, src, len);
+	mutex_unlock(&text_mutex);
+	return ret;
+}
+#endif
+
 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
 	int ret;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index deca1e71563b119af56023d3f2445079ae98c69e..f1a86257c64bc5995138984bb0bfc9013fe856cf 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2005,6 +2005,9 @@ struct bpf_prog_aux {
 	bool arena_stack_entry;
 	struct bpf_prog **func;
 	struct bpf_prog_aux *main_prog_aux;
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	struct bpf_subprog_pack *subprog_pack;
+#endif
 	/* main prog: the prog has timed may_goto */
 	bool has_may_goto;
 	/* the function keeps the state of may_goto in the cpu register */
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 58dbd22ff70ad72f52ef0582474a96adde05c609..b6938f276fb55ca8b61748c1476c3057530afbe6 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3273,6 +3273,10 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env);
 int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env, const union bpf_attr *attr);
 int bpf_convert_ctx_accesses(struct bpf_verifier_env *env);
 int bpf_jit_subprogs(struct bpf_verifier_env *env);
+int bpf_prepare_subprog(struct bpf_verifier_env *env, struct bpf_insn *dst, u32 start, u32 len);
+#ifdef CONFIG_BPF_PROG_INSN_RO
+int bpf_alloc_subprog_pack(struct bpf_verifier_env *env, struct bpf_prog **func);
+#endif
 int bpf_check_unwind_gotos(struct bpf_verifier_env *env);
 int bpf_fixup_call_args(struct bpf_verifier_env *env);
 int bpf_do_misc_fixups(struct bpf_verifier_env *env);
diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
index 307aa5a2b2938d0d6ecaa5cb671e4f12c38c750b..5baca86e90ccef4ea72f20ac3c09090a746b7b7f 100644
--- a/kernel/bpf/Kconfig
+++ b/kernel/bpf/Kconfig
@@ -84,6 +84,22 @@ config BPF_JIT_DEFAULT_ON
 	def_bool ARCH_WANT_DEFAULT_BPF_JIT || BPF_JIT_ALWAYS_ON
 	depends on HAVE_EBPF_JIT && BPF_JIT
 
+config BPF_PROG_INSN_RO
+	bool "Protect BPF instruction pages during verification and JIT compilation"
+	depends on BPF_SYSCALL && BPF_JIT && ARCH_HAS_SET_MEMORY
+	depends on X86_64 || ARM64 || (RISCV && 64BIT)
+	help
+	  Make the instruction pages of BPF_PROG_LOAD programs read-only
+	  before verification. Apply verifier rewrites through the
+	  architecture's text copy operation. Keep the instruction mapping
+	  read-only during JIT compilation and until the program is freed.
+
+	  This costs up to one additional page per image and can increase
+	  load time and direct map fragmentation. Protection of direct map
+	  aliases follows the architecture's page permission policy.
+
+	  If unsure, say N.
+
 config BPF_UNPRIV_DEFAULT_OFF
 	bool "Disable unprivileged BPF by default"
 	default y
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0150156061d3dbb420ce21d92ad3d771cd729257..e9cf54fa8f62b85135b508ceb8ff75e61bc849e0 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -355,6 +355,121 @@ struct bpf_prog *bpf_prog_alloc_for_verifier(unsigned int size, gfp_t extra, boo
 	return bpf_prog_alloc_mem(size, extra, BPF_PROG_HEADROOM);
 }
 
+#ifdef CONFIG_BPF_PROG_INSN_RO
+/*
+ * Group the header pages, then the instruction pages, in one allocation.
+ * Seal the latter in one operation. The JIT sees the usual interleaved
+ * layout through a second mapping, with a guard page between functions.
+ * Only header pages have writable aliases in these two mappings.
+ */
+struct bpf_subprog_pack {
+	void *base;
+	void *view;
+	refcount_t refs;
+};
+
+static void bpf_subprog_pack_put(struct bpf_subprog_pack *pack)
+{
+	if (!refcount_dec_and_test(&pack->refs))
+		return;
+	vunmap(pack->view);
+	vfree(pack->base);
+	kfree(pack);
+}
+
+int bpf_alloc_subprog_pack(struct bpf_verifier_env *env, struct bpf_prog **func)
+{
+	const struct bpf_subprog_info *sub = env->subprog_info;
+	const gfp_t flags = GFP_USER | BPF_GFP_MAYFAIL;
+	u32 nr = env->subprog_cnt, pages = nr, i, pos;
+	struct vm_struct *area, *view;
+	struct bpf_subprog_pack *pack;
+	unsigned long addr;
+	int err = -ENOMEM;
+
+	if (!nr || !bpf_prog_fits(env->prog, env->prog->len))
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		u32 len = sub[i + 1].start - sub[i].start;
+		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));
+
+		if (!len || range_overflows(sub[i].start, len, env->prog->len))
+			return -EINVAL;
+		if (count >= U16_MAX || check_add_overflow(pages, count, &pages))
+			return -E2BIG;
+	}
+	if (pages > INT_MAX)
+		return -E2BIG;
+
+	pack = kzalloc_obj(*pack, BPF_VERIFIER_GFP);
+	if (!pack)
+		return -ENOMEM;
+	/* The constructor holds one reference until every view is ready. */
+	refcount_set(&pack->refs, 1);
+	pack->base = __vmalloc((unsigned long)pages * PAGE_SIZE,
+			       bpf_memcg_flags(flags | __GFP_ZERO));
+	if (!pack->base)
+		goto out;
+	area = find_vm_area(pack->base);
+	if (!area || area->nr_pages != pages) {
+		err = -EINVAL;
+		goto out;
+	}
+
+	for (i = 0, pos = nr; i < nr; i++) {
+		u32 len = sub[i + 1].start - sub[i].start;
+		void *dst = pack->base + (unsigned long)pos * PAGE_SIZE;
+
+		err = bpf_prepare_subprog(env, dst, sub[i].start, len);
+		if (err)
+			goto out;
+		pos += DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));
+	}
+	area->flags |= VM_FLUSH_RESET_PERMS;
+	err = set_memory_ro((unsigned long)pack->base + (unsigned long)nr * PAGE_SIZE,
+			    pages - nr);
+	if (err)
+		goto out;
+
+	err = -ENOMEM;
+	view = get_vm_area(((unsigned long)pages + nr - 1) * PAGE_SIZE, VM_MAP);
+	if (!view)
+		goto out;
+	pack->view = view->addr;
+	addr = (unsigned long)view->addr;
+	for (i = 0, pos = nr; i < nr; i++) {
+		u32 len = sub[i + 1].start - sub[i].start;
+		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));
+		unsigned long start = addr + PAGE_SIZE;
+		unsigned long end = start + (unsigned long)count * PAGE_SIZE;
+		struct bpf_prog *fp;
+
+		err = vmap_pages_range(addr, start, PAGE_KERNEL, &area->pages[i], PAGE_SHIFT);
+		if (err)
+			goto out;
+		err = vmap_pages_range(start, end, PAGE_KERNEL_RO, &area->pages[pos], PAGE_SHIFT);
+		if (err)
+			goto out;
+
+		fp = bpf_prog_init((void *)addr + BPF_PROG_HEADROOM, count + 1, flags);
+		if (!fp) {
+			err = -ENOMEM;
+			goto out;
+		}
+		refcount_inc(&pack->refs);
+		fp->aux->subprog_pack = pack;
+		fp->len = len;
+		func[i] = fp;
+		pos += count;
+		addr = end + PAGE_SIZE;
+	}
+out:
+	/* The caller releases all initialized functions, including on failure. */
+	bpf_subprog_pack_put(pack);
+	return err;
+}
+#endif
+
 int bpf_prog_alloc_jited_linfo(struct bpf_prog *prog)
 {
 	if (!prog->aux->nr_linfo || !prog->jit_requested)
@@ -474,6 +589,11 @@ static struct bpf_prog *bpf_prog_copy(const struct bpf_prog *old, u32 pages, gfp
 {
 	struct bpf_prog *new;
 
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	/* Packed functions have their final size and share their backing pages. */
+	if (old->aux->subprog_pack)
+		return NULL;
+#endif
 	if (!bpf_prog_fits(old, old->len))
 		return NULL;
 	new = bpf_prog_new_image(old, pages, flags);
@@ -519,6 +639,9 @@ struct bpf_prog *bpf_prog_realloc(struct bpf_prog *fp_old, unsigned int size,
 
 void __bpf_prog_free(struct bpf_prog *fp)
 {
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	struct bpf_subprog_pack *pack = fp->aux ? fp->aux->subprog_pack : NULL;
+#endif
 	if (fp->aux) {
 #ifdef CONFIG_BPF_SYSCALL
 		bpf_prog_stream_free(fp);
@@ -529,6 +652,12 @@ void __bpf_prog_free(struct bpf_prog *fp)
 		kfree(fp->aux);
 	}
 	free_percpu(fp->stats);
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	if (pack) {
+		bpf_subprog_pack_put(pack);
+		return;
+	}
+#endif
 	vfree(bpf_prog_base(fp));
 }
 
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 9d914929dd12f12e42162c60b6878fa6316a0a3d..d7b8113f055e84d0b93840a222eb41ab71c978b3 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2314,8 +2314,45 @@ static int insn_callee(struct bpf_verifier_env *env, int idx)
 	return bpf_find_subprog(env, idx + env->prog->insnsi[idx].imm + 1);
 }
 
+/* Initialize a private copy before any JIT can see it. */
+int bpf_prepare_subprog(struct bpf_verifier_env *env, struct bpf_insn *dst, u32 start, u32 len)
+{
+	u32 j;
+
+	if (bpf_must_abort())
+		return -EINTR;
+	memcpy(dst, env->prog->insnsi + start, len * sizeof(*dst));
+	for (j = 0; j < len; j++) {
+		struct bpf_insn *insn = &dst[j];
+		int callee;
+
+		if (!bpf_pseudo_func(insn) && !bpf_pseudo_call(insn))
+			continue;
+		callee = insn_callee(env, start + j);
+		if (verifier_bug_if(callee < 0, env, "No program to jit at insn %u", start + j))
+			return -EFAULT;
+		if (bpf_pseudo_func(insn)) {
+#ifdef MODULES_VADDR
+			u64 addr = MODULES_VADDR;
+#else
+			u64 addr = VMALLOC_START;
+#endif
+			/* Keep the first pass close to the size of the final address. */
+			if (j + 1 >= len)
+				return -EINVAL;
+			insn[0].imm = lower_32_bits(addr);
+			insn[1].imm = upper_32_bits(addr);
+			j++;
+		} else {
+			insn->imm = callee;
+		}
+	}
+	return 0;
+}
+
 static int jit_subprogs(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch dump __free(bpf_insn_batch) = {};
 	struct bpf_prog *prog = env->prog, **func, *tmp;
 	int i, j, subprog_start, subprog_end = 0, len, subprog;
 	struct bpf_map *map_ptr;
@@ -2334,53 +2371,32 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	func = kvzalloc_objs(prog, env->subprog_cnt, BPF_VERIFIER_GFP);
 	if (!func)
 		goto out_done;
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	err = bpf_alloc_subprog_pack(env, func);
+	if (err)
+		goto out_free;
+#endif
 
 	for (i = 0; i < env->subprog_cnt; i++) {
 		subprog_start = subprog_end;
 		subprog_end = env->subprog_info[i + 1].start;
 
 		len = subprog_end - subprog_start;
-		err = -ENOMEM;
-		/* bpf_prog_run() doesn't call subprogs directly,
-		 * hence main prog stats include the runtime of subprogs.
-		 * subprogs don't have IDs and not reachable via prog_get_next_id
-		 * func[i]->stats will never be accessed and stays NULL
-		 */
-		func[i] = bpf_prog_alloc_for_verifier(bpf_prog_size(len),
-						      GFP_USER | BPF_GFP_MAYFAIL, false);
-		if (!func[i])
-			goto out_free;
-		memcpy(func[i]->insnsi, &prog->insnsi[subprog_start],
-		       len * sizeof(struct bpf_insn));
-		main = env->subprog_info[i].main;
-		func[i]->type = prog->type;
-		func[i]->len = len;
-		for (j = 0, insn = func[i]->insnsi; j < len; j++, insn++) {
-			if (!bpf_pseudo_func(insn) && !bpf_pseudo_call(insn))
-				continue;
-			/* a hard reject, there is no fall back to the interpreter */
-			subprog = insn_callee(env, subprog_start + j);
-			if (verifier_bug_if(subprog < 0, env, "No program to jit at insn %d",
-					    subprog_start + j)) {
-				err = -EFAULT;
+		/* The main program accounts for each function's run time. */
+		if (!IS_ENABLED(CONFIG_BPF_PROG_INSN_RO)) {
+			err = -ENOMEM;
+			func[i] = bpf_prog_alloc_for_verifier(bpf_prog_size(len),
+							      GFP_USER | BPF_GFP_MAYFAIL, false);
+			if (!func[i])
+				goto out_free;
+			func[i]->len = len;
+			err = bpf_prepare_subprog(env, func[i]->insnsi, subprog_start, len);
+			if (err)
 				goto out_free;
-			}
-			/* JITs take the address from aux->func[] in the last pass */
-			insn->imm = subprog;
-			if (bpf_pseudo_func(insn)) {
-#if defined(MODULES_VADDR)
-				u64 addr = MODULES_VADDR;
-#else
-				u64 addr = VMALLOC_START;
-#endif
-				/* jit (e.g. x86_64) may emit fewer instructions
-				 * if it learns a u32 imm is the same as a u64 imm.
-				 * Set close enough to possible prog address.
-				 */
-				insn[0].imm = (u32)addr;
-				insn[1].imm = addr >> 32;
-			}
 		}
+		main = env->subprog_info[i].main;
+		func[i]->type = prog->type;
+		err = -ENOMEM;
 		if (i && main)
 			memcpy(func[i]->digest, prog->digest, sizeof(prog->digest));
 		else if (bpf_prog_calc_tag(func[i]))
@@ -2475,14 +2491,21 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	 * run last pass of JIT
 	 */
 	for (i = 0; i < env->subprog_cnt; i++) {
+		struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
+
 		insn = func[i]->insnsi;
 		for (j = 0; j < func[i]->len; j++, insn++) {
 			if (!bpf_pseudo_func(insn))
 				continue;
 			subprog = insn_callee(env, func[i]->aux->subprog_start + j);
-			insn[0].imm = (u32)(long)func[subprog]->bpf_func;
-			insn[1].imm = ((u64)(long)func[subprog]->bpf_func) >> 32;
+			err = bpf_prog_queue_imm64(func[i], &batch, j,
+						   (unsigned long)func[subprog]->bpf_func);
+			if (err)
+				goto out_free;
 		}
+		err = bpf_prog_flush_insns(func[i], &batch);
+		if (err)
+			goto out_free;
 
 		/* we use the aux data to keep a list of the start addresses
 		 * of the JITed images for each function in the program
@@ -2519,26 +2542,35 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		func[i]->aux->used_map_cnt = 0;
 	}
 
-	/* finally lock prog and jit images for all functions and
-	 * populate kallsysm. Begin at the first subprogram, since
-	 * bpf_prog_load will add the kallsyms for the main program.
-	 */
-	for (i = 1; i < env->subprog_cnt; i++) {
+	/* Finalize every JIT image, including the main function's separate copy. */
+	for (i = 0; i < env->subprog_cnt; i++) {
 		err = bpf_prog_lock_ro(func[i]);
 		if (err)
 			goto out_free;
 	}
 
-	for (i = 1; i < env->subprog_cnt; i++)
-		bpf_prog_kallsyms_add(func[i]);
-
 	/* Last step: make now unused interpreter insns from main
 	 * prog consistent for later dump requests, so they can
 	 * later look the same as if they were interpreted only.
 	 */
-	for (i = 0, insn = prog->insnsi; i < prog->len; i++, insn++)
-		if (bpf_pseudo_func(insn))
-			insn[1].imm = insn_callee(env, i);
+	for (i = 0, insn = prog->insnsi; i < prog->len; i++, insn++) {
+		struct bpf_insn hi;
+
+		if (!bpf_pseudo_func(insn))
+			continue;
+		hi = insn[1];
+		hi.imm = insn_callee(env, i);
+		err = bpf_prog_queue_insns(prog, &dump, i + 1, &hi, 1);
+		if (err)
+			goto out_free;
+	}
+	err = bpf_prog_flush_insns(prog, &dump);
+	if (err)
+		goto out_free;
+
+	/* The loader registers the main program after the last fallible edit. */
+	for (i = 1; i < env->subprog_cnt; i++)
+		bpf_prog_kallsyms_add(func[i]);
 
 	prog->jited = 1;
 	prog->bpf_func = func[0]->bpf_func;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c840fc456e8c3ea68079a316476b882286..b56fabd1dadf2a8475f049adb0983b5e2af43c1b 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3098,7 +3098,8 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
 	}
 
 	/* plain bpf_prog allocation */
-	prog = bpf_prog_alloc(bpf_prog_size(attr->insn_cnt), GFP_USER | BPF_GFP_MAYFAIL);
+	prog = bpf_prog_alloc_for_verifier(bpf_prog_size(attr->insn_cnt),
+					   GFP_USER | BPF_GFP_MAYFAIL, true);
 	if (!prog) {
 		if (dst_prog)
 			bpf_prog_put(dst_prog);
@@ -3137,7 +3138,13 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
 			     make_bpfptr(attr->insns, uattr.is_kernel),
 			     bpf_prog_insn_size(prog)) != 0)
 		goto free_prog;
+	/* Protect the submitted image before the first verifier or LSM read. */
+	err = bpf_prog_seal_insns(prog);
+	if (err)
+		goto free_prog;
+
 	/* copy eBPF program license from user space */
+	err = -EFAULT;
 	if (strncpy_from_bpfptr(license,
 				make_bpfptr(attr->license, uattr.is_kernel),
 				sizeof(license) - 1) < 0)
