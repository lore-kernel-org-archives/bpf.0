Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812352;
	b=YZurHbtGmzGhAxaoGj71iT2FZnAW4B4x30FQ5va9szUB83GOg2ToW3ww0O0aLnfUkw1F
	 gfV+D4o8fCoZBxvGGOU2djxwqfYUTR9fx0gt92AOmyR6EAmpoufk9nrlXU5gYr82/4RUH
	 7Z1q8uXM5Bfmfao2GOCWzGMY3uHCufFupWrxJYOj7x03LAqbV5JHBL2y6dTUp5+Vnl/EC
	 IHVi4G1EOvYyNq097paxcUnSf1FDu0egzw4+C78eGpTUR5tkivFHOyGtik04YRQmK8SJQ
	 yzmAR6VsvZWr4n0ZVLJmGNA6iU019h0rqkZG7rWDURQMP+5RCFPZHFu+OzzrkuJeMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812352;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=NRfFmH8i2h9bMumrHiRj/3Y0hG65ruRipH3D3Lsnzkk=;
	b=yaIyyx3nfpqsj2LNufCjXEr0ub1zqcL30OeD5UIKRN4egyUSsV8w6Z6f1zrwdr/4iPNi
	 wvfpJIX0a0vwYprMPtVEg/IkbmUaiAfpRfA7YFcTdD0CGm1DuWg9kg0ZjjtKz+34r7NJk
	 PylsHNEOePjLl7fX+FJ9kh5nEutpJ6EoYhpyeNnQ4ki1RS486LrLSh40YIpo1P4y8kt0W
	 Ve0D7NQx8wX4d2KvBILKC1biIRgTptrEEQsJfHV5JQj1JqlADeSi0qn/GwQfGMgZUlo4o
	 3wQ0B++Ln+f1t0sZK5dcQQj8ebSfJB30T/ffGC4XfjQNz6buHfvFOgOsGFBdhkeo/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=gYWlzSzq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jGTH+WEs;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE20606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=gYWlzSzq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jGTH+WEs
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2B81F7A0172
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:32:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 05:32:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796812351; x=
	1796898751; bh=NRfFmH8i2h9bMumrHiRj/3Y0hG65ruRipH3D3Lsnzkk=; b=g
	YWlzSzqP+dacfLq2N3rtxY4OYXR8K0QDBEuMwvNw2zicz6Pg99YfbGpAJhp84WKy
	9vfvDn7RWbn0YkIzLj7m6NZAn/03/Z10pP/k2ClLlFW8s+Ld2h+MhM46utAC3TAy
	ToOrmFFCdFKPH/ydDc8F2/gMnmV8V6eAwp4FUJSxQAa0t9g26al0ZS0sNxQsGLaF
	UWguGWamiOuRZBoBIX8zbdgt7VViNPjZQl5Lb6vgOvGD9ZraB9qgLALsoT+5CVbr
	6WZIbe9m6gnMztWpZOekXUN6THasoZH3zulzVCsYR3PWbZgM2kcfNTCx6q0BuELU
	GjT4mLYk+Z/8z/Im+xfyw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796812351; x=1796898751; bh=N
	RfFmH8i2h9bMumrHiRj/3Y0hG65ruRipH3D3Lsnzkk=; b=jGTH+WEsBV+MWGAYd
	UYyN2QZG409xG1qCT5qeOEKshWYuMoA/BiravksI1YVSWx8TgjwDDY/AMRjuoaeS
	3FOJkQEo2lWKeSxNB4Xla/0K9uPiaU7I+qqvAZ+uuq7flD/5ny2i9fZQCwBONlUy
	JK6sWf5/o5lom/2WlmCgpYvyFvFppDPU+g/nwTX3DjIJ7hKS3PW+gj2BoqbauYlh
	BRHnTKUI5VPQo9cmu+XpTgVYB/d4175JTkG/poMD4qTTD5QCCw3CGAq5bjNCz5cl
	w9L0AFVRvWp3yVR4KcdfXPSMSYwhWHAjh6SK5ofFwlZ/zaUs5iSzMi5cKG2JEop9
	L7v3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796812351; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cyvhmdoIi8i2JMu6Q6CEOkgvuxLZV080neXst0qUs4az5il
	0raaCms8rUQ7eQpXI2vMlYVZvqK0pnJLJTbafPNLhVTFcHBXWKohinl6a3VYMF7j
	sHDbIGayv/OfwfJU5B8YiWVarA+CorIsxV1pDq9WrEnECeWEdWdps1+ZkfkE0M+v
	s0t8/JjgSRpuhCYPnifKiwk6yiy+dfvoicgFtXziUzwwN141ZZaHMOM6aM6mlWQZ
	LXY9NnpsmdsS/qpdVstx1EjC5ClrEQP1dIKCcSiYkEcYfLu7YZMtnyp0Fcv4UzXh
	RgmpDQ3hS0B1XEUtVz5cEs7DWemopnIZkR3TD1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AOi8QzYOyMDlvxsuW6HteV5R6fl891aJVFfr7adblB8=:yz9fC7T3VfT5QGczBhal/PmCdGIYxgG33llO8k3uhDM=;
