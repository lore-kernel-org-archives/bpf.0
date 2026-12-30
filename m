Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666476;
	b=4Lf/0cxg3GAay6xSO6Fqcj/qHnc8vbriOehBfylSZERqBeRQ9QReIhD0KwAR2LOWDcKm
	 JIrUxUKiuB50SCljp1odQzO2OlfXiItf9NNxtX49jtZRqxsy/n9bMvHkzwBK49HfqwpHl
	 CiBXVy/qgaL2/yxApXZ0aY4NYpKNzKEMxq+NkTdNMD458bCTrPi2z0Cgrw262KAAKtBGN
	 zkQiGKccwI55cFtP3tpjhTKpfXIrVpXEr3G4pJXfK4HNWDmVb1P2GcRkalu0wXjTXYOv9
	 qEy+HGnFWJ6yn7j8dMXGSSjlAWJ6EYHIAfyzDkdne4UnKxYr5OrzP4eYia4LP8k4N8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
	b=bikCl8NAMAdha2ThtUrusLyz5bIFsmNiMIczuuJVIq5fLBxqRuUErve1yn2PZ92ZXOZS
	 xtzqeqHvbQ87hiEkQ+7Ux8b3hZQEu3fDyEVd+1Ph5opSi+QsTfoZaWrrkKEXE1yHugY+B
	 F3Zmp03qT/Ov778SBNL9p17LJ+5G+TVkbwV1W5j4yBnDCgrdyyKyorYnzdoYCkO4vUWxz
	 9tbZJ69DbySO5QDxCaH54zVvVLVnueknP2NEyDyGXFReWXAwcLcwZx4MI3XeryEIfVKmH
	 BZSEWA8M5JI5j4QCq030Vwphq1Yl6Jk0+U4hWa8v9Ckd0vnqp1i7X05JWIvhby5GDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0YmN28f;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B4F606A68E
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B4F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0YmN28f
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9545d18b1bdso832447585a.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 13:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666475; x=1799271275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
        b=A0YmN28fRuLmkgwMRNVFSr9Ykq0gIeko26PEfv0xnJdesskQTR0p/2gfBa6LIxKq80
         otTVp9xnW+h0JgPzCOtfdDf5egFb7sc3uKS5/uyd7wZvkuZtB8vvxof7MujC8bsUxE8b
         BTm1a0qvX+F64PEcVvkfy4cawQEnjFqJIJuoo3dry0m8ZR4Nq3aDm0drpAclzX7qG6gn
         4Nng/YWkk99fPu1HWhmY/Svn0iWVHIR54N+UMuMmNqgKwC0bG/E4UiXzJsiCPD4byWiN
         /sEkVmn6j51k5HzxVyD8lNOGKotZ4joVnep0hgPOZ2mHz1AQylG7eXQEr+qu1P292Eim
         GqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666475; x=1799271275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
        b=FS5Cu3TUPIbo/NINwhHKyQ0WNKl2SFAZol/yFOiIUyOuoipIHJbA2CUHJEN+TvmYcf
         7q/Nw5asiR+7iNc2X1bKhwe4LpndIG72gL1z2rPU05fldnYnKCOSuS7xsY6M0UBRlTfC
         a98oAuMUwPZsewa287sepnZ8b3yi+KimiC3f0f3Jh89jmynsHCotuxoTpeQTLz+uv4El
         XzZWPTTbN+HekFGtOa5cfotLZZIuMaxGhDLjgyvxnHEuZ7XOJHsNTd7d6dg+SB/zhBln
         3N5v4/Tbvh0Nqv5WGBTvLxVnXEzXYBoGKv8zo2NgnqdGtCt2DZxlZTOpsAGgqlkJ2xAs
         bIDw==
X-Forwarded-Encrypted: i=1; AL+hErEIt4fadH3NAuHaA3J79vVrS5V0oDVhZI/9+91MAlaox311OXHqatqAYCeq9Y5MF3pm14g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyfEP69ZHgmib+2E19KnIp9vPP/i5IMYcec6/gRseYqKwJfq/5
	fWX0ZTcM028ZS7zevjZGFnRAN6sod2mSv9vN8IW1RgRVSSY6YOu7Xyv+
X-Gm-Gg: AZFdTZeVR/LEDPA5xux/kAJ+KcLQ/1UBFqPu0hKnHCpazJVBHsRyjYcQzh5wpsMEXh6
	ktFaJR/ISyTYarGSXP4bfdNY6a/CeR/Wm2JgC4dWdhhFaPEBXLjE1Sl3ZaWhXW7LOY6luP9Gnn9
	UWh/nzvaRBfexSMJKh2aayEPDylkOdTLuveOMKd+yCxDcHiNo90+2VRdRikAp5G4odydJoxyeLC
	C+h3PoJyFZfh51tXOMsyuY7k0jwgC2sO6ez5/jtLKwvYtdoYlqdDmOrrRGwHwiA516OSv4GWBNk
	QZlQ/+NU8V+qlK9hdBRRrnQYdD+h184vkPN5MXbinsUSF/+Vw6Sp0CpWCUgTx90AfTsSBB9hsCX
	+8nZAsdidNQ6w5j0VSa+smGE3vLpAnVauRPZ+vQV59RaG0ztkisJVFeQwpXbLWnoglb6oJBSY6g
	9kUGb2axejelgF6BRfuYOBPPfZqIHt6mciGsIIZ4BsA720SaMt3Sj+swRPCcDEqyeyBqJkNVu7o
	q0xVB7G5WZzEaab05pc7AQivpGfxK2xEGCjaIAlRA5GC2nkYvsVWciX1pxFZfDOCBa3YgHoILtD
	G4/uElC/jluYW+ITM33r919ZMqJf0PvVmNDFPcmLzwhdESJD+Nxn8A==
