Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926813;
	b=sbfda0cYw9I/FRyDljBHzW/V+nkTKuJDoZKAFC3++h4m+hNiiqz8B4kOTe2lTHi3FKek
	 yBGSnwNNWtcU84J+BxYQbrGo2YXEPuTI/dB0U+wh1KDaklYTnQKnh2TzwvHICSYAl9fZ+
	 sTQpP9yidSsT/jREDHpW2lvsmXHnX610aodvQu4cnnDcbKNQCAt3d7EMqGMLquv+3q6u8
	 FHd65tm4jBL6r3jGvwkxtL2jcqVpEgwm7bLv9b9szHAGuyPUz+vgQdy0nvTpU4JyO/Hao
	 kNBRJ8ebMH/oypj2fdcSWNPNOSjQqriyI7H7Va9/MGJPmD2QKnOZRKPVgWTrJl6V22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZMkZNGnXVML/RbpoEP7usJdKiQDQodCBFVc8vPK+PPA=;
	b=S1xz3FRRxEZ+LLXw6Mvuw8AIyZy2B65Br760dzO/GcRULd6ScWbMI4MSynsgGdHNa/7z
	 0hwSdoYsgVQRWhmOUy9bORXI+m3RN7zBZ/1CRVQUZn3B2f4HL1RFOBz+cT74wRVOzL6dc
	 eYKRvg/AUVOgUTQbd2/BBcfR2LfR90ga6+W6wahnyU2lpGtm6MuWH5rOkpZMAHO1RyS8M
	 gLxfqsASfzAaem78ltt+pqaFZjJqHl8AOUL3b66zjXqWUaU6W0EsTGctrS9/MsCzMEGbE
	 1bvmdSWsHpo9GBVHAbpcjbE84QIW2QYNKLO+Bgmnf7/BUQtMBvxep2krmFHeJObVoQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B89gUtvk;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E980606A33F
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E980606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B89gUtvk
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b588e4bd7fso159541c88.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926812; x=1797531612; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMkZNGnXVML/RbpoEP7usJdKiQDQodCBFVc8vPK+PPA=;
        b=B89gUtvklJ/sG3XmAVj9eCx2bWKSfLgijsFfRRf52N33B5JJC6T8RMJzdEKV1+0yuz
         Yc530sLFdWG37vxjmTt82Fl9kEaIl3rcjnwlF0Q90Yr9g7w2kmKPR+zY0DNdzpmu8vjO
         CtV/EhPAitu3bKsLxUliX4qIUFnxfMVIg4gv1jzTCiR3FmEmOf9G6LSU8FVWCnRPg1g0
         FYjiFbPF4gOE3jfm3PTuyILE5WEFrH3uZLZmpclSYFjBTmrObp4zFbglJlCxWZ9/Fh/d
         gK4tHL0jJ2XNqMAC88otd9oUCkCWZXY9+DRQB0qdnqYDhUMBYzXIdQK5GrEEfxyeeQMI
         6oTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926812; x=1797531612;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMkZNGnXVML/RbpoEP7usJdKiQDQodCBFVc8vPK+PPA=;
        b=px+ij9ic9QmEshJUcd0Dw4dYch2Z4PskzM4E0rcWrjNDfx01fCUybN1ZztzOmo6zry
         c+iKORxvZOHCTLbH2wVVW66x83dhreKNEW91o/CNGLhIwiJDyNCQPMcaPeyoJU4Gyoos
         iQFibUzYitpkmZmne0IssZXvangtB8kJtJmxSXU/0FLBzN9S8/s5WxOn4YmTc+UWM5TL
         acJ/IC3oJrQ35cNNhNZGRmuopBbgEkLZKlp1GkhWdGcUAOhZeXt2/3eNFqR1mKgTONBY
         mR/DBBLRcCqor26nJdOa9nfXpPd7UUg9VNMYRFwMB9dOceysqlQjlsl5l+XPKamQ7t+r
         fptQ==
X-Forwarded-Encrypted: i=1; AL+hErHenWpaK+OYRNsA7VFHMcUE5qeOmqAmlovql4mjZgLVH+8oXQ+4m7zlxq2czNP1qmbH6X4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nguC+h6MYfgpGSCifVkJZf4QyQeo1ZfEILeWtSr32JVcfdARd
	uBE9DJv2ZIGPE6UmWgYYOpDiacjAOJsPHHNGIFk6KwzlusCazPUtXiQGqC8Uc8mWrdi1EetukhF
	VmUt/xw==
X-Received: from dlep2-n1.prod.google.com ([2002:a05:701b:4582:10b0:1b2:5271:f03b])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f0d:b0:1b5:227:7d1f
 with SMTP id a92af1059eb24-1b614d7613bmr321653c88.11.1796926811294; Thu, 10
 Dec 2026 10:20:11 -0800 (PST)
Date: Thu, 10 Dec 2026 18:20:07 +0000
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
Message-ID: <20261210182007.537914-1-weihsu@google.com>
Subject: [PATCH bpf-next v4] bpf, btf: allow pointer-sized ctx loads for
 bpf_iter on 32-bit kernels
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

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v4:
- Drop Fixes: tag and target bpf-next so older kernels predating commit
  7ce090afbf72 ("bpf: Infer zext_dst based on static register liveness
  analysis") do not backport this change without verifier zext.
- Shorten the inline comment in btf_ctx_access() to two lines.
- Link to v3: https://lore.kernel.org/all/20261209234851.4015095-1-weihsu@google.com/

Changes in v3:
- Fix commit message wording: btf_struct_walk() validates struct pointer
  accesses against sizeof(void *) via __btf_resolve_size(), not btf->ptr_sz.
- Link to v2: https://lore.kernel.org/all/20261209230556.3989384-1-weihsu@google.com/

Changes in v2:
- Check prog->type == BPF_PROG_TYPE_TRACING in addition to
  prog->expected_attach_type == BPF_TRACE_ITER so BPF_PROG_TYPE_STRUCT_OPS
  callbacks at member index 28 cannot match.
- Link to v1: https://lore.kernel.org/all/20261209223740.3960875-1-weihsu@google.com/

 kernel/bpf/btf.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index a57e303a2..f5710c129 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7010,7 +7010,14 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 		return false;
 	}
 
-	if (size != sizeof(u64)) {
+	/*
+	 * CO-RE relocates __bpf_md_ptr() iter ctx loads to sizeof(void *) on
+	 * 32-bit kernels; non-sign-extending loads zero-extend cleanly.
+	 */
+	if (size != sizeof(u64) &&
+	    !(prog->type == BPF_PROG_TYPE_TRACING &&
+	      prog->expected_attach_type == BPF_TRACE_ITER &&
+	      size == sizeof(void *) && !info->is_ldsx)) {
 		bpf_log(log, "func '%s' size %d must be 8\n",
 			tname, size);
 		return false;
-- 
2.56.1.987.g2ec0ab4260-goog