X-ME-Sender: <xms:Pi4Za5tyJTTF6sSB-9bO4FLBqc08Rfte4n_K_HC7n4Yx1XGjAfENdQ>
    <xme:Pi4Za-R4_qYu_DXMQ53SxKhQrgloiGJ5XRUjt_Fup5ispl4JQYUlHgw3oUZIa6-Jr
    1Ts2yAJ1TtiRsAwsfhK2ykivQijIv3XgOqgmNybnBPedrThiJNWF9I>
X-ME-Received: <xmr:Pi4Za4KKd61QV1AVtyE2d2tJXzHwsVpWvpHfWcZFbr-2aryOOtX0baEgiQsgV2289uQXRqRRj9o>
X-ME-Proxy-Cause: dmFkZTGa2nbwS0CCGak45TaqnW4AbcGQsH4B8MSRoF/v8hQOjzvuwOBVbhLEEhWx1NPIOc
    NXdIPDgc+eRA+tUSIpO0OtnEZqzFwEzgZ8+Ur92dEG618wD+JzGWQOJdy0caWtBiG0skee
    UrqYrWMWh2lHpQLcFn6stsWlcJqX5BiSPNKbFDT6ci3/BGMTEUX+uxdnMfeABzsGijKuAU
    AxEkWCYEy6paqI+Q/LCx4e+BWhQV72n8L1/rxksB/haX85NpSHI9c14XSmFSFsfZGzQdaK
    wUJI2IC4rSe7hD5Nuim63DfaY84VTCO6jpuAW0ulNJV6nUBvHW7/4Si/EshYRPWWyqkSlf
    PU0akmg5qEsoE47QMsFQKSp9+sxsi8Q2RQZeoVodWyMLe8bStpaCsGkRBvvHG7zgZwUHnH
    KfxGWsdkbKEXo/7X312EFBn2MSKbMT/RGzWtApsngYZj8ckMvO9Gd+S/ShRLljXYAkj7oo
    rnJMbOjuU6qR9XZk693PDNu4HN68cQq3lFOzmB3vG0NT0izLBVcdluKRk8HwT6aMltVb6q
    RrdW9zd2h3aeLRsyiSsVktVD9hXH0tn+OJlQN/SOTj1oMuAM/Y2c3cf6O6z3x5S30ZlUNE
    dd1D3gOQt8uamh0ZG2uvfE/3yogw4VBLQysx0wLNofqLn8gdH2rQR+ksESBg
X-ME-Proxy: <xmx:Pi4Za5sC3eD-xmCFYGBnmTrIOpwaJaQZMnKC7iC2rmvA5yhWrStw_A>
    <xmx:Pi4Za3_032UPSbBrIvSc291xXsG0l476mMm2gZi0X0_c_fxQ10577g>
    <xmx:Pi4Za70FGEhogbWBFo999pId2MqTwaMLAUDtbTIvnErzyJyLE7zViQ>
    <xmx:Pi4Za0hNN0HXOUTAa4OrJqUehdyA98vF9L-_7_biWTtateG2dcVFLg>
    <xmx:Py4ZazScacIxlakuFJGfEAeGrVGo1bmW4Z-1FvjClG1JlLzdXIHXX8vw>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 05:32:28 -0500 (EST)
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
	Martynas Pumputis <martynas@pumputis.org>
Subject: [PATCH bpf-next 3/4] bpf: Add open-coded iterator over BPF progs
Date: Wed,  9 Dec 2026 11:31:32 +0100
Message-ID: <20261209103133.599935-4-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209103133.599935-1-martynas@pumputis.org>
References: <20261209103133.599935-1-martynas@pumputis.org>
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

