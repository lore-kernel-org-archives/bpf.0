Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527246;
	b=KcF+57AdLnqLfsxTNG1EwvAS7k85PRdvEW7XzegFvAHwLAW+/lyzAWiLKyr0HyslfDB/
	 tAYp5J4GxxpETNFLYK3s0SKwsXm8d68xlP5EOZh4Rp1QG1w3JQbpoMXBpqaW3vjq9GA7X
	 VWbZHnXrhuwud+7Nhw/dkhl+JGYrF5TqV2n3UBoCq6tPs6vczkD82KUvKMbyd3FUzAcE7
	 k4/3rXp1gamosWOdBq5cJ2sa4SYVvvrbquoOfpU3HlbvG6d8zwm1mEUsCz8lVthTgsvT/
	 3ranVzlmnJL9ZMvmLHsLsvQ359kEkFt5IaDDE6cWilcOi4hINlfN1zPswibquSGtZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=d2FgPNco68whhrnjyh9hv3W993QaMdOCjvAa+2S/Ch8=;
	b=3TT53JkB+29VTTTeka3umGjMKnkZI/i6koecLjymMVipE/jpIQX4QHPFneJzONJKugnW
	 6vpf7Z67s+0w1xt3rD++4NwNzoJtW3lpOkwvr11/P5g+qxLm+ReCZKu7qK/wXki3R9pqN
	 MIdZYnlCfhlP37ToEjMHZkl8EA4J39HDZnBkTdsfv1xrkCP6u3nMlPu4AcSzalit2Spit
	 eHXSiM7nTx7rpFt+qcexWDzV4tkRMPKKouEmpEs6euM/KKFlX8h/HaW/HtU6kSQbFdLgz
	 nA93ppcWx7IRZ3upe1frMSTXEETlUumt2ji0PWNJOR2Drxtnixh8DlCtkAp8tHJJvbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSy28+oK;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9BF606A331
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9BF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSy28+oK
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-54d2128cbd9so8654501cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527245; x=1798132045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2FgPNco68whhrnjyh9hv3W993QaMdOCjvAa+2S/Ch8=;
        b=NSy28+oK3DW+XgCgLSh1W7xF/ga68/IxxWZSvdGDOtbUhvEjMDVEdWpgsCiKBNFKgp
         MgDeEWVOafdgWrH90UiFvGWuWGCdzM4vb7jdp0Ac4gqXQCz586v5sche9v9MZvD+CYct
         qgRnZXrO31CG6bvS2PGrsSfu9HBjDt2/e+uHPiYzQdvIBx6s+2NEagx5YrqRMAy1lGe2
         56xosirGVN2K3RbgD5U+KIJXteR6L83wSAnML69kIg+VOBp3I3dwvDvM3BdXAekisNea
         JmiV6miyPXl00zs3zmDwTNJJafL+blXWlZSNUbuSXTw4VXHdB2NiPnsuS9OE6IdG0k10
         I9AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527245; x=1798132045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d2FgPNco68whhrnjyh9hv3W993QaMdOCjvAa+2S/Ch8=;
        b=cfqtNT/4yS1P9mb3b9YBQNyxIUDGN8FttgTVplVSx9iNt3PuB3tVz6HSMNvalbrDum
         /Chw+suwTTN9REHpdm9Si8+Pil1Vbb+SxtdhHYDKmObp1bPrTPQHuq40I10HDTDM6+kh
         RnBNGWy79cm1l3v7fmEOSYU7UadcvD7vekfpiHrmwuPU1YUfjcbBRgZm6jIEePKJ79RO
         34dWn8+mBC3BkgCjhlftuhjRX9iZJ66s9k9Af/LhF1NqavVkXwofgGcBP96IgJHs+8ZB
         hwOq+fTvbwau0XgWonHioiULlxJC/zT+VaRqHuCzspbMalYJJOahdPSba25L8W//Ga1P
         32iQ==
X-Gm-Message-State: AB4q+uFO6pinteVBljoAdQj74KkT7HpuQeOWWPa5M/vg/eAhTdI6pTnk
	hFtaNxSVSDmje29aw6TcEu1E6wO11hH7tHeMb17nCLulcS6j8gyd+eSylSWPKZxksLo=
X-Gm-Gg: AZFdTZdbHnC/LteXTppCAJRzIUv1pJEtAyEr1e1kchUhdk193wxZqf+e3xVen+bEg5y
	3Czb13TcF1OwMlbESRUat4G7SMA5TJHgmK+XlD9jzkkLHEty8PyBBOkWOkKw/3uljvF7tuv9TET
	P+zCy8bdGECdmvijmJHTXJtK3Ah9QUKQ2Kzu+GCZGWze26sz/v7zRthizJr1qvBq7odpr3AwZvF
	vplCAGVk00vhJUDpZU82BuBxNnP32QPP7FvPT2djcw1aWTI2V6EKUACYvd/ZeI5UEgeXv8T/b4w
	OU0aJnL6P2it7RQNbvRJhX51kZ0qaLe0trJ0YNmyKBsSSiWsczXx4YKJiKYovRWP3veQkBe93QY
	Ti5B7mIcQYzYCrQC8I/bI1ryifd71girpGIyvR1STrluwCw0j10vAOVC9uKU3G3EbRS/TSAFgC+
	M94XYb/OHxaVFcPgpUSshOXbsaA4Jt4u+00PE7JfUIZsRDQo3TiMdHpfOB9xjYZibRV8C1u/62Q
	c/rsiUmdLouLUWJS4iXcQNbRC2s43SFOmpAMdj9maZhYCiyVvBPhUhoblmFc8AWm+gQIXrq8hy0
	ks6ypjzkxaajVF7J30vFDmGs7fyiM1gn4NyL4TjoRDcVkzZivqEbuMSQBJMOmXgvfosWTe6IdOE
	ruto5dCtH0QQCunxGtAt7E/FaIUq9dj62C3orpyhc/sbzVCdBhpldYe/oxkAE/TAM1NyBSYd36j
	WUsac=
