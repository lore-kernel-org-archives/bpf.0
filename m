Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860135;
	b=UnC7b4t8695IXj/T4jaZ+geGgUc+c0K3W8Z7CjufdJxO6wLd1ddbOswf/+BSUzj2afGu
	 t3LEfQ1f5lhinVB3/SdI0zpRWbawKFCoRbCPDAe4OBoQLBPWNGJOfMvrxp8ELdy+HiC5q
	 7niKZmUjCYUmK/o7Hwc65CyL9VhcrAMtTxRsUFXndjuWxGcBi5G6dN31Qmw3c5CoGfmyE
	 3uuxgeHv00sHqOP2VWKRB6WvxIGA7GF2OKhxLpDZllrvhMlJf6gmITeBf4f85gqiPyeFw
	 lfu66eY1J/TdYxtwkjZMAuLzO5U6DojC65o3qLhLVolx+OZ7lZIND44vluyBwwlXMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gM6sVa8KkEeABqfgJETiNEoBNRmDO0M+44OcRpzyaeU=;
	b=0gS9qc4XREZYeR+qqf5F4y9E+nQe+XSw2Bvc8i33LmEefZa+g0TcPYLJk7xGAYeLm59y
	 5gHk5C4DQvYj9ILx/8VXb0dEMfgpoadJWVU0Bbbi5buXykkD8Z3+pgOdjZHZOP3mOqesa
	 t7P5zUS+ny9tCKAKRjMvq/Sw6iJ5RWuCB+ZEdhWDOR83e/pdyk65izv2zdlLpcvdu/cFP
	 Gwe3htRENFLA2HnOtdKmwlNfwz6LTxr3qEhXWiWuorqAsQHbPEjhlLO972P6LfatsuCI6
	 TLKShSU98TUMwZtp5Rtez/ZY2qBZAPFlzSvCTn3qxwcmQyXL4EcgS4MYnkWo/a0cwrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzcdqkYw;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E5606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzcdqkYw
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so2106186eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860134; x=1797464934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gM6sVa8KkEeABqfgJETiNEoBNRmDO0M+44OcRpzyaeU=;
        b=pzcdqkYwHqHQ6xaSsUEfP2vpnoRuyp8xvqwUfoQTbGXoBd2dVQZJTuaVbZa5VQzuUi
         vE+H91NGTplIGPnadzw1+v/be3Z3zscyy5XUJgkG4b3RwIKWc/MCmVcQbHoOTMOBNNqX
         TT4rXiQkXm+xLEufpaXLxfhBPHfplm794dbBQn+qzPFkDTuorwIAbZXJk5u+IU/df/m6
         g9x0TT5tkBlbSRZnpOUTkjBDfA4X1i0T0aUYzdgPIUrifdw6QNHl/qyr0cq3we5DlTAY
         5dSmM5eQT76PrKtxUugVUXkTL8qSR4VeG4austHh9CgNwG+G4hMl5vicBnBVvlAGS1ap
         EUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860134; x=1797464934;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gM6sVa8KkEeABqfgJETiNEoBNRmDO0M+44OcRpzyaeU=;
        b=X+dTKq0SFHOQEbdNh3KI0zHIAbLWPPKR3bpUlII60/F5ixT6JlX9gOBL2/GbEMO+ea
         Ct/LO75b+tBjz1PghCkZdhdN2PGnB2mBuK97wQKzhJmxxySD41uiPPiUnTNfkw/8YAuq
         eA5+tdu70INt1vj90zdtM7VjeDR87kAWPsJdcBmat1SLMDv06RpewXhIvTCJGFJSW7j9
         tZ2L4pUIV/VPInCQHV7uORvrbIg1fd/MExTzS+DyLoLLqmrfnTO7zLQqUj6p4nlNhGWh
         ulAa304Ccb7r+yuqj4LORY1IMHsitV37yobhNeKYUpyJUFd9MmJkTyGJrAeOAJh2h+pi
         s1Xw==
X-Forwarded-Encrypted: i=1; AL+hErHIiA7DhGbvH4wQ1nLZI5z6Qw/FVI1ixGsjEzjgYvhCZ/PbZjRWW9vMjp4yhoGBwdpF7yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOiOBjTNn8uU7smzOQfmwfXQ5lQGbSoU0NpLMtlQIcvxMSY2s
	ECN32eIXF1Jgx8Q4kobovmOuHrx17TMz6w2bYrcSS2oP1STwjMPeDrrPqK3ebq8lQXVQocVwHZ0
	IXoja/Q==
X-Received: from dycmz13.prod.google.com ([2002:a05:7300:ea0d:b0:386:c2e4:36b6])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2148:b0:387:cb1:2214
 with SMTP id 5a478bee46e88-389bc5fd6femr5943883eec.22.1796860133692; Wed, 09
 Dec 2026 15:48:53 -0800 (PST)
Date: Wed,  9 Dec 2026 23:48:51 +0000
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
Message-ID: <20261209234851.4015095-1-weihsu@google.com>
Subject: [PATCH bpf v3] bpf, btf: allow pointer-sized ctx loads for bpf_iter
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
32-bit kernel's vmlinux BTF (4-byte pointers), libbpf rewrites context
pointer loads from 8 bytes (BPF_DW) to 4 bytes (BPF_W).

btf_ctx_access() currently rejects any pointer-argument load whose size is
not sizeof(u64), failing with "func 'bpf_iter_dmabuf' size 4 must be 8" on
32-bit kernels even though btf_struct_walk() already validates struct
pointer accesses against sizeof(void *) (via __btf_resolve_size()) and
BPF_LDX_MEM(BPF_W) zero-extends cleanly into the 64-bit BPF register.

Permit sizeof(void *) non-sign-extending loads for BPF_PROG_TYPE_TRACING /
BPF_TRACE_ITER pointer arguments in btf_ctx_access(), leaving 64-bit
kernels, BPF_PROG_TYPE_STRUCT_OPS, and all non-iterator program types
unchanged.

Verified on 32-bit ARM (armv7l) running both iter/dmabuf and iter/bpf_map
BPF iterator programs.

Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer members")
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v3:
- Fix commit message wording: btf_struct_walk() validates struct pointer
  accesses against sizeof(void *) via __btf_resolve_size(), not btf->ptr_sz.
- Link to v2: https://lore.kernel.org/all/20261209230556.3989384-1-weihsu@google.com/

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
