Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897642;
	b=W3Fw6FePO6GJVswPebkT73V8ovmdy24IaS8nmdP5oWhDZl44V3NCS9DDv6OLj58viUib
	 10Nh4qjXADuNdjND/rSqraQ+P/ga/TXMaclCP1O6Jv0guQKYuOo9kAGk3b1s6XBjUuftj
	 NTqu0oLi/Ys3I387IOfYhGwZawDT5Zt4Q3KiJDPOR6UiycC/drtjW1YPrPYLoYPTm4XTC
	 vFEZ48m0kSUFuXIIiGI5opju0s3g7Sgx+L9PZoVBe3R5V7kUHKKtN+iF3A3IAY/jmxGFX
	 rXhm64rngC03jJqVuhmYaiBbhzA5o2h4HViRdbV07dRDBZpwglF9+Px+XZ4UU04wrkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897642;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=chcWc7BS2f+YFK4ofeu+nRyksBFvYSaerdsmrrXdpss=;
	b=KjlYXcWcfBvZqxp3TYpm4oT2xB4nMw6U3CemPAoURV4ouHpfPjQFPnxU4hm0ZqD7d0JU
	 sXbM7zKJ5vdaEw/QLL4lQfvuNyWezEXRtWLcc7bIJ17emBBzYhdZLBook94Xjvkn1Zggs
	 Q3sloKra5SnyqJCjm432JgPwg3eKAm/+IQdj3kt6PMHQUpyjYUUNUPpNnD7FqYx5P06y7
	 v+HdiV/v2ZqFj2owo2AOliWrhRgdwzo2oCyEIiCjmgpvBwX778vJ3kAF2DJiB4/dj0hba
	 PyU3v/xh5iKyGQ5n8jt3nAqTx81tYPukvma73MH0p7poq4zzsMuZJM4zAnSniOcn8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=MiWrl2nI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FTHUEOes;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89442606A339
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89442606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=MiWrl2nI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FTHUEOes
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CF8911400074
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:14:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 05:14:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796897640; x=
	1796984040; bh=chcWc7BS2f+YFK4ofeu+nRyksBFvYSaerdsmrrXdpss=; b=M
	iWrl2nIbvAzmji/RI+OEs1JPNUgjmvcwroTeshSO1LQIk2+fV/eSBjKzkmJB4s4M
	7ht3l26m1oryfOMjxevIhvCP0YEd5Nvk+8248oPT03hZwRPq7N0EPv153Zcr8nIG
	DnZOPN+95BS//l2zPB4NwwCZ8tqr+h4Fsovm1n1o43mH50wpz1sYxd3nkvCnu7VV
	HFBnBamDVmPtSVB8bNkDg0tAIHnlGKl8tTaSEaTrd+sAo8E1nAHsMBxaJx09TdsH
	oMIHYLdImnVHcX57ErXTRiOq++3R6eUUIfauX2TAyJqWOMbYQ7M8d6BURW83DrCs
	/c5M/L6zQuCAgH8Ydwtkw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796897640; x=1796984040; bh=c
	hcWc7BS2f+YFK4ofeu+nRyksBFvYSaerdsmrrXdpss=; b=FTHUEOes9+10RBZ0s
	lCRmRK74FYX5IhyqO3RDhS6OyOkgUW77QlGX+7GkK2jjh7IGxwn2bW5Lir+x24Ag
	k4JOdDGy6X+sYb1bOx4eYNW1MGwWLfiH5d7imziWYfilXSQSZ2BC1tYHRrT8DCL/
	VEthrjFXvr/4LYLa0rmw5XVuz5E2Y4E7NolgAPed9jXGUk/3CA7dhb41e/A/wl9Z
	xmfDKWO0OvsvL1HMoVqH8/eA09Z/WJJR9rPNrM6p7ShgDhFY/Vys2P4p4RZh7fI7
	UafwFEstQgIxAHPMZtARauy7v/kZCoTPAjcS5nUabW879+x8XPK72QkgmN0IFVD+
	L1w4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796897640; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jDcH6RT9USpVnGnLg7O9OROreJFB+pWlJjsufQ5e37dzumD
	2qu8LEUkVjF9irUDinDxPd6mShXqVIESVX1Pd9o/+6Y+wnxGAPC9YXdpMLdcIe17
	jrniaFbWTxyCxkggZqekVz+r1pqGBPe7c/KlEDUleY5eoQs2+xpmaXVm4BbepxlV
	xgp86kertn5HS7+JTCIn+/IAXWiKapLD5cNnXZr5byT7oPRZCN7R0a9MxGng8X0+
	KhzDLHR6Co/pk/9ZcvIQ5UY9dFDgFHXQFuMwse3RT85MSe+f38Xz7f/Tg+ccXj0X
	NNhkKe3rZsQzH9Ce29qT6mpbc3tpIJQHxbuVg6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lIDJ2j5OrEmylJyJaMqCa5MnkbfW4v1V6hx5/P4bFb8=:KOh5fSIuvffcGZLpxGoy+z3WKLVLPha7v1G4R3ooCyo=;
