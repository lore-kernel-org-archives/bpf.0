Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992507;
	b=Vmx6UXVnRn+skAfysXvAzSgS35EQPax18KRvNMnle6fam6qmlZhYyJuDcS+I+qWQSfw9
	 F/29vpqlHrVFVbPXkgFdGqpY/SZWs4IdlWVEVYCgUyRCjtXkjYeamfhj/Srhl0AktyebN
	 VFQKOdaI0c8TxnV0VGQJTuEMZu/0Xpdx3pDCo7bYlQyqeTWydiq999+WrZ/TJHquWnyM/
	 BJzXCt+V5GPPHjH3HP/3fZ9SeD8XUeTlJKit792VFMSDP/gy3ncEwaVbVi8W5arJZFI2z
	 e+WvjLqX35TML3ucYcxfv2e2dU2R5O1lADaM9jnrwRljMX8xZML/EUxP3R4TEH6cegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a1KzNsqe+TPx0lI38Ib4MpkolDeyzIA+mN0bPZ8gAa0=;
	b=FcnmTZGGhAYBjtvQoyHTItIjw2XJeNpKi925s4djKCaCTO8qpYVlOM8y/jiVmB6kPHCF
	 GHaz3YT8cfKX9aeIMmCQdvYzBO76AoxP6EHOZLtJpQVY1EaDmcCUBMKCLWilCFMHhSiS0
	 5dVfBbYP7rg7EoaoHwh3wpgWYQVZVc3XoIqv9PUIhRxesW0IUEv5GbPviw51DcjUfppmD
	 m5mx6Bw836P8P7ds81rPlhISlXeWLjP3A12GgFNJAInG4J8/DujdgcqoaYrVyHpbIpGE6
	 RrAd7T5JuKGj9AE0nx/imUdnxDXe0bql+dbYZ88TM7uAIn5NBAkQQ7MzE07UtyH8JYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=g0jQkYw0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E8606A6A3
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01E8606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=g0jQkYw0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so7463785e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992505; x=1797597305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1KzNsqe+TPx0lI38Ib4MpkolDeyzIA+mN0bPZ8gAa0=;
        b=g0jQkYw0+y1sRCCXaU6cfcJFsGN+L/7zIbtPP5U+SXBf7vHxI7s69DcpVFCodaqpDi
         ZHOitm5JMzG5agG70TeqUQ6Dqs+cnbLGEqH5JcKefLewUsT/EH/XL4eMXq0i35j/WpIS
         JKEffPZS5ZoiFlrdVA/rhRxxoH7aKFN643+sw8bVaqGrForFdRu3Yhx/0CAlKhwY0aca
         e88PFAzmDA0a9ILLOxb+/NyeC0QbEY1So4UM1hpRKtqsQ6l4wzTbXP4iWTiB6QsjkCLg
         56EXuIzV8eBeNotD9NKRObXri/NncKpBhfHtNMq9U61GK/wit+HWJTy0WCi0GxWFzSAr
         UG8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992505; x=1797597305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1KzNsqe+TPx0lI38Ib4MpkolDeyzIA+mN0bPZ8gAa0=;
        b=dfBUHVDtte9SxHDO1LD0qArOA+GFb7jdnu/LmPmi62nH3DSmACmTXDHE0l8rEFJTeG
         S9IN/8xLeFrlLj9XDVjJoFUAAyUr9rfeJgyL042IPbR7SPpIcyOD8x1otykd0vknaw+w
         6hzjryAGUenGcSDEcoltU1zNKv3CbpPYSV7NrsF7gBi56e4OBa6R2VsUQYZ60XU9rxu8
         m/WrLApjl2GhVpr6rYQAXMz+y3tV0GVSSA9wd1AfmEk338NTIFVqNQw5jQvQzEZwppxO
         Ky8tOhbpfMRxT0pDF9GXM7S1KgmtBKl+safAEZys+IYgvceXROtKW8gJkarb9asvLAcy
         iLuw==
X-Gm-Message-State: APuU4Z984CbGNDZWbIbEsJn25bdQOOmr/Octiblm3BMEDXsbbAtvUKfW
	N5hc3hYUi64vmKWf2GYa49E73EUH6imEoxBdWDTQ21+4R+ZRzddqmG4FAqb3ZhT52il4oENEdsK
	bFLHmI/c=
