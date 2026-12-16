Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385309;
	b=gMYR6jnD1zcAQgeZRUnUkzswPUGDCF7ouycXHR9BkJFELhXGRRui1x/Ox9Xb2ONGt+MQ
	 vd8ThtBL3jONc6p7q66MDk2qA2c1skEz/y8tW5JZc/h4wlyMmBCG6x5tQ4fPe5xnMWuWN
	 57weFfYneuo/IEA+Un8XDFZ9F//795gvTRzb5tK2M8ehF8lp1UYIqsHNEDR39c+/bnfUI
	 8fKDJGgzymd54KvzherNwzypYKT9yGlGtw2nbAJgKsEVkVsps602bFPaGAvE7Swsu0r86
	 bKspad+Ad9z6tpO61/Oi+UjL8KkHwisdaXyRR0yEv9J+wVpWN/fuanFzep57jsf0N3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385309;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PTPf12C9D87VdGM8/8MBeuVxfwcUWSAKWL20HF27TMI=;
	b=QAH6l74aU4Oz15nP3+i8rsW08U6geTzJIxmr5FPNBhyRRWgUxAxuZMlZbs2Rn/bj7WsC
	 RxWidwPt3b6ej0FODegz+6XLRk0x3bHpeqAvlhMzB4y/PmOce6ADOLiZvMrIKCovzvTLE
	 1W+HpjoNJo5tK2JLQAL8+ja95nrhf8FiTpAFGhG9LPwbGkMDhfnxFFERaKePtMiylgIZk
	 m1rMXO5sMNDy281g1zJxJnmxY+CqaaziGbuJjqQ+nSw97JK3JMGeXnHLFPhvcU3QrtxQw
	 3CtxE8FdYa4CrB8d8fFLuuWcPDb04OK/NDgS27rTwnajC0ygsEP3UjPgPoo9zNT4iEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A9B606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94958650b09so138060085a.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:41:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385307; x=1797990107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTPf12C9D87VdGM8/8MBeuVxfwcUWSAKWL20HF27TMI=;
        b=GNLQbW4vwJUuqHcOl5vE2PzfoU0utYXzOEq6cnl9jusO3XFYTkW7avdwYE/IyaS4Dr
         R70dEfdvOwh2eo59KF0DWOZ/O3v8O7WgQwRS6rQLLkH8tdTlPXo569di90tEwB+dxoW0
         EJjGjA+Hzk7xbheC0JHLgZsFMFqELVvr4jG14/Pq6lwhvTPnNqc/zzkbOxNPoZoaRVXT
         Z98U8SuByF9tubyTb2smTEMedr3zLg0HOmdaRB0oh7H0H0O+JJZDNwDdil+9Gq0SFD1v
         S6NwIQvJ/ObRIRGMOXYOxkiwnpVH9xqcLlAZZ4cIRJEZw4QghppNAW3/m5kBdp8k7yAz
         IIiw==
X-Forwarded-Encrypted: i=1; AL+hErH9+1w3YKjE07x/+RGSXLZ31jUc424f/65AseTW17XMublN1ZNIsYivlnkia8KJutiKeMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIG6HTTS35RQuZXP51dvFQzmqYdJO1VxoZV/l/y8NKkKzRtt9y
	S5W4iTcm+pSzNpQA059JHvdXU31wZ8CAkqhoi24dUh82pUVLX29fpjFE
X-Gm-Gg: AZFdTZf+Q7SieYO9iOGXMd7S7v/vrQvJTHS7giYnx4jA3t9dezAeMeV6gBd3ErFWft4
	s1OOu5beckgY715jqGA6o9Pr1u2UO604lP6jMVdcBqpLYy3502B0KBLmBn5AZinQgPAQYHiqf8/
	Xv2KtGNZO6Ye56s3YgzjOFebMUKlzC71c+h/xH8YJhdvau35yWN4eR7x22qRn7CQfAnqwlv0a5w
	R+70q1+5GcGG+Loms6bWtM8/DWfaeYqWVZON5xgxfzHGgw/d41DEyihSDC8ITnyqAv/L1hw6DYO
	LiAUru//VfH2DWuIek08e7dbOF9gv8g1Qbxf/wh1V+4B8nFkRmW7QqZ1y/KwEvBv+6a+F9/EMVR
	Lnp5zszgh4wgQyfxCFPP+rEny0Bs27+OisyYtZymc3gzCQoT/71Ttj3pUrA+Ciis1IYiJLo+VnQ
	Amxgsxmt8863klhJHzDSTNVJA1Ja5JEfMAhokYEbe90OYafvKXBEhtwlQpxFYj+axASJDS/p6Ui
	xNUMnUv4UUFRkwcdbHlXTGSsHfZEDvTPeD2NUsPWKoE2+5MT/S0gUGkCkkA8cXr943wbE7OXTax
	yVbScGppSKbLkok7xOMu+6d9wljVxBL3jFbuTXWKW5YdSHUi4TwUthiM02aI1/WegVdtsyyov6g
	mC1h5AGjmF65Eg9bLH4wn+P9lw+OqACXVEDa5ae3lYsm5WBRkUiw5fI7BcaGyqzqxgENiP8yniQ
	==
