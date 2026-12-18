Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585463;
	b=l+xNSiprSbTye93vygu5eP4OkcaezgocPjNQtpActhFyYs+lhCoDdKruPEj1KTW86FjW
	 lHP39Z5LvlJXBGDui6uR0sfkYiZDgDwXh/10zKTlR8qIxkRCAVSGB9/ooeHWRDWF1y12N
	 U5ZEgmktATmTGIXjd1UzKm4Vtc+c+2aqJO6tOCJB0NTli0aUwXetAgOtqZ9IHb7F9lK52
	 NnNmlJQ0WicdNf8NhDekMsglCwhWiOLBZSZT4xJncirvCj3so2YVZ5aZagIlr4rJvCeI1
	 aR4ercQWYctHwpZl6PR5PpqWnZZNzX0hjjLP+DTQ1tbKoOSfrCuDNr+KUgBrjeS2IAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585463;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=j7fra0MPf7bP/GGR+RYtez32F3C4vF7dUSvIeZm1Lk0=;
	b=Rqhr64ousSXM/tqfdZaPscdA6Iea+HXszHwLvkA+0oQ1jfVPPbiIBSzb20onXnB9Rfts
	 xSE56mu9nbDURaX6DnC08OgSxwL+uIp7KtEfGd+tjydwb0RyjclOzB89xFkW36/MFOlbH
	 kAoV0e/XI/yBBIRxAZe8JRgSl0hZnyKjEcwbCB1wHSwQXPwmpLE/idvLlir38gZJZT4+p
	 qsmgXC5uKh3XgAfh8V3tq0FgMTwcZoBqnbde0W5NRPmzy7WI8Hnqi13WGIG2mW22VJTRa
	 X6Xt3loF8/XfSR2feAy3PrQUCTGqnaElBM0K6NW/VEe5s6nZYj19xCnZrGbDyQDMjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FeRy9djr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052BB606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FeRy9djr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j7fra0MPf7bP/GGR+RYtez32F3C4vF7dUSvIeZm1Lk0=;
	b=FeRy9djrtonPm8X/I5tPj/iTJOse5ZDVvmQRxPPpTlNPnT0d91iD16MsJzCtv6aau+fJGF
	B/vCEzFdtKXGJxvjFCHdKOW0sJe+SbtkXkt1E+VddPDhT1NC68BJG9gI/PPpagGIgaUS00
	RUcCvTYRnWvobaZmDIocXhs6KQ09gl8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-Rd0GS9DaPaeqRA1wNlAdNw-1; Fri,
 18 Dec 2026 09:17:38 +0000
X-MC-Unique: Rd0GS9DaPaeqRA1wNlAdNw-1
X-Mimecast-MFC-AGG-ID: Rd0GS9DaPaeqRA1wNlAdNw_1797585455
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 662671800476;
	Fri, 18 Dec 2026 09:17:33 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B0E6218001FD;
	Fri, 18 Dec 2026 09:17:25 +0000 (UTC)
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
Subject: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation
Date: Fri, 18 Dec 2026 10:17:08 +0100
Message-ID: <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com>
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

When the BPF JIT-spraying mitigation introduced by commit 96cce16e26dd
("bpf: Support for hardening against JIT spraying") is armed, keep
unprivileged classic BPF programs in separate packs.

This has 2 consequences:
- The amount of IBPB flushes decreases since we now only flush for
  *unprivileged* cBPF allocations, which is the actual attack surface.
- A subsequent patch will limit the flushes to CPUs that actually ran an
  unprivileged cBPF program since the last flush. The pack separation
  introduced here will keep the mitigation sound in such case.

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 kernel/bpf/core.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index dc000a6e137f..2a35b34d0adc 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1218,6 +1218,7 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
+	bool unpriv_cbpf; /* Pack used for unprivileged cBPF only */
 	/* Chunks that were in use since the last predictor flush */
 	unsigned long *dirty_map;
 	unsigned long bitmap[];
@@ -1303,16 +1304,17 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
-	bool need_clean;
+	bool unpriv_cbpf;
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
 	struct bpf_prog_pack *pack, *p;
 	bool flush = false;
 	unsigned long pos;
 	void *ptr = NULL;
 
-	/* Flush only for cBPF as it may contain a crafted gadget */
-	need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
-	if (need_clean)
+	/* Flush only for unprivileged cBPF as it may contain a crafted gadget */
+	unpriv_cbpf = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled) &&
+		      !capable_noaudit(CAP_SYS_ADMIN);
+	if (unpriv_cbpf)
 		mutex_lock(&pack_flush_mutex);
 
 	mutex_lock(&pack_mutex);
@@ -1323,7 +1325,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		 * safe because cBPF programs (the unprivileged attack surface)
 		 * are bounded well below a pack size.
 		 */
-		if (need_clean)
+		if (unpriv_cbpf)
 			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
 		size = round_up(size, PAGE_SIZE);
 		ptr = bpf_jit_alloc_exec(size);
@@ -1342,9 +1344,11 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		goto out;
 	}
 
-	if (need_clean) {
+	if (unpriv_cbpf) {
 		/* Prefer a clean area over a flush */
 		list_for_each_entry(pack, &pack_list, list) {
+			if (!pack->unpriv_cbpf)
+				continue;
 			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT, 0,
 							 nbits, 0);
 			if (pos < BPF_PROG_CHUNK_COUNT)
@@ -1353,6 +1357,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	}
 
 	list_for_each_entry(pack, &pack_list, list) {
+		if (pack->unpriv_cbpf != unpriv_cbpf)
+			continue;
 		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
 		if (pos < BPF_PROG_CHUNK_COUNT)
 			goto found_free_area;
@@ -1363,9 +1369,11 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		goto out;
 
 	pos = 0;
+	if (unpriv_cbpf)
+		pack->unpriv_cbpf = true;
 
 found_free_area:
-	if (need_clean) {
+	if (unpriv_cbpf) {
 		/*
 		 * The flush below covers all chunks that are free now. Chunks in
 		 * use stay dirty, the rest become clean.
@@ -1386,7 +1394,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	if (flush)
 		static_call_cond(bpf_arch_pred_flush)();
 
-	if (need_clean)
+	if (unpriv_cbpf)
 		mutex_unlock(&pack_flush_mutex);
 
 	return ptr;
-- 
2.56.1

