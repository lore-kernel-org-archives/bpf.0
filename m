Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461810;
	b=3OI0BCz0Zq5ZFrU48E3Egm869B89EVgsj/SNAJonRdQbQSvMin3+oBFUBkTHwx/1vhtp
	 /BaMKpnBWZRnr3Lt1pIepgQI8mluvMDM/8ByaCAD4MVRW8oJ7Nc6RGJb5mE6Ndqwd98qW
	 Dzjlk0kn8T0IOf76yXHbgPgY68I8h5+HsjFUPXH2lh8xp910UcECrwybnSkW5BNKik/zU
	 j0dE8HO8n1JG8c/NoGWJlkoUI6z+OviFFY1taL+bmKxXSeJCrnGS5t988MWLwjnbmrCWL
	 /44pgwPSJ0b18rw0KxQgC1pTO6uKiVqgkmHtQii+gBGcEcL1Wln9v6WkjCWodxkKhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461810;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rk9zwRlTttBksi4lOeqqtwUyRt/yXdNlWvFDcE93ho0=;
	b=uyY+uTTInOvVoMtRfRELdRZGZYDW+kZ7ypI1w+gKSFa2/TpzWX04vBjZM5M0hPJe5yCJ
	 xx8S8NWcNuQ3IBgH6bv0SG8ZKblCNFS8dZMwIhkjqzdDoAuEVYQA6JvaCooRm6cakDPBu
	 ZCxVhKjloNMbozrs92FGFA8XK5jKVICUcKn7o3oi3viBat3p2T30+OR6PDLLwLLSf7kXX
	 PRJhD0Ba+Y7HjiPt2qItgzalOHQDo5uEq6ylprCwFhYgisMr4xKp/6mtaMWiWs2C9ii2W
	 LbMj/n5wlRsDjy9K8Ml1JYhLj4OhXiSLuZKB+1+Enhd0YB3VK/NHa3MIyMNP0vuCggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A582606A330
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 09:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A582606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so2475475eec.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 01:10:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796461809; x=1797066609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rk9zwRlTttBksi4lOeqqtwUyRt/yXdNlWvFDcE93ho0=;
        b=081q5IDhhsNvhJ6k5M/j8SYBZJ764nLCqhye/udJOkEvV4IC26403T0S55piVy0qyJ
         V5F+NfvtiXhHCU1T5svzFjYAAMix4EEAq1iouAo5yBUrv5Gzg7544tY6i2iiWv3lr9r8
         0VR4O3QENWCfPQUga/8h5o2zl7eiO1Rex+I33n+pcpewTsz0BK1P5L//11MCbD6cb43N
         qxvW6s04B6U1KwbDeIWGhC710MDohCGnhnwO0UoLpakLrpVk9Zv27eP7RBDhudNnPEKU
         VAHLbsOhEbEDJpJcP/KICdYUUfsH1Iog4GMGEke6SI6H2K46zCOkxLDWhb06YCO9a8CO
         +UsQ==
X-Gm-Message-State: AB4q+uGXL7RhTi8vCuHYGXXy72N4bJMA69aZgNyJPrj8DNg6aSJUIKyv
	byTF36Z66KaW6ozwm9kYW+Ysf8bJddy0QScIX2HZNsu8XaO3t5WxFvdGCoI3TA==
X-Gm-Gg: AZFdTZdeLZhXTTOfbfLASEewJtoiq0ukPC3LHnbo3fPo9vqWislQExmlQoQyVUmDcoW
	jy7+t4abc0vRzCL5TATZkSkjLaOx+C6mJlQZWqkb1H8p0YOit9rGLOldPWYfIxe7LTD1BczIcJI
	+AFl+Dk4m7+CrgNPToHDRrMtEA9DRHmmk2My52driOiuHUtM+Icbw2FtoTi8ZZaMYqgurfHAfi9
	S8BK2mhz3/P5thdKba7FOL0HCEP4o+8hPp4Q3IsseT/8HZ8mPLjTpdFvoPQG/7916ZoerdIvTgO
	2akxF+Bbw4dpdmjlFXvhuIblEBWL16wX89IfkLXIh1+KXivr61WpEOALOXrKLGeEmN8KfhAiayl
	K1GD52Bfv8YG5t1VV6Wh7H/fftlAiFaUWy5zyoXt3oLqkYVQ+UA/3Pkdp/HOOHA5CMlo3HMw94v
	UFOTaQXDDhTs+nb5hgjo0bvNUxXEnVcr4JMEJiTOBMiK19EGRXW1FOAcuZtR89hvgEbH5bNRAec
	yEhiPg8sbkpceDPRx+qOE7EUjk3oDq0yanDIMGQ8hMc+G+bxaX5wCTKHMRfJgZmDk8CbTUacgGD
	sIzX3Ptg9+Z9+bTB6y2jQxkekPgQEUsbay+/fZMq
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr4421290eec.35.1796461809229;
        Sat, 05 Dec 2026 01:10:09 -0800 (PST)
Received: from x1c.tail178f29.ts.net ([2406:7400:bb:fb44:feef:834d:2032:98d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm18481629eec.3.2026.12.05.01.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:10:08 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	varunrmallya@gmail.com,
	kc@kcsrk.info,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	ngs@cse.iitm.ac.in,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf 1/2] bpf: Give a raw_tp test_run program the largest context when it does tail calls
Date: Sat,  5 Dec 2026 14:39:33 +0530
Message-ID: <20261205090934.3813585-1-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPUDKyHAFXUXdp_@x1c>
References: <axPUDKyHAFXUXdp_@x1c>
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

BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
max_ctx_offset of the program that it runs. The target of a tail call
gets the same context:

  first:   bpf_tail_call(ctx, ...)      max_ctx_offset 0, ctx_size_in 8
  target:  r0 = *(u64 *)(ctx + 96)      out of bounds

The target is not known before the run. Pad the copy of the context
with zeros up to U16_MAX, no program can use more.

This is the raw_tp instance of commit 08c987904970 ("bpf: Give a
syscall program the largest context when it does tail calls"), which
applied the same fix to the syscall test_run path only. With KASAN
and BPF_JIT_KASAN the raw_tp path reports:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff88810486a818 by task rawtp_chain_leak/285
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

The copy is accounted now. It comes from kmalloc-cg or vmalloc, not
from the caches of memdup_user().

Fixes: 04fd61ab36ec ("bpf: allow bpf programs to tail-call other bpf programs")
Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 net/bpf/test_run.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9ded9..31c4c656d39 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -782,6 +782,7 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	u32 size = ctx_size_in;
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -804,10 +805,18 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
+	/* the target of a tail call can use that much */
+	if (prog->aux->tail_call_reachable)
+		size = max_t(u32, size, U16_MAX);
+
+	if (size) {
+		info.ctx = kvzalloc(size, GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
+		if (!info.ctx)
+			return -ENOMEM;
+		if (copy_from_user(info.ctx, ctx_in, ctx_size_in)) {
+			err = -EFAULT;
+			goto out;
+		}
 	} else {
 		info.ctx = NULL;
 	}
@@ -842,7 +851,8 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	    copy_to_user(&uattr->test.retval, &info.retval, sizeof(u32)))
 		err = -EFAULT;
 
-	kfree(info.ctx);
+out:
+	kvfree(info.ctx);
 	return err;
 }
 
-- 
2.53.0