X-Received: by 2002:a05:622a:481a:b0:560:3a9e:a03 with SMTP id d75a77b69052e-56050a6fd2bmr36899591cf.71.1797527245030;
        Thu, 17 Dec 2026 09:07:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cef6sm49463241cf.11.2026.12.17.09.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:24 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 24/36] bpf: Name the struct when kernel code faults in a typed arena
Date: Thu, 17 Dec 2026 18:06:26 +0100
Message-ID: <5954e9278885eb5875146e84c6bf294a8a975a04.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3816; h=from:subject:message-id; bh=DHf56LNXkZCu5ktsiSsYru6G6pSJ6gb2NW+FyegLmVo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTD3FbtZJG9bp2fd3ZCoXf/ib2/DtUtdsgUYdzv6Tkw3P fmDuKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwER+TGb4nxQQ9zt69emzCQfENRJFZb Y1La05frT1wgfBoFvMGz77uzIyPN28+tNry9c2zBPPvmy4salak2Pfo2d/pTf57u2Y91jYkQcA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When kernel code faults on an arena address without a page, the program
that called it gets a report on its stderr. The report turns the offset
of the access into a user address of the raw arena, which means nothing
for an access to a typed arena.

Pass the typed arena of the fault to __bpf_prog_report_arena_violation().
For a typed arena, report the name of its struct and the offset in the
typed arena. Name the struct also in the kernel log line that reports a
fault that no program owns.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 40 +++++++++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 2c89add2745d..5e1c08fb4a86 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1855,22 +1855,35 @@ static int __init kfunc_init(void)
 }
 late_initcall(kfunc_init);
 
-static void __bpf_prog_report_arena_violation(struct bpf_prog *prog, bool write,
-					      unsigned long addr, unsigned long fault_ip,
-					      bool unwound)
+/* The name of the struct of the typed arena @r, or "" for the raw arena. */
+static const char *typed_struct_name(const struct typed_region *r)
+{
+	if (!r)
+		return "";
+	return btf_name_by_offset(r->ta.btf, btf_type_by_id(r->ta.btf, r->ta.btf_id)->name_off);
+}
+
+/*
+ * @addr is the offset of the access in @r, or in the raw arena when @r is
+ * NULL. The program knows an address in the raw arena as a user address.
+ */
+static void __bpf_prog_report_arena_violation(struct bpf_prog *prog, struct typed_region *r,
+					      bool write, unsigned long addr,
+					      unsigned long fault_ip, bool unwound)
 {
 	struct bpf_stream_stage ss;
-	u64 user_vm_start;
+	const char *name = typed_struct_name(r);
 
 	/* Use main prog for stream access */
 	prog = bpf_prog_find_main(prog);
 
-	user_vm_start = bpf_arena_get_user_vm_start(prog->aux->arena);
-	addr += clear_lo32(user_vm_start);
+	if (!r)
+		addr += clear_lo32(bpf_arena_get_user_vm_start(prog->aux->arena));
 
 	bpf_stream_stage(ss, prog, BPF_STDERR, ({
-		bpf_stream_printk(ss, "ERROR: Arena %s access at unmapped address 0x%lx%s\n",
-				  write ? "WRITE" : "READ", addr,
+		bpf_stream_printk(ss, "ERROR: Arena %s access%s%s at unmapped %s 0x%lx%s\n",
+				  write ? "WRITE" : "READ", r ? " to struct " : "", name,
+				  r ? "offset" : "address", addr,
 				  unwound ? ". The program is unwound" : "");
 		bpf_stream_dump_stack(ss);
 	}));
@@ -1914,12 +1927,13 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 	 */
 	prog = bpf_prog_find_arena_caller(arena, &unwound);
 	if (prog)
-		__bpf_prog_report_arena_violation(prog, is_write,
+		__bpf_prog_report_arena_violation(prog, arena_typed(base), is_write,
 						  page_addr - kbase, fault_ip, unwound);
 	else if (__ratelimit(&rs))
-		printk_deferred(KERN_ERR "BPF arena %u: %s fault at offset 0x%lx, IP %pS\n",
-				arena->map.id, is_write ? "WRITE" : "READ",
-				page_addr - kbase, (void *)fault_ip);
+		printk_deferred(KERN_ERR "BPF arena %u: %s fault at offset 0x%lx%s%s, IP %pS\n",
+				arena->map.id, is_write ? "WRITE" : "READ", page_addr - kbase,
+				arena_typed(base) ? " in the typed arena of struct " : "",
+				typed_struct_name(arena_typed(base)), (void *)fault_ip);
 	handled = true;
 out:
 	rcu_read_unlock();
@@ -1949,6 +1963,6 @@ unsigned long bpf_arena_fault(bool write, unsigned long addr, unsigned long faul
 	if (prog && unwinds)
 		pad = prog->aux->fault_pad;
 	if (prog)
-		__bpf_prog_report_arena_violation(prog, write, addr, fault_ip, pad != end);
+		__bpf_prog_report_arena_violation(prog, NULL, write, addr, fault_ip, pad != end);
 	return pad;
 }
-- 
2.53.1-Meta

