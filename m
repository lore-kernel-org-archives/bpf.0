Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333431;
	b=cIGdUouHBPWRZPC38LGXmISyyCGOMi9khDsKYNG5SzYhygKL3G5I9/CuwPBKha5I7jFS
	 57uGWfls3RoLrwptDvezcdlKTMNz17Evkc9Mpw7ww+Sp/dQhR3YxjwiGIiJpWpUH5HEyb
	 IsbPJukgqXTehqbWmmoSrwPNeISLu00aMZe0lPqXfi6v7jnub+4me83lyKjuw/QZrw5PI
	 13gsYt5H/3JrCp9KIL0xTZwnKyzywTyhcJNXr4QZf74Wq5sbWY8xl/ZFzgmal1HiZgUHc
	 w7sPuBJ5s1c1arogVjOnQ2vPf/4n9YNevmwNQKRTKrFi0WXh6DJG/kL7UEiWSs9T+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
	b=1iKQW91fiQfMJMvhwC26GfQd9enh0QDXaB6jhXdeFO8Bu45DhBr3s5brlQzh+jJluwJ8
	 8rkCyJ29OYQneiqAeDiAFgnkwCzuQ9ntIlT6jsjmcDiq+13po8O4o//ARcbo9t1VzGt+h
	 4lm3CY5t/WOVcksAqMsmoYXUIsuUHwvk4Zor5ySCNgzfeGheDAIQ9K1uecyDzzq+/pyKF
	 ivh4gCmEry1lbT5EvfD41FPxjHIt7jdshBC66XImE8+3nzfPnRvl02902i5EQXeytoX59
	 W7a3DbhEZow8TWSt2VK6GEkrxLRKCKFLpSgm3TEUyM49YjzW44y1xWx3f9kks+GKvvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXryI4Cp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B5F606A320
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXryI4Cp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7211657eec.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333430; x=1798938230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=FXryI4CpSivXtkxrXu+unIlSl0Uiw2lynQWwZ0JZ0LAHKZcpKMR+8XLmQdl00jEzy5
         L0bb+ySJb3qVegUrPZHVcJc4K/u1kDkpuo+kgAxtXntSX+tECCH2C6zPUtcC9e1DNuYg
         NCvMqNFXxxzyeQU/qVb7NaE4n9Di5EeVNoMkLxgyTZZq2nakKcwQEUlFUhYJMDPNONID
         qRbSdqCsJQ63SEwOXYTWSqXq+I1oXDIDHG12M+04sCxoxuaE+yvmp3+oOVAcdQ74SEN4
         B5e8VNWoTgGxfFVLDgGMkXqx+XEA/vl5ZK5QWVnolWX0Hg+pjrSTJ1k6KjoWiTs5sp7F
         psfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333430; x=1798938230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=B1+RkUlHctSpKRUjlQPkhAdeoUUJHOaFk4Fu5bGca6Z1ATnBe4F0CIfRNuba2EB9Kl
         DAld0H4erKNrd660SPS0IC8bbyCsHzz41hoeecA/pyxBeY2lSiVkFnN6jenqr6/WRSMK
         KtGUF4JiYDOnzkvX6687jx4u5lD3vISiFb9UeBDy7Rrudj0+lZmgq9y3bEixb0GiNLIy
         m9j8jQcbc09AFFTzJCe8pbWf4CwSWHLAaiMAeyRhUX6Rmk8MRNXrVLu6ZDoM0WsOs3Ye
         VbrmiSJfEBOG41ShklVxUe+dmI1lUcyN42qexn5Ee2wfCNUk1RrJFZ6u6/cPPMswXxfT
         4DMQ==
X-Forwarded-Encrypted: i=1; AL+hErFHJP3iOe7cg1Yy6h3WLuJxa08J9bHbilYZy2xdGYxwq1+v5xP2vb9IkkDl1R8/NWHZxpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1j6x00PMy2pL/6kK8Gm8S0ggGhOSE0nVi7DJ0EEYHjS6fQghO
	6ie+Ekho7C7RjcdtSQz5sGQfZiSyjsBD5XgC3mkPSonE6Q2eSnhBX3LS