X-Gm-Gg: AZFdTZdmr8NmIJwsoJwM+AyTVUWdKJmKlH7tBe5XCTPYseP4KZKlS3okd4IRJoRzQ3v
	HolqscAscKJfpJT9WuDmRLRtLWIPzCNn8K7Fhk7NGN6h2eTum2vEXShEw1GyWNogeTayPi8jPL9
	QU/uLRqEreuEIRcM+dNTKXHVypdVWiit88TUI6z78Cy7kCFmKywzKDnGT2yexEtH2/XRw3i/Pzg
	9TDxBRrCV/0+T97I/39/2S9yGVTUJrdsd/vu2BlpjhBCXvsHc//bkd2TnUb3lAYVM7+T3M+Fwwi
	LrtCg6eJBYRx/NGemf5w4f+vqBiVPg7QbawJ3pWyA9nI7Lt78lMsFx9WSwxthsrHmq663oK0tV9
	vHnWI2oaztxYD8324I3mrLsQOukK6JWFKYcIsG1Xh3BJbA+8dolTVxpRadQn1nb2tUWl+euWDfG
	QsmvYXbUXpIYwQVbICRFVPGohdsC4r1xFDkWknnMhwZ9vymTDJHdt41yM1MHiFBXJ6Eg+JLnjqn
	n9gPEsG5ZXj55+6HH4R7sYFTYyuUGHwET2NZ8qqW7ScrORP6L3I1tnYoN3T0zSAWc9E6WWOhUqm
	j641vUwsfCG1NKwg4FR2NqwiMWbyaxPgS4alQ4D51xJiHrv1RFU=
X-Received: by 2002:a05:600c:674f:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc27a11910mr51541455e9.19.1796992504931;
        Fri, 11 Dec 2026 04:35:04 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341e7a13bsm5053830f8f.23.2026.12.11.04.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:04 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 05/15] bpf: generate direct-call images for mprog chains
Date: Fri, 11 Dec 2026 14:30:34 +0200
Message-ID: <20261211123044.4037985-6-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Add bpf_mprog_compile(), which builds a JITed image that calls the
members of an mprog chain directly. A member returning opts->next
continues the chain, after an optional call to opts->on_next. Any other
verdict is returned, and opts->end if every member continues. The
values differ per hook: XDP continues on XDP_NEXT, discards a pending
redirect between members, and ends with XDP_PASS, or with XDP_NEXT when
a legacy program runs last so that its verdict passes through. tcx and
netkit continue on and end with TCX_NEXT and NETKIT_NEXT, and refresh
the skb data pointers between members.

The image is a kernel-built eBPF program marked jit_required, so it is
never verified or interpreted. It keeps the context in R6, calls each
member with the resolved BPF_CALL form used for helpers, which the JIT
lowers to a direct call, and compares verdicts with BPF_JMP32_IMM so
negative values such as TCX_NEXT match. This needs JITed members and
an opts->on_next within s32 of __bpf_call_base, and a JIT that reports
bpf_jit_supports_prog_calls(). Otherwise NULL is returned and the
caller runs the members itself.

The image has no ID. It is registered in kallsyms as "bpf_mprog" with
its real size reported to perf, and starts with one reference so a
caller can register it in a BPF dispatcher. Building it may sleep. It
holds no member references, so the caller keeps the members alive while
the image can run, rebuilds it when a member changes, and unpublishes
it before bpf_mprog_image_free() frees it after an RCU grace period.

XDP is the first user. TCX and netkit will follow.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - With FineIBT the preamble before image->bpf_func is outside the
   bpf_mprog ksym range. Pre-existing for every BPF program:
   bpf_prog_ksym_set_addr() also starts at prog->bpf_func.

 include/linux/bpf_mprog.h | 23 +++++++++++
 kernel/bpf/mprog.c        | 86 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 109 insertions(+)

diff --git a/include/linux/bpf_mprog.h b/include/linux/bpf_mprog.h
index 2e180a43c8a0..4c774c8508ee 100644
--- a/include/linux/bpf_mprog.h
+++ b/include/linux/bpf_mprog.h
@@ -160,6 +160,12 @@ struct bpf_tuple {
 	struct bpf_link *link;
 };
 