X-ME-Sender: <xms:aHsaaySx-C_sMXJ01NjIYfsVYTHWeSZGB_6aZUSomFpbKc86669WXg>
    <xme:aHsaa-JCpLPD6OCTd6EWhqmveQKhG-y8yO6Dn6Y_FSFIjTOXvxGiBF3BbYm8MZNGn
    LaG9gxjDo5Cs6ArcOlaxbVlyhyUm7dYT2uIVRDHsmyLS_JvAEt14NHg>
X-ME-Received: <xmr:aHsaa8GnTzLEWRgbFd0mSB-YoLayA0_kj_vYI_FTk4U5M2B_Zz2gmYRq72GNZrcJXWXP1VKoctQ>
X-ME-Proxy-Cause: dmFkZTGkTlen49H/Ysd81pnXZQnYAlbBtcp7dgrbbCAfdC7mdptltBs58qt2Y3jgwUCKvr
    jso3cO/S/Tl5rhTKYBMisEHO2dfa2B5HgaC/w9e8jjVJP0P3vj36XIiaaYnBYIHTZfpKLv
    uCowGAUob+Dt/oBhNuhO1KZcHP7k8IEzhoVZ38PE28MnS8jHMG9zrWnI1efedGmI+rTMLA
    AhzY9RwTD6YhlgIKM+ECfLBqsH/5CdpJHG/GzUZ7QB3WHy960UGseGMjdVA6Uic7Jea16B
    dObLy3NqHDnrMG095RVxGqxXgmrZJ2NyTdj6pDQhoQ52FHQUWWUFOinPYtqOmy73aw2OgH
    PCIYVk6xzhkG4V6077hnjRoOCs4pshxjkdb0iBZ1RG6T+w9/XqYgI9H7ZwdJ6DtWGMq63S
    7hkVaYaIMWo/NhWLsYqBDWlA8W6cN4uNcYDasylA0CL5O1ZKBNGyUuMp3hgi4y0HitaIqZ
    uEy2rcUDOhxFJC9vfxlAga3smFQu60N8I6b3TQAkB0GthIWiOTSMqAr6KyEygLUcd47h0F
    d+a006RvCMc1Nip3a5td82eNhSBgZEU0RTv0Fl2Zx3eykgIzf2K4b3vPK3rHFiC6S/PV/p
    VQysIv0KAukIOuUPkhOEor4zNkw2NMdblUKMYDdBu+wnfDoOwTQO8DLjNuLA
X-ME-Proxy: <xmx:aHsaa71y-2Xn_FJ5pNpAO_O84k5iJ-Lsc7Svoo-VZgxbhXMsCxF0Nw>
    <xmx:aHsaa0KzS5qZat1RJQ8lWeuyY76_o2sEs-GIlzunq3YEc8tnCy34nQ>
    <xmx:aHsaaw3ryj9frlRbGKQ7HQLwNE5Urho6JrNEs4d9gX0XAldE5L7oEw>
    <xmx:aHsaa4mlfei2NpqYtojav2AEiEFok3ghNpR-2ivOEgs68VflQQjDmA>
    <xmx:aHsaa-1UfhU-H2gw5qMP-J6AuzmfWL6Y-VXV6MlquNFTZSw7CgvjXr6H>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:13:58 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v2 3/4] bpf: Add open-coded iterator over BPF progs
Date: Thu, 10 Dec 2026 11:13:42 +0100
Message-ID: <20261210101343.753227-4-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210101343.753227-1-martynas@pumputis.org>
References: <20261210101343.753227-1-martynas@pumputis.org>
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

Add bpf_iter_bpf_prog_{new,next,destroy}(), which walk the program IDR
like the bpf_prog seq iterator. next() returns a trusted
struct bpf_prog * and holds a reference on it until the next call or
destroy(), so the caller can e.g. call bpf_sys_bpf() to attach fentry to
one of its functions.

new() requires CAP_SYS_ADMIN, like BPF_PROG_GET_NEXT_ID, and fails with
-EPERM in async callbacks, where current is not the task that scheduled
them.