X-Received: by 2002:a05:620a:a501:b0:94c:9869:262e with SMTP id af79cd13be357-9562bc24616mr3827654385a.79.1798666475326;
        Wed, 30 Dec 2026 13:34:35 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:34 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 16:34:17 -0500
Subject: [PATCH bpf 3/3] selftests/bpf: Test that kfuncs writing to an skb
 dynptr unclone the skb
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
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com>
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
In-Reply-To: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@kernel.org>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, Tejun Heo <tj@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Song Liu <song@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

Check that a tc program gets bpf_unclone_prologue() if its only packet
write is bpf_crypto_encrypt() or bpf_crypto_decrypt() with the dynptr of
the skb as destination or as IV, or bpf_cgroup_read_xattr() into the
dynptr of the skb. One test passes an IV that is not in the skb after
the destination, and one reads through a packet pointer after the call.

Without the two fixes the four new tests fail. With the first fix, only
the bpf_cgroup_read_xattr() test fails.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 .../bpf/progs/verifier_kfunc_packet_access.c       | 155 +++++++++++++++++++++
 1 file changed, 155 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
index 88009566d92f..f0b4d28c2d13 100644
--- a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
@@ -3,12 +3,17 @@
 #include <vmlinux.h>
 #include <bpf/bpf_helpers.h>
 #include "bpf_misc.h"
+#include "bpf_kfuncs.h"
+#include "bpf_experimental.h"
+#include "crypto_common.h"
 
 struct nf_conn *bpf_skb_ct_lookup(struct __sk_buff *skb_ctx,
 				  struct bpf_sock_tuple *bpf_tuple,
 				  u32 tuple__sz, struct bpf_ct_opts *opts,
 				  u32 opts__sz) __ksym;
 void bpf_ct_release(struct nf_conn *nfct) __ksym;
+struct cgroup *bpf_cgroup_from_id(u64 cgid) __ksym __weak;
+void bpf_cgroup_release(struct cgroup *cgrp) __ksym __weak;
 
 char _license[] SEC("license") = "GPL";
 
@@ -45,3 +50,153 @@ int kfunc_packet_write(struct __sk_buff *skb)
 		bpf_ct_release(nfct);
 	return 0;
 }
+
+char crypto_buf[16];
+char crypto_iv[16];
+
+SEC("tc")
+__description("bpf_crypto_encrypt() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_encrypt_to_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	void *data_end = (void *)(long)skb->data_end;
+	__u8 *data = (void *)(long)skb->data;
+	struct bpf_dynptr src, dst;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+	if ((void *)(data + 1) > data_end)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_skb(skb, 0, &dst);
+	bpf_crypto_encrypt(ctx, &src, &dst, NULL);
+	/* The kfunc does not move the head: the packet pointer is still valid. */
+	return *data;
+}
+
+SEC("tc")
+__description("bpf_crypto_decrypt() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_decrypt_to_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	struct bpf_dynptr src, dst, iv;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_skb(skb, 0, &dst);
+	/* The IV comes after the destination and is not in the skb. */
+	bpf_dynptr_from_mem(crypto_iv, sizeof(crypto_iv), 0, &iv);
+	bpf_crypto_decrypt(ctx, &src, &dst, &iv);
+	return 0;
+}
+
+char crypto_dst[16];
+
+SEC("tc")
+__description("bpf_crypto_encrypt() with the IV in an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_iv_in_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	struct bpf_dynptr src, dst, iv;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_mem(crypto_dst, sizeof(crypto_dst), 0, &dst);
+	bpf_dynptr_from_skb(skb, 0, &iv);
+	bpf_crypto_encrypt(ctx, &src, &dst, &iv);
+	return 0;
+}
+
+SEC("tc")
+__description("bpf_cgroup_read_xattr() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int cgroup_read_xattr_to_skb(struct __sk_buff *skb)
+{
+	struct bpf_dynptr value;
+	struct cgroup *cgrp;
+
+	cgrp = bpf_cgroup_from_id(1);
+	if (!cgrp)
+		return 0;
+
+	bpf_dynptr_from_skb(skb, 0, &value);
+	bpf_cgroup_read_xattr(cgrp, "user.bpf_test", &value);
+	bpf_cgroup_release(cgrp);
+	return 0;
+}

-- 
2.53.0