X-Received: by 2002:a05:620a:1729:b0:94c:8daf:e8c with SMTP id af79cd13be357-94d47cfb5a6mr243166185a.34.1797385307144;
        Tue, 15 Dec 2026 17:41:47 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm75654385a.33.2026.12.15.17.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:46 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:08 -0500
Subject: [PATCH bpf-next v4 1/5] bpf: user_ringbuf: Handle position wrap
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-1-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2799; i=tamird@kernel.org;
 h=from:subject:message-id; bh=lHLIpEvgO6Rx56Ol0h7bjxFS7T3zyWEm/k08L58h0lQ=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/yNtSKZDLLe1d8//vPbrw8axTq/Nq1x2X5mvlgGG
 3/CpRNtHRNZGMS4GCzFFFkSRQ/tTU+9vUc2891xmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHQMeYgYtTAKb64E9Ghs+H2Nf2fy8rrp735lXylITr6ZHNjo1hVxzt1i53mvFA6TLD/7K9xwL
 T0jw+FvSp8vRoXf2oPp1RtNbB7sVx8SU8k5658wMA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

User ring buffer positions are unsigned long counters, but
__bpf_user_ringbuf_peek() widens them to u64 before comparing and
subtracting them. On 32-bit systems, producer_pos wrapping below
consumer_pos therefore appears to move backwards and permanently stalls
the ring.

Keep the positions word-sized and derive the available data with
word-sized subtraction so the arithmetic wraps with the counters. Treat
a zero span as empty and reuse the distance for the advertised-window
check. Validate sample sizes before rejecting a window larger than the
ring, preserving the documented -E2BIG result for oversized samples.

Fixes: 205715673844 ("bpf: Add bpf_user_ringbuf_drain() helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260614020552.022A11F000E9@smtp.kernel.org/
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 kernel/bpf/ringbuf.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index f3c16a464c71..ebd8516dd082 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -748,9 +748,9 @@ const struct bpf_func_proto bpf_ringbuf_discard_dynptr_proto = {
 
 static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *size)
 {
+	unsigned long avail, cons_pos, prod_pos;
 	int err;
 	u32 hdr_len, sample_len, total_len, flags, *hdr;
-	u64 cons_pos, prod_pos;
 
 	/* Synchronizes with smp_store_release() in user-space producer. */
 	prod_pos = smp_load_acquire(&rb->producer_pos);
@@ -759,7 +759,8 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 
 	/* Synchronizes with smp_store_release() in __bpf_user_ringbuf_sample_release() */
 	cons_pos = smp_load_acquire(&rb->consumer_pos);
-	if (cons_pos >= prod_pos)
+	avail = prod_pos - cons_pos;
+	if (!avail)
 		return -ENODATA;
 
 	hdr = (u32 *)((uintptr_t)rb->data + (uintptr_t)(cons_pos & rb->mask));
@@ -770,7 +771,7 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 	total_len = round_up(sample_len + BPF_RINGBUF_HDR_SZ, 8);
 
 	/* The sample must fit within the region advertised by the producer position. */
-	if (total_len > prod_pos - cons_pos)
+	if (total_len > avail)
 		return -EINVAL;
 
 	/* The sample must fit within the data region of the ring buffer. */
@@ -782,6 +783,10 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 	if (err)
 		return -E2BIG;
 
+	/* The advertised window must also fit within the ring buffer. */
+	if (avail > ringbuf_total_data_sz(rb))
+		return -EINVAL;
+
 	if (flags & BPF_RINGBUF_DISCARD_BIT) {
 		/* If the discard bit is set, the sample should be skipped.
 		 *

-- 
2.56.1