The walk takes prog_idr_lock with BH disabled, which is unsafe in NMI,
so the kfuncs are registered for syscall programs only. KF_SLEEPABLE
keeps them out of regions a program opens with bpf_local_irq_save() or
bpf_preempt_disable(), and out of bpf_timer callbacks.

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 kernel/bpf/prog_iter.c | 94 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/prog_iter.c b/kernel/bpf/prog_iter.c
index 85d8fcb56fb7..0ee8da60b0fb 100644
--- a/kernel/bpf/prog_iter.c
+++ b/kernel/bpf/prog_iter.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2020 Facebook */
 #include <linux/bpf.h>
+#include <linux/btf.h>
+#include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/filter.h>
 #include <linux/kernel.h>
@@ -97,10 +99,100 @@ static struct bpf_iter_reg bpf_prog_reg_info = {
 	.seq_info		= &bpf_prog_seq_info,
 };
 
+struct bpf_iter_bpf_prog {
+	__u64 __opaque[2];
+} __aligned(8);
+
+struct bpf_iter_bpf_prog_kern {
+	struct bpf_prog *prog;
+	u32 id;
+	bool done;
+} __aligned(8);
+
+__bpf_kfunc_start_defs();
+
+/**
+ * bpf_iter_bpf_prog_new() - Initialize an iterator over all loaded BPF programs
+ * @it: The new bpf_iter_bpf_prog to be created
+ *
+ * Programs are returned in ID order. Each one is held by a reference until
+ * the next call or bpf_iter_bpf_prog_destroy(), so the caller can sleep,
+ * for example in bpf_sys_bpf(), while it looks at one.
+ *
+ * Return: 0 on success, -EPERM if the caller lacks CAP_SYS_ADMIN or runs in
+ * an async callback. On failure, the walk is empty.
+ */
+__bpf_kfunc int bpf_iter_bpf_prog_new(struct bpf_iter_bpf_prog *it)
+{
+	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
+
+	BUILD_BUG_ON(sizeof(*kit) > sizeof(*it));
+	BUILD_BUG_ON(__alignof__(*kit) != __alignof__(*it));
+
+	kit->prog = NULL;
+	kit->id = 0;
+	kit->done = bpf_in_async_cb() || !capable(CAP_SYS_ADMIN);
+	return kit->done ? -EPERM : 0;
+}
+
+__bpf_kfunc struct bpf_prog *bpf_iter_bpf_prog_next(struct bpf_iter_bpf_prog *it)
+{
+	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
+
+	if (kit->prog) {
+		bpf_prog_put(kit->prog);
+		kit->prog = NULL;
+	}
+	if (kit->done)
+		return NULL;
+
+	kit->prog = bpf_prog_get_curr_or_next(&kit->id);
+	if (!kit->prog) {
+		kit->done = true;
+		return NULL;
+	}
+	kit->id++;
+	return kit->prog;
+}
+
+__bpf_kfunc void bpf_iter_bpf_prog_destroy(struct bpf_iter_bpf_prog *it)
+{
+	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
+
+	if (kit->prog)
+		bpf_prog_put(kit->prog);
+	kit->prog = NULL;
+	kit->done = true;
+}
+
+__bpf_kfunc_end_defs();
+
+/*
+ * The IDR walk takes a BH-disabling spinlock, so these are for syscall
+ * programs only, which run in process context. KF_SLEEPABLE keeps them out
+ * of IRQ-, preempt- or BH-disabled regions and bpf_timer callbacks.
+ * bpf_iter_bpf_prog_new() refuses all async callbacks, since current there
+ * is not the task that scheduled them.
+ */
+BTF_KFUNCS_START(bpf_prog_iter_kfunc_ids)
+BTF_ID_FLAGS(func, bpf_iter_bpf_prog_new, KF_ITER_NEW | KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_iter_bpf_prog_next, KF_ITER_NEXT | KF_RET_NULL | KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_iter_bpf_prog_destroy, KF_ITER_DESTROY | KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_prog_iter_kfunc_ids)
+
+static const struct btf_kfunc_id_set bpf_prog_iter_kfunc_set = {
+	.owner	= THIS_MODULE,
+	.set	= &bpf_prog_iter_kfunc_ids,
+};
+
 static int __init bpf_prog_iter_init(void)
 {
+	int err;
+
 	bpf_prog_reg_info.ctx_arg_info[0].btf_id = *btf_bpf_prog_id;
-	return bpf_iter_reg_target(&bpf_prog_reg_info);
+	err = bpf_iter_reg_target(&bpf_prog_reg_info);
+	return err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+						&bpf_prog_iter_kfunc_set);
 }
 
 late_initcall(bpf_prog_iter_init);
-- 
2.43.0

