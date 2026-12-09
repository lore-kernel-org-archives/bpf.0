Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855865;
	b=QP86u4miQHjUvqq8Ra6g+RC6tY3uv6avqYhx9LtLd/+Sb5MLBNS2bi7ovzUuiQZc/XhX
	 7SfY4n0K5Dbl8DE9olPWWSmwO8CFS0u5uC6C2l04D1Jr+V2jxDInXwHu5ZT1FqOz+6adB
	 gq46tW4HuQo09RZfLkaDE+uPH6K5qqbv+gbKe04K+O0AW1mGuNQBYtPlGMGYbcI6g4dRr
	 bv/O2GJF7huMivQzDlziyr6TGfruOgBfGagcXwt6/yaF2ywOm/vYxtxrS462hBWTKkvnU
	 YK3XOOD3WbbRscLjKI18MO5CX5dWLRQyzEB2g6b+DYp4UCK2yog5cJzfnqFGc02oTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zyr++dxUEiPizlpzwrnBan5NOFdHSKjVQIQaPRtfKnM=;
	b=xQvw8O2fpZQyzGtqnttPq04W/er0P3fVol8mBdqgar8tVTdH+ZoaJU2HE9eOGj+6Hw4w
	 QnIGXJ13Cpoa7QB6KjDH9CfzkrF6vRewKl/P5N81jv90KnFFKdzQJrJWLdCo0oYAV7sRk
	 phGi3d/weRdq1O9I3nD8Xgt1Ne5IOBMM7RxuoNG9gQiPK7TTYFlLMNq+tPYrGq7KdODFK
	 Jx1Tr4he7erCqOi+8phOIdaHayNADQu01M5AT+ozYZp55Bbu1VWG9524uP9oCDIZ+rKaE
	 jxH2Fn6kQ4uUR+kKAHr4w5j3zS2+RmnTCg6nMrqD7hC9hhPgtmPtEsiaAtMDZ5pIsUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="glOCu/wA";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E2A606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=glOCu/wA
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2553335eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796855863; x=1797460663; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyr++dxUEiPizlpzwrnBan5NOFdHSKjVQIQaPRtfKnM=;
        b=glOCu/wArQHa7uHwSofbLTOZNRsxhSicjd2wjcHbZ55h0lumjGDVWTF4+QVeGbX13F
         kjCsMqvKYihwasNR4COknEt7ROftaQ7aRP8M7FrjjZP9CkZE84XJfjXPVG3bPwLcbLPo
         6hYOdke6P78iPzDsywZ63N0Z4nuQ0PzhAHVHf/mqziFfubU1j85uVpVfEjRNrSJtELGa
         BHRDAHB7vB2xqLZUn6vnexC83IBtCMd7ExDhV70SmGK6Gk8JwCQaak8+YjvRXBaLj779
         +vPK6a3eVrEDIxUv4nMlOnN+9gNJnqzhh3coDreHyc03b5phkRRO/UvxOCjh2+tzzRny
         LBvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855863; x=1797460663;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyr++dxUEiPizlpzwrnBan5NOFdHSKjVQIQaPRtfKnM=;
        b=Hgui4tSKs1yuPdBGoZx2EFWkUWbKzMQZF0wq/8mEAChCTDs951Gart+H1JXAESLYU3
         6IaeRJ2mtQGcfA4ZPsGDCIDZETuhFU/9Uc5gAHQDQPg7k4NZThJYyQgehY5r8hH9VPgN
         L5ft3dU3vixs6+gF/kKcZeo1A8iZLSZvhFTCly9BN5TQYE6VbHiECUbBgnIFR6u41trU
         26AQ6pBHMPdl0+L9wpm7jTwc6FNdkrRQfPMJpzzoXtezHgT3540sQzD0d94wdxkhbFyO
         /YlFZwGpEdSotcF7kieVEID2pXwa06D/i/zXfFizGWHDvjFiH+6e1Jl7rtnAWQM2xUu4
         HIiw==
X-Forwarded-Encrypted: i=1; AL+hErEnaKU4bWtOys7E3PJWkCxJOmxUChbn341JRnRt0YW/aARwJ8pWEUzebxpk9IzJ+4pw2nQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pel4QKp1xqjOYAqYDkeIO+6D69tceEvZMTXAY4JR4zaTv9PQL
	+kT2aTQN5FJqu30HXQrAXbWDs/lllbbarBSPYGcTklJv46Z4ueA4RThui53YD+xKmnrpi3igoDL
	RGlzccg==
X-Received: from dldyr19-n1.prod.google.com ([2002:a05:701b:4513:10b0:1b5:22d1:1ece])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:42cf:20b0:1a8:4997:65f6
 with SMTP id a92af1059eb24-1b5fe890c48mr3405658c88.20.1796855863049; Wed, 09
 Dec 2026 14:37:43 -0800 (PST)
Date: Wed,  9 Dec 2026 22:37:40 +0000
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
Message-ID: <20261209223740.3960875-1-weihsu@google.com>
Subject: [PATCH bpf-next] bpf, btf: allow pointer-sized ctx loads for bpf_iter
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

Permit sizeof(void *) non-sign-extending loads for BPF_TRACE_ITER pointer
arguments in btf_ctx_access(), leaving 64-bit kernels and all non-iterator
program types unchanged.

Verified on 32-bit ARM (armv7l) running both iter/dmabuf and iter/bpf_map
BPF iterator programs.

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 kernel/bpf/btf.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index a57e303a2..f5928467b 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7010,7 +7010,16 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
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
+	    !(prog->expected_attach_type == BPF_TRACE_ITER &&
+	      size == sizeof(void *) && !info->is_ldsx)) {
 		bpf_log(log, "func '%s' size %d must be 8\n",
 			tname, size);
 		return false;
-- 
2.47.0
