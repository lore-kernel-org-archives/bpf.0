Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051884;
	b=jqJg93qiIOpRMWbh3AK96hJHbtcVw9RYmOcZEj1foufk364sSvHjZFgna548/zLitwlv
	 VXLJNNLc7tfkQyvbVOx0fAaQgygM3WKn1rQzH3lD3TO4F+TByqmsRVFIo239Dky/GPBVe
	 ipvqS9X+wW+DJKitXy7uaRp6Nn2UBAn/XE8hmhx3oP70TPVSpgxSjGFhg9ZDrBBQf85ej
	 5jf0u0+T7bNEna9zYO+VVnlbS1FsaowFkZvyn10qYFKpeceiCGNW+1F2ioOmWRZo0TQ32
	 qihyK55Ci9MpeOTMUeTqwnOSRiw80SfLu9FDWt+JUs8wA57SbncIXdKFD+HiMSX2LTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
	b=t0J7jlrPOcJZTARm3ZqbCKnnhew686L84rutDOIHdL046NgApMWnfCGhod6kZg2bFDWx
	 cBZuWTS7FdngIligV5X2TDDabNevhPEs1VfxQFHUSY+edhz6Qdz/dSXZq1njFFD3lnWTR
	 KVT4M8WGz6hwKnmTDyIr+2F1G63Wky24F2WdTmJeD+5XYLs+2As2A7MdUdawqQ5BWNzPL
	 yMTiGbFQ+HJP6rjbyH//6Of5OU19bXyNpqyHLmX3qfScjyL7YkOl7Q5CNOcy0YkTukljR
	 i21PrmBTAZJnxVn5GzNktTiIcAhQmgnkHpZDbGzdabmkCItDMpPAX8Tw8znQDGzJ+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6961A606A320
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 15:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6961A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070781f63so5002818b3a.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 07:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051884; x=1796656684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=xOIVXlmDtu7tKxyGCFJEdUTG29zDPRUQtnn0TxLDbQweReNS+dhVknciuA167+y9mI
         OjsrtyzTUBBherBEYLREYdILbUxh4m6UUSy7E+/8pFzPIgCtEZoeouTvKZhV6Qz2Fnbx
         /X/ncHs6iVkra6yOr+QrAwSZcjBeeEjGfrmwwxiViEL2GmqjkvYeXkzw7pUqPm3F2rES
         sz6CyKAW9bH7s1l7SmDU3LNQQaSb9xP6F73I9E0RHPxkZswov9q/FN+ieEyhzyeL5Rpa
         O0hJOM4K95DGmwPmIjHoGVv3oUFPfqlnFLzhJy2KyAbLAVYLz1xN5Q42b9yIYlq0TdW5
         o0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051884; x=1796656684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=afJyyQ8EYUDCw3AyA54dQzuQraTWthgWg/KZ5n/XrsuNRHPF1iu3cEtZsdJcYsJrm4
         Z9IG4cUdFRKZkfpJPKxwbL879lVJ/PKLLz/dpR1QhDSxGnKHXyza5msQJeauEfE9I2qh
         dLBMkL3Hv0mdzcNHoXwEG7joYMfi2EQ0BkjAp2g/DpC4dcgp9bx+qKNJuAabEWTW7FlO
         VCrOMGbz7fTfO9Uo2LEJmdM1jqAnYlzTK7wkXc8LX1+LjTVha2NafIxGT+BWuOUL4Ske
         i2W3Okz/o/fQwDHSV8xa5xi33l5oz+4clkxshQZqmSPgrHaFTQ3FyCgGRKF8D+4wjBbd
         LgUA==
X-Gm-Message-State: APuU4Z+SEtJRrTDE3e4STsQ5LoTLFpJQRJ6jgsd9YhLm4/BKoQDo8OUb
	flvNGm/zPl5pOH1dY8pn4bYkY5IlGpoAIRl3IaMO7j3TMKWRZUWBZGvANlnLlA==
