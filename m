Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713763;
	b=PYgfa95pwtVXj7NPodvW61IPO8aKhBG3WpxcriTaBzzwA3TfdwAEOzJBGIVZHSq5KsSg
	 Dxj2X1Gg7Y/IgHA0Ui0v5pO+k4DZxC1/kzVeGbsEdSfWwYSs7d7lVnp+ixDWznnsmpG+H
	 6aiGZd5JOZEI5kHs2+A9/AOkW9KpkTh8jn78a28MD1bbmRa9ae3bnMlsq6xa4GVZZipM3
	 JCDnihuk6kYeX5vAK6FhfjFcTybiS6G1yW8i+xCSzdwtOmU4rUgSMRrsM5r76XBh+6hKi
	 44mvmczXotEMvdrnsq+rf1AbQbl1BBOffDBHK2VOd564sr+YYNE2162PQARPKhQdleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713763;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
	b=EiGT8RsxmN/gQ/ABQghD4ys9TCU0VjR86H5kBKOWQ9CgjZHAIW8I2aGtbKB84kYKBAuz
	 voJNKXoXfom7AnJa9GCXAtuRzyi23EXvLTZ+ujFKzFZJ2dxRIRL9Vx7oJFriUvt8CUsyz
	 jEo9UOMF1PJpi9ndZLNR/SxwXmG0LygNtAp+HJg4XvWUykYcL3B+SQYVcm1gjYnkx/JR5
	 Mejq3+DDL+7E4V/OE74cq9GePZkaj2JYz0xMYKgMPkwbLEe6kFKjn8sedlwo6l/M3Zv4v
	 4fIPxr4Gpn2c1zxA862sPcqUAaW6tO8JpZ3g9wciPuvfMtRXeISqDpcidBUmF1/Ap3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01D3606A688
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01D3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso7517543eec.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 23:09:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713762; x=1797318562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
        b=MdnT/p88dYLJArNzhjqNooL0FbYUu7XnLAllONQUcU7eAsTGaiKuyQFtFEdoJB7jHq
         3HMgK2Qf1FR+JvcAJz0Do8pqjssVH+zmP/zAuUthyvYS64r/pN/u7HzmZx8HrC+GBoNT
         +y/JObDb47ZTUZmxYCZCcF3P/4EblUMSjnE9oFvTMimdV8Rx9aYG1xSyqeLEuWoiyfkB
         gi49sYJst1bkqyTU+4Lyl3nPe7C7CuBYbTD/8ub0yvwS+0Ai9juWbILf5V9c9IiAjpBM
         3TeOzcv+8YSkPwfzBkxYoZL3uwI3KW1pP3KO9tKxgI5ZYg0/vNwpBuagzHpoOo7VLTtW
         +nNQ==
X-Gm-Message-State: AB4q+uEPfARYOh7yvAYGE/kfhjTZrHT3GEEqiWSs+ZTtjHEdfqIEaLAr
	8mZa6tUdIX/ievqejLZwfkWd6n6jAKXPWAKoZGtP3cqktKLmP8sWtwM2COvZQA==
X-Gm-Gg: AZFdTZeSrlZE9/FdD3jC38CpoiZvBLyTyy23TEAXSaHPohJ833jnFCf8t4iDbrIYxsR
	ESnSNWU57NTvHJGxnzaQz5FYHWrBirQ8FtbHkYmNsFInwHv2DctOPVtd+Us2WUfzCQ9E2zVTShn
	NiRKB03Ab5vIeoAsTaur9SH8djI0GrvuoU6vsN7i1IJuavoF0L6o7IEqB2JUadXDxzBu4W9UNRp
	vcorHHkgy7GEHJml+Y85IJcfVmf9KlhtUrkNV1RxIlpTBKDDyxcecp7ryOX2ns38RHUIRtL4X0v
	dXE7LPAgqWOlCVPQHF7AzfQ/dlIzCF9ZNXRSckg7/jhWOG/ClGvLjwngqBdk51+qb0nP3YXqvek
	+Fqp6pzf4S35WZKYjxqcR9Q5h22d/tVrfV4kixUl3mAmdKtTNPu+GWfwDq2AZoPJKPsD4RWBLBk
	602yge0enczrkyjj1InfRO5oJogLvHNn4uZJ8wIzjGLqeCVvdPjYgGaL/OJ2rjvslyH4r9AEgmv
	CajW3C8l5DQs9Vo6QOfM1KSxCyN2K+SAZ3ITTMNBYQd3yowB9io7FIWUekBmacIGdfPs1TEhWPP
	YHlpczttexUvrg==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr11743115eec.12.1796713761798;
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in test_run
Date: Tue,  8 Dec 2026 12:39:04 +0530
Message-ID: <20261208070905.128385-2-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070905.128385-1-r41k0u@ubuntu.com>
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
  target:  r0 = *(u64 *)(ctx + 88)      out of bounds

The target is not known before the run, and the tail_call_reachable
flag of the entry program does not fully account for who can reach
the ctx: a freplace extension that contains a tail call can attach to
a raw_tp program that has none (bpf_tracing_prog_attach() rejects that
combination for SYSCALL targets only). With ctx_size_in 0 the entry
even runs with a NULL ctx.

Allocate MAX_BPF_FUNC_ARGS zeroed u64 slots (the raw_tp verifier
limit, see bpf_tracing_ctx_access()) unconditionally. The first
ctx_size_in bytes come from userspace; the remaining bytes up to the
limit are zero. Empty input keeps its old semantics: ctx_in is not
touched.

With KASAN and BPF_JIT_KASAN the unpatched kernel reports:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff88810486a818 by task rawtp_chain_leak/285
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

The copy is accounted now. It comes from kmalloc-cg, not from the
caches of memdup_user().

Fixes: 1b4d60ec162f ("bpf: Enable BPF_PROG_TEST_RUN for raw_tracepoint")
Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 net/bpf/test_run.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9ded9..3479d6bf177 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -782,6 +782,7 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	__u64 *ctx;
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -804,13 +805,18 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
+	/*
+	 * A tail call hands the ctx to another program; back everything
+	 * the verifier lets a raw_tp program read.
+	 */
+	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
+	if (!ctx)
+		return -ENOMEM;
+	if (ctx_size_in && copy_from_user(ctx, ctx_in, ctx_size_in)) {
+		kfree(ctx);
+		return -EFAULT;
 	}
+	info.ctx = ctx;
 
 	info.retval = 0;
 	info.prog = prog;
-- 
2.53.0