X-Gm-Gg: AZFdTZfG5WK5Eb1PAqXhrI2EL3eGTkm+3AKgLDwOb0T9f9UA/YHER/WpZpvcaoJHUyQ
	fQE13WIU8Tzeu31rC04vZNhsQp5nnxJeUOOLSKQsKZBte4pB2TdBNse+UuWw0Fiboa9AgXl6yjQ
	6+ufJyZiZuJ3QZP7C+TjTYjd/rrCphyc2mn5wnx+HJ9iSzdVnZj+mSb2UDa7bACj1nVo+/31T8V
	XVycuEGjzSJlUlYc6azdLqXhyiMxNARDJWpFzRe/4k52ld/oPWuOH4X96uS7eF6tju40hOA7rMt
	ROtS+0NDlUcE0sB8i4Bx9BjCpv/Kn2r6fOtQvI4uB6UmciVBT0GT40pb8KPpcXcgckhfG2oRCJU
	28Ncm1nuuTG6Ppje4qlweNhf5ic+m4Synoc0VqPXwZDcOsfS6YkqDESNZOpKhC9CsJ/Nhunlvo9
	DhLCywz8XP+5TReWLdz4B4rZJpeWDM1OFfoTfnToDGVs62qeykZoTekt7P8QgrQTyo12f5y1Eu4
	+RR++1MM6MfP7SnlftFRNiEeqyXqtDbBUSkcH7LhFiD1ctaGDiHXUk6lGdVOEn5hDnZq6BFVQiC
	zXAMqtKzDQ+QVuSC84zsFPPzFtcqROY9sVmTdbyst13nIbeDqbk3fhPjmRMSu2dE4dY8KQJ6FRe
	lEz0dU+dLBHR5BD1A/kWhSrFPcWMFII2e06JM
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr22507681eec.27.1798333429527;
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13396783eec.18.2026.12.26.17.03.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/sched_ext: scx_simple, scx_sdt: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:45 -0800
Message-ID: <20261227010345.181-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and simple_select_cpu() and sdt_select_cpu() then insert the wakee into
that CPU's local DSQ. Two tasks that wake each other through a pipe can
keep the local DSQ occupied, so the CPU doesn't call ops.dispatch(),
and a task in SHARED_DSQ that may only run on that CPU can wait until
the watchdog disables the scheduler. On Linux 7.3:

  sched_ext: BPF scheduler "sdt" disabled (runnable task stall)
  sched_ext: sdt: kworker/2:0[94407] failed to run for 30.480s

These are example schedulers, and they are meant to show sync wakeups,
so keep the behavior and describe the limitation where
scx_bpf_select_cpu_dfl() is called.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
v2: Keep SCX_WAKE_SYNC and describe the stall in a comment instead of
    clearing the flag (Tejun). New subject, and no Fixes tags since the
    code doesn't change.
v1: https://lore.kernel.org/r/20261216200009.99151-1-alizademhdi@gmail.com

 tools/sched_ext/scx_sdt.bpf.c    | 9 +++++++++
 tools/sched_ext/scx_simple.bpf.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/tools/sched_ext/scx_sdt.bpf.c b/tools/sched_ext/scx_sdt.bpf.c
index a1e33e6..c487913 100644
--- a/tools/sched_ext/scx_sdt.bpf.c
+++ b/tools/sched_ext/scx_sdt.bpf.c
@@ -616,6 +616,15 @@ s32 BPF_STRUCT_OPS(sdt_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 		return 0;
 	}
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc_select_idle_cpu(stats);
diff --git a/tools/sched_ext/scx_simple.bpf.c b/tools/sched_ext/scx_simple.bpf.c
index cc40552..77fd75f 100644
--- a/tools/sched_ext/scx_simple.bpf.c
+++ b/tools/sched_ext/scx_simple.bpf.c
@@ -57,6 +57,15 @@ s32 BPF_STRUCT_OPS(simple_select_cpu, struct task_struct *p, s32 prev_cpu, u64 w
 	bool is_idle = false;
 	s32 cpu;
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc(0);	/* count local queueing */

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