X-Gm-Gg: AZFdTZc7W/a9PR+SnxFUheih3MvgXdFyECTkc+zcUuerDosllXI4lfPQW6X5vdhCTPh
	gMIvBiN0ZcWhIz+1vMptZMbfGFKGgXzMkDP/cM8csso3nfeKT+N63yPDLGZfAD7RjEOy6ueG7SY
	tBkiEZyV1Ga8HxDWEq4FtWUC98b3G/NdNWNLm+6vHlYR3yOvmv3XdWHB8/gjCx2SwlpwvebVC3q
	Aku597oIMTWo6dek96ohegBfZxiQTXehXeqPEoet6TcM+Bms+oMfRD09CKSC5HFnXbGaKRLVZxM
	xDct60kcNwZAnmlngUurNQVL6R6ng67TEc69a/namBRrfZDPpyjkerW5AVxfk/KzLQy4GNA+iYj
	Y2jrPWMJ97LIo0MdkodKO8C+K/K5qxDlgwob3GCY+NvDaq1x7tjFv2bjOvNL2WtHKFGv0WQh/5V
	oi7oqLxXpKQWuhygBKIxoQ3EZUq+VRQpQdYxq35El4rNBS6Y+n1HsYWDIevFL4MRZR0c8yl3jb4
	fdao+wfRSE/yNojVP/ZEo9zUDAMHzJaONTHtHGhTenfkyNv6mg7YjKxx8HYlrCb7qSI3dcuAoqm
	mbLzNRR5N7KCxtrjQLJVQmbbpctlMPy2+7zrUyKR/VAOKhuqCFEr4YgihFBeob8T
X-Received: by 2002:a05:6a21:170f:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-4014c34e75amr38237433637.67.1796051883589;
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm17888499b3a.44.2026.11.30.07.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	matt@bobrowski.net,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion guard
Date: Mon, 30 Nov 2026 15:17:50 +0000
Message-ID: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__bpf_trace_run() takes the RCU read lock before
bpf_prog_get_recursion_context() and drops it after
bpf_prog_put_recursion_context(). With lockdep, rcu_read_unlock() hits
the lock_release tracepoint, so a raw_tp program attached there runs
again from its own unlock until the stack overflows, even when the
program is empty. lock_acquire recurses the same way.

Disable migration first, check the recursion guard, and take the RCU
read lock inside it.

Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 kernel/trace/bpf_trace.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..69cc4d23ff3d 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2134,33 +2134,31 @@ void __bpf_trace_run(struct bpf_raw_tp_link *link, u64 *args)
 	struct bpf_run_ctx *old_run_ctx;
 	struct bpf_trace_run_ctx run_ctx;
 
-	if (sleepable) {
+	if (sleepable)
 		scp = rcu_read_lock_tasks_trace();
-		migrate_disable();
-	} else {
-		rcu_read_lock_dont_migrate();
-	}
+	migrate_disable();
 
 	if (unlikely(!bpf_prog_get_recursion_context(prog))) {
 		bpf_prog_inc_misses_counter(prog);
 		goto out;
 	}
 
+	if (!sleepable)
+		rcu_read_lock();
 	run_ctx.bpf_cookie = link->cookie;
 	old_run_ctx = bpf_set_run_ctx(&run_ctx.run_ctx);
 
 	(void)bpf_prog_run(prog, args);
 
 	bpf_reset_run_ctx(old_run_ctx);
+	if (!sleepable)
+		rcu_read_unlock();
 out:
 	bpf_prog_put_recursion_context(prog);
 
-	if (sleepable) {
-		migrate_enable();
+	migrate_enable();
+	if (sleepable)
 		rcu_read_unlock_tasks_trace(scp);
-	} else {
-		rcu_read_unlock_migrate();
-	}
 }
 
 #define UNPACK(...)			__VA_ARGS__
-- 
2.56.1