+struct bpf_mprog_jit_opts {
+	void (*on_next)(void);
+	u32 next;
+	u32 end;
+};
+
 static inline struct bpf_mprog_entry *
 bpf_mprog_peer(const struct bpf_mprog_entry *entry)
 {
@@ -348,6 +354,23 @@ int bpf_mprog_detach(struct bpf_mprog_entry *entry,
 int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		    struct bpf_mprog_entry *entry);
 
+#ifdef CONFIG_BPF_JIT
+struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
+				   const struct bpf_mprog_jit_opts *opts);
+void bpf_mprog_image_free(struct bpf_prog *image);
+#else
+static inline struct bpf_prog *
+bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
+		  const struct bpf_mprog_jit_opts *opts)
+{
+	return NULL;
+}
+
+static inline void bpf_mprog_image_free(struct bpf_prog *image)
+{
+}
+#endif
+
 static inline bool bpf_mprog_supported(enum bpf_prog_type type)
 {
 	switch (type) {
diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
index 1394168062e8..b756931a00c8 100644
--- a/kernel/bpf/mprog.c
+++ b/kernel/bpf/mprog.c
@@ -3,6 +3,9 @@
 
 #include <linux/bpf.h>
 #include <linux/bpf_mprog.h>
+#include <linux/filter.h>
+#include <linux/overflow.h>
+#include <linux/perf_event.h>
 
 static int bpf_mprog_link(struct bpf_tuple *tuple,
 			  u32 id_or_fd, u32 flags,
@@ -450,3 +453,86 @@ int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 	}
 	return ret;
 }
+
+#ifdef CONFIG_BPF_JIT
+static bool bpf_mprog_resolved_call(const void *func)
+{
+	long offset = BPF_CALL_IMM(func);
+
+	return offset && !overflows_type(offset, s32);
+}
+
+struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
+				   const struct bpf_mprog_jit_opts *opts)
+{
+	u32 i, len, per_prog = opts->on_next ? 4 : 3;
+	struct bpf_prog *image;
+	struct bpf_insn *insn;
+	int err;
+
+	if (!bpf_jit_supports_prog_calls() || !ebpf_jit_enabled() || !count ||
+	    count > BPF_MPROG_MAX)
+		return NULL;
+	if (opts->on_next && !bpf_mprog_resolved_call(opts->on_next))
+		return NULL;
+	for (i = 0; i < count; i++) {
+		if (!progs[i]->jited ||
+		    !bpf_mprog_resolved_call(progs[i]->bpf_func))
+			return NULL;
+	}
+
+	len = count * per_prog + 3;
+	image = bpf_prog_alloc_no_stats(bpf_prog_size(len), 0);
+	if (!image)
+		return NULL;
+
+	atomic64_set(&image->aux->refcnt, 1);
+	image->type = progs[0]->type;
+	image->jit_required = true;
+	insn = image->insnsi;
+	*insn++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
+	for (i = 0; i < count; i++) {
+		*insn++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
+		*insn++ = BPF_EMIT_CALL(progs[i]->bpf_func);
+		*insn = BPF_JMP32_IMM(BPF_JNE, BPF_REG_0, opts->next,
+				      len - 2 - (insn - image->insnsi));
+		insn++;
+		if (opts->on_next)
+			*insn++ = BPF_EMIT_CALL(opts->on_next);
+	}
+	*insn++ = BPF_MOV32_IMM(BPF_REG_0, opts->end);
+	*insn++ = BPF_EXIT_INSN();
+	image->len = len;
+
+	image = bpf_prog_select_runtime(image, &err);
+	if (err) {
+		bpf_prog_free(image);
+		return NULL;
+	}
+
+	strscpy(image->aux->ksym.name, "bpf_mprog");
+	bpf_image_ksym_init(image->bpf_func, image->jited_len,
+			    &image->aux->ksym);
+	bpf_ksym_add(&image->aux->ksym);
+	perf_event_ksymbol(PERF_RECORD_KSYMBOL_TYPE_BPF,
+			   (unsigned long)image->bpf_func, image->jited_len,
+			   false, image->aux->ksym.name);
+	return image;
+}
+
+static void bpf_mprog_image_free_rcu(struct rcu_head *rcu)
+{
+	struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
+
+	bpf_prog_free(aux->prog);
+}
+
+void bpf_mprog_image_free(struct bpf_prog *image)
+{
+	bpf_ksym_del(&image->aux->ksym);
+	perf_event_ksymbol(PERF_RECORD_KSYMBOL_TYPE_BPF,
+			   (unsigned long)image->bpf_func, image->jited_len,
+			   true, image->aux->ksym.name);
+	call_rcu(&image->aux->rcu, bpf_mprog_image_free_rcu);
+}
+#endif
-- 
2.47.3

