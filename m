Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857561;
	b=JJ4vWuwpCitoiX8bttPAPbO6vRNvfliJU4BjadW+exSbLsXog42teJVaVg6cvjSXCXLQ
	 yI5KSL1XSErOtkdVZgtcUJGExLUyqSq6aW6SMaJI51Zeb0zirtyA+0FTJki2Orf303tGA
	 GIYB7A/dj7GWF6C1Tk0+pf+g6BAE9ARJ4g8XBE8hJ3qHusuNvyBRlpoUKhLNF/hBOcmln
	 m3SMmeZmFlmQbRC+UvVFt8xYcYky9Zg8JCRUrbtBBE9gjin3nu7Djozdn2sAQjmQt96h1
	 6j4DZGSKEcR53SzFWt/Uu88zeqQl/NJRZZfMRkc2F3Hqw4nAPt0KEBCP4hIeS+m7W4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iO5EkoaJ/5ggq0EkWucVYpQ/1GzRqADDqcUFmb3VkMw=;
	b=l0gSgLtANdRpbHywa94WKk/S4K1ySFWwsGOCEpAlVdRuSyDMbM8HfcpNb+XfAWMeZ49I
	 OP+BKcQkrfDLCIA6stZ/pQQfrcEJd6x0WcJgcfVRgcdEsL50hqlacElOLbKjYZfSSm5US
	 +b3guLWS2vYdAi5+diOK7HSJnkCdU7dKNQ6QLfqhs9It8eu8E4Zz1RQd0K4vgv7/Nmosr
	 FFZUUXzzYk9L5m90hWj4YPJmQz8WQ82FQWRCGdo5xDrcFKR616ufjbyWQVlGWgI8R7XmM
	 WmP5gMNGhsfJSraYkEifF7z5pV459+BswxIZI2PGUdz4SI2OBNKo5tYpKtQ6KutVohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CbTD859J;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92CE606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CbTD859J
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so300019eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796857560; x=1797462360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iO5EkoaJ/5ggq0EkWucVYpQ/1GzRqADDqcUFmb3VkMw=;
        b=CbTD859JRHAIKiJWfbKX5PvdTV/Ua5gdavw0bXZN39JiWCCVWvdV1tKBvBB8eQfmSh
         0CsNMenpkUCxMnxcU/52ZBvrt7PNd5SG0LxBavrf86u7DK+cb8QhlGdZs+KReMfuC6LX
         JsqVWDR0HCZKbCgREcSnE3sZnAGegUHqIXyMKZfiPlhVb6hCefnn6nnO7UeLL2E9RDeD
         KDqzl0az8R6CV5/P0sXqLmgCXK1fcWNNeyopzag6RuovqD6Gjksdcw/Vqmt/qx47GmqT
         k3MeZPupQseHGZD1zpcrY9vOz+SQgdHUFy+4M5Ju4ejKkpVZ9yxCespzrHsSy2KdDy3b
         KMKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857560; x=1797462360;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iO5EkoaJ/5ggq0EkWucVYpQ/1GzRqADDqcUFmb3VkMw=;
        b=kvNRAUynA/pdZycgUP7skCSkjttEL60Nq8ma8E+3DMZGhN9Z8J4FvejT7qketFTzHU
         DoJwMWff6WaYZHj9vi8z8/Rg738YRf6tjWI/eUDdReSlj1teifqU7mflMq4CM06XWsAn
         A0KI7KNOp4yHcapNeqqg92FSDLB7V2zMWKQLa6hVM+nWH2XsSeDrvr1p1ozE1r0i5eIl
         SWEkW3iE6WG+eAzlz5sGWAzDgQInnaDd/NghH0RBrtDtb+wQVWQ5O2icGWcEudLmTBff
         KA2Cz0smMszwqN97BgIgaoxM4xzLYiZMlXraVLegGW7ZxX+4yx6QRLzRNNkKLogWh2V9
         ThrQ==
X-Forwarded-Encrypted: i=1; AL+hErHEFg6/cqwSh/EMYtJ2nMu/RNj2Ym+8imKA2ex4eLsojl/z8cGUHbL6/kOnOsWMYXD/Lpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5T2rw63+Zx7ZlojLrmf253aQviXCkRLZ/1DW57zj16Qf7Qf5
	bnZpr7EOjeFRaB37lrWnaVLPNBqosHQo1PkDohkdHfocMcEgG4lEr+99JjCDYaC0pg87rsRmY9S
	q8Wwj+A==
X-Received: from dyjf36.prod.google.com ([2002:a05:7300:6824:b0:369:fbca:f649])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c13:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-389ccb01989mr1416856eec.9.1796857559575; Wed, 09
 Dec 2026 15:05:59 -0800 (PST)
Date: Wed,  9 Dec 2026 23:05:56 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209230556.3989384-1-weihsu@google.com>
Subject: [PATCH bpf v2] bpf, btf: allow pointer-sized ctx loads for bpf_iter
 on 32-bit kernels
From: Wei-chung Hsu <weihsu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, weihsu@google.com
Content-Type: text/plain; charset="UTF-8"

BPF iterator context structs (struct bpf_iter__*) wrap pointer fields with
__bpf_md_ptr(), an 8-byte-aligned union placing the native pointer at
offset 0. When a 64-bit CO-RE BPF iterator program is relocated against a
32-bit kernel's vmlinux BTF (ptr_sz == 4), libbpf rewrites context pointer
loads from 8 bytes (BPF_DW) to 4 bytes (BPF_W).

btf_ctx_access() currently rejects any pointer-argument load whose size is
not sizeof(u64), failing with "func 'bpf_iter_dmabuf' size 4 must be 8" on
32-bit kernels even though btf_struct_walk() already validates against
btf->ptr_sz and BPF_LDX_MEM(BPF_W) zero-extends cleanly into the 64-bit
BPF register.

Permit sizeof(void *) non-sign-extending loads for BPF_PROG_TYPE_TRACING /
BPF_TRACE_ITER pointer arguments in btf_ctx_access(), leaving 64-bit
kernels, BPF_PROG_TYPE_STRUCT_OPS, and all non-iterator program types
unchanged.

Verified on 32-bit ARM (armv7l) running both iter/dmabuf and iter/bpf_map
BPF iterator programs.

Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer members")
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Check prog->type == BPF_PROG_TYPE_TRACING in addition to
  prog->expected_attach_type == BPF_TRACE_ITER so BPF_PROG_TYPE_STRUCT_OPS
  callbacks at member index 28 cannot match.
- Add Fixes: 659b9ba7cb2d trailer and target the bpf tree.
- Link to v1: https://lore.kernel.org/all/20261209223740.3960875-1-weihsu@google.com/

 kernel/bpf/btf.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index a57e303a2..9e9a19a6b 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7010,7 +7010,17 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 		return false;
 	}
 
-	if (size != sizeof(u64)) {
+	/*
+	 * On 32-bit kernels, BPF iter context structs wrap pointers with
+	 * __bpf_md_ptr() (8-byte aligned union with the native pointer at
+	 * offset 0). CO-RE relocates loads of those fields from 8 bytes to
+	 * sizeof(void *), which zero-extends cleanly into the 64-bit BPF
+	 * register as long as it is not a sign-extending load.
+	 */
+	if (size != sizeof(u64) &&
+	    !(prog->type == BPF_PROG_TYPE_TRACING &&
+	      prog->expected_attach_type == BPF_TRACE_ITER &&
+	      size == sizeof(void *) && !info->is_ldsx)) {
 		bpf_log(log, "func '%s' size %d must be 8\n",
 			tname, size);
 		return false;
-- 
2.47.0
