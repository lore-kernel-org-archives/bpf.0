Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100223;
	b=Tqz0tdhBbOB+UGFDJO9vQtvNJdgk3j9au9jlRRRvx5DHqn0SXaYoN2kaA+Y6MifeHh4J
	 2S8FrltJQ4QXC4pe0te5OKqnBDuINKEjd4ILG64jcLZHfHMmbn3rmgw5J5dfpPWzSRxrL
	 fU6y2Xtp2mjWjuu17Eg5+nmAaArZnWP6c/8zwkPqO3kQtvwDgbl7MDGZrf09RV7Q1UYiT
	 N4pMZhV/fUaTT8eb0fAy600fFS2sWmPsQ3dYMwq3voy2vnKfOuYorxhVv7Q/asWIh/rzL
	 Egh2X4sZVFKAmuYBmVaCHQxwrAueL/GT/F2e55FiPhb1LcEnkl/ZZlEDm61pCzEvvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ajoFlZqVHFEmjKWltNlQhRAvGM9FGnv9GOxztaa/v7w=;
	b=rWlUa4ST9y7APaEiT3WxZ//FwKlsfIrk8M34fKWm4OJtFyu2AoK8N/AWfne9UKMFZvfj
	 z7nfnbRJj8JM6x0Qsh5CsNXcPEOQ7ID3XoOAadvep8cVKtA1JkC3w45BHNgBOXHTKFZ8t
	 OiherSthFXt12OoFNpmWZI8Qg2cW9jfkJ3rxbE1nyRWjIygIPOCoTEPvGAvstFgdqo/qz
	 agF8/2kfMVoICk5X4/pnQLuIDNZV3zdblIZ9HufRpm3ZBkoXMqErsue69Y8oCEPtYybHy
	 a49FipCpnHXxw1219lHFFIpskUQFcqzzuK+z411PXEn3Qkg5Os8Dq2FAk0+NEo3RknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVcL7PM6;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C92606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVcL7PM6
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a50e0f92so1883355a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100222; x=1796705022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajoFlZqVHFEmjKWltNlQhRAvGM9FGnv9GOxztaa/v7w=;
        b=aVcL7PM6cf22DrQ5PHbuASVOTkqBOZW9NMsZ1a3zA98KCboMAjp1zObqXg3eKfLzt+
         UyEaTcrnzaSSWLQMo7qh89XhEruMlIK3SU8eBXpNPw7Xx9n9kPtG8tM5+Z0KN7PPB7er
         +ixsk8mwj9IoIeALaTLSpBMVJ9/uSUyrSlkJQML2g0rnmphYM3kCWJKn0MWQ02cb8vbr
         2Ndpvw6n1yLcvz1yILgphvJFISyAAFQmQUbYvmyYGsvhPl0oYqAYjJrhIZ2li84FKggH
         vo4B1+cp7k0PExS/P6Dubd9bCmb/xRa2W7vrNlMUw1kIIEPTj2t2HZrNcxxUFVftauYf
         mshA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100222; x=1796705022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ajoFlZqVHFEmjKWltNlQhRAvGM9FGnv9GOxztaa/v7w=;
        b=OC4TicWj6c36MSjl3cXCS+TOLBjmw6IvEfAmUcO4RzULf/87C8ifbGib6uL+/yV7Cl
         qggAaDEJDmt5kNmdyiFT+63r6rtF/cJ4nYojEFO8Io1Jl1vz2wySnBJOum1mCDC9TnEf
         h56O87+LIN/PHotu6I1zWKHPXWBC+87UPfiMQ9/5tXeEe1u7IDta1ELvG1110sVEFPzG
         Fi/xUQyMFqfS9T7W/1h8LJEaHS9jgfKviyfHYSic+EAWVQ3wM/TvC8xUVAlu4v1czKTA
         5wXcIEq33DctmfLqfjjB9REbNl859CkMMhm9hS718pxj6hHGmec8xlctXYvR3w/gYJY9
         aKLw==
X-Gm-Message-State: APuU4Z/1ZGKkxx0G7vSDfaclm4UaruvGbLnJ7g3EO3FtjeCtjXdat9xi
	/1usrb4SCFosvnAzPYlVeazulXeipBYfWheFhNILknJaUlrWeflCBvY2JBTqhC1h5nM=
X-Gm-Gg: AZFdTZf8WjC7GsxIi5f610a4QTT+59Uk28Q0+RrLKdi6ohVeHfyVUB+81CoOx52qhNr
	vKw6afveb+vg5hnTzptcAo13UIKbpiEWEKjkBXArPsbZbi+TtTebSPo/c6qLflO6mCfzbcJiCtl
	3AqXmuc93MOxftRX2uBTt0rZ1bMHC/HmWgaMwMueSZgBNml33heIjpVMKrrNDAueUK9xZvO/TCk
	YD0mYlvYJwbi6seImmZHj7lSnkE+emycRjrqEHEGf8CaPXTjP2vE1uOXqrbr9W/zaEKEBHNuTUB
	VYlLqTdzTH7wf57Ux3RSOq20I94P9+efUQM/N25aX0ZSqdUP4B0cq6H+bQcAsfgeNfei/7QLBab
	sWQbhs3upgV/j+qX0p9XD1mxCtpOIjHVvefIDWYSLWyqjX1agV9dksligNL20ffFgjLbQq/emif
	o03gBzor8GO9ctYtA/mf6ODa8QvlAu/ykj1oHy+9V7p2QxggieaQHZV7A0daxwB/E9Nic9rHnEB
	w6qfMw+H9t9m7sTP4SzATe//yWKox+vuYNWFfRwR56nO7jddPKAqcnJgD3vgzcHYwE1faifxUUM
	ySwMHzMU59rQFd7r/GGjTP8LZ7YDdytyK85/7YNIaU4mboGdmhnoENVzIRlWixiHB5mb71tuufT
	bRhEN347mC0Re5zpA5GwAwDNWJi+DsWAYrsD/+G807uUBKdNtyuE4m/atpw==
X-Received: by 2002:a05:6808:1314:b0:53d:c86f:d331 with SMTP id 5614622812f47-57a06b2181bmr34513750b6e.5.1796100221711;
        Mon, 30 Nov 2026 20:43:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35e5ab03sm26446807b6e.16.2026.11.30.20.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:40 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 70/73] bpf: Tell struct_ops when cancel_exit returns to the kernel
Date: Tue,  1 Dec 2026 05:39:37 +0100
Message-ID: <44fb85933f86c5a16bf392203cf38d26da79c013.1796099738.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14682; h=from:subject:message-id; bh=uDoW4MBh2YpXBWtl/RPWVEWVL1unCDWv84GnhEsUrvc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb8mKDVK3A+5yVCpufJo9gfWx/UH/uMTcNufSvYauB3LP FEZ0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCIavxgZHhzJKJx/z3PqIskLKnw1u9 vnMS9J8RT5IV56IkXH8OeOF4wMh+RUcg48W37z1pHs1Yqrdz1+WtMV1xbe5/A9QmCB0pbFnAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently ->cancelled() of a struct_ops is called only by landing pads that
end with exit. An async callback that may have a caller in the program has
landing pads that end with cancel_exit. When the kernel called such a
callback and cancels it, nobody tells the struct_ops:

  static int tick(void *map, int *key, struct elem *e)
  {
          while (!ready)          <- the time of the loop is up
                  ;
          return 0;
  }

  bpf_timer_set_callback(&e->timer, tick);    the kernel calls tick()
  tick(&timers, &key, e);                     and so does the program

The landing pad of tick() ends with cancel_exit for both callers. When the
program called tick(), cancel_exit returns to the cancel_goto after the
call, and a landing pad of the main program tells the struct_ops. When the
timer called tick(), cancel_exit finds no cancel_goto and returns to the
kernel like exit.

The verifier also assumes a caller in the program for an async callback
that calls itself, that has an unwind_exit, or whose address is not loaded
directly before the call of the helper that stores it.

cancel_exit looks up its return address at run time. When it finds no
cancel_goto and no unwind label of a helper there, and the address is in
no BPF program, the kernel called the frame. Call ->cancelled() at that
point, through the new bpf_prog_cancelled_to_kernel(). Every cancellation
that ends a program now calls ->cancelled() exactly once.

The JITed code of cancel_exit calls the lookup from the frame that it
leaves, so the lookup returns into the program, and bpf_prog_ksym_find()
finds the program from that address. A kretprobe or an fexit trampoline
would replace the address, so the lookup functions are notrace and on the
kprobe blacklist. That now includes the two that the arm64 JIT calls.

Two cases need care:

- An unwind_exit of the program that returns to the kernel does not call
  ->cancelled(). The program chose this way out, as it chooses exit.
- Every helper passes a cancellation on from its unwind label. Kernel code
  that calls a program with bpf_call_cb() and ends the cancellation there
  has to call ->cancelled() itself.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 45 +++++++++++++++++++++++------------
 arch/x86/net/bpf_jit_comp.c   | 30 +++++++++++++++--------
 include/linux/bpf_unwind.h    |  4 +++-
 include/linux/filter.h        |  1 +
 kernel/bpf/core.c             | 37 ++++++++++++++++++++++++----
 kernel/bpf/pads.c             | 21 +++++++---------
 6 files changed, 95 insertions(+), 43 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index c41e649c735f..c3547c7e4c55 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1779,16 +1779,18 @@ static int build_landings(struct jit_ctx *ctx)
 }
 
 /*
- * Where a frame that leaves with unwind_exit, @key UNWIND_EXKEY, or with
- * cancel_exit, @key CANCEL_EXKEY, returns to.
- * The verifier made sure that unwind_goto follows a call in a prog, and
- * cancel_goto where the callee has cancel_exit. When the kernel called an async
- * callback, it's exit. A helper that calls a callback has a pad when it wants
- * one, see bpf_call_cb().
+ * Return where a frame with the return address @ret_addr returns to when it
+ * leaves with unwind_exit (@key is UNWIND_EXKEY) or cancel_exit (CANCEL_EXKEY).
+ *
+ * @ip is the return address of the lookup. It is in the frame itself when an
+ * insn of a prog asks, and in a helper for bpf_unwind_leave(). A kretprobe, the
+ * function graph tracer and an fexit trampoline replace it, so the callers are
+ * notrace and on the kprobe blacklist.
  */
-static u64 unwind_target(u64 ret_addr, int key)
+static u64 unwind_target(u64 ret_addr, int key, unsigned long ip)
 {
 	const struct exception_table_entry *e;
+	bool lost;
 
 	e = search_bpf_extables(ret_addr - key);
 	if (e)
@@ -1815,19 +1817,27 @@ static u64 unwind_target(u64 ret_addr, int key)
 	 * for that at load time, see check_cb_pad().
 	 */
 	scoped_guard(rcu)
-		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
+		lost = bpf_prog_ksym_find(ret_addr - 1);
+	/*
+	 * A cancelled frame that returns to the kernel ends the invocation, and
+	 * only here is that known, so tell the struct_ops. unwind_exit is the
+	 * program's own way out, like exit, and is not reported. See
+	 * bpf_prog_cancelled_to_kernel().
+	 */
+	if (!WARN_ON_ONCE(lost) && key == CANCEL_EXKEY)
+		bpf_prog_cancelled_to_kernel(ip);
 	return ret_addr;
 }
 
 u64 notrace bpf_unwind_target(u64 ret_addr)
 {
-	return unwind_target(ret_addr, UNWIND_EXKEY);
+	return unwind_target(ret_addr, UNWIND_EXKEY, _RET_IP_);
 }
 NOKPROBE_SYMBOL(bpf_unwind_target);
 
 u64 notrace bpf_cancel_target(u64 ret_addr)
 {
-	return unwind_target(ret_addr, CANCEL_EXKEY);
+	return unwind_target(ret_addr, CANCEL_EXKEY, _RET_IP_);
 }
 NOKPROBE_SYMBOL(bpf_cancel_target);
 
@@ -1843,21 +1853,26 @@ u64 bpf_fault_unwind_target(u64 end)
 	return e ? end + e->fixup : end;
 }
 
-/* The offset that the epilogue adds to LR once it is authenticated */
-static long bpf_unwind_fixup(u64 lr)
+/*
+ * unwind_exit calls this with the signed LR of its frame. Return the offset
+ * that the epilogue adds to LR after it has authenticated it.
+ */
+static notrace long bpf_unwind_fixup(u64 lr)
 {
 	u64 ret_addr = ptrauth_strip_kernel_insn_pac(lr);
 
-	return bpf_unwind_target(ret_addr) - ret_addr;
+	return unwind_target(ret_addr, UNWIND_EXKEY, _RET_IP_) - ret_addr;
 }
+NOKPROBE_SYMBOL(bpf_unwind_fixup);
 
 /* The same for cancel_exit */
-static long bpf_cancel_fixup(u64 lr)
+static notrace long bpf_cancel_fixup(u64 lr)
 {
 	u64 ret_addr = ptrauth_strip_kernel_insn_pac(lr);
 
-	return bpf_cancel_target(ret_addr) - ret_addr;
+	return unwind_target(ret_addr, CANCEL_EXKEY, _RET_IP_) - ret_addr;
 }
+NOKPROBE_SYMBOL(bpf_cancel_fixup);
 
 /*
  * unwind_exit, cancel_exit: return to the pad. LR in the frame record is
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index fc57ab6a238c..c3edda0392fd 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2412,16 +2412,18 @@ static int add_unwind_exentry(struct bpf_prog *prog, u8 *image, u8 *rw_image, in
 }
 
 /*
- * Where a frame that leaves with unwind_exit, @key UNWIND_EXKEY, or with
- * cancel_exit, @key CANCEL_EXKEY, returns to.
- * The verifier made sure that unwind_goto follows a call in a prog, and
- * cancel_goto where the callee has cancel_exit. When the kernel called an async
- * callback, it's exit. A helper that calls a callback has a pad when it wants
- * one, see bpf_call_cb().
+ * Return where a frame with the return address @ret_addr returns to when it
+ * leaves with unwind_exit (@key is UNWIND_EXKEY) or cancel_exit (CANCEL_EXKEY).
+ *
+ * @ip is the return address of the lookup. It is in the frame itself when an
+ * insn of a prog asks, and in a helper for bpf_unwind_leave(). A kretprobe, the
+ * function graph tracer and an fexit trampoline replace it, so the callers are
+ * notrace and on the kprobe blacklist.
  */
-static u64 unwind_target(u64 ret_addr, int key)
+static u64 unwind_target(u64 ret_addr, int key, unsigned long ip)
 {
 	const struct exception_table_entry *e;
+	bool lost;
 
 	e = search_bpf_extables(ret_addr - key);
 	if (e)
@@ -2448,19 +2450,27 @@ static u64 unwind_target(u64 ret_addr, int key)
 	 * for that at load time, see check_cb_pad().
 	 */
 	scoped_guard(rcu)
-		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
+		lost = bpf_prog_ksym_find(ret_addr - 1);
+	/*
+	 * A cancelled frame that returns to the kernel ends the invocation, and
+	 * only here is that known, so tell the struct_ops. unwind_exit is the
+	 * program's own way out, like exit, and is not reported. See
+	 * bpf_prog_cancelled_to_kernel().
+	 */
+	if (!WARN_ON_ONCE(lost) && key == CANCEL_EXKEY)
+		bpf_prog_cancelled_to_kernel(ip);
 	return ret_addr;
 }
 
 u64 notrace bpf_unwind_target(u64 ret_addr)
 {
-	return unwind_target(ret_addr, UNWIND_EXKEY);
+	return unwind_target(ret_addr, UNWIND_EXKEY, _RET_IP_);
 }
 NOKPROBE_SYMBOL(bpf_unwind_target);
 
 u64 notrace bpf_cancel_target(u64 ret_addr)
 {
-	return unwind_target(ret_addr, CANCEL_EXKEY);
+	return unwind_target(ret_addr, CANCEL_EXKEY, _RET_IP_);
 }
 NOKPROBE_SYMBOL(bpf_cancel_target);
 
diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
index 71512d96688b..2c0d1a327533 100644
--- a/include/linux/bpf_unwind.h
+++ b/include/linux/bpf_unwind.h
@@ -34,7 +34,9 @@
  * which follows bpf_call_cb(), must not fault or have a fixup of its own.
  *
  * Without asm goto outputs, and on other architectures, bpf_call_cb() is a plain call and
- * BPF_HAS_CB_PADS is 0: the verifier rejects a callback that can unwind.
+ * BPF_HAS_CB_PADS is 0: the verifier rejects a callback that can unwind. Kernel code that ends a
+ * cancellation at its label, without bpf_unwind_leave(), has to tell the struct_ops itself, see
+ * bpf_prog_cancelled_to_kernel().
  */
 
 #include <linux/bug.h>
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 16ab07f41aae..3b91990512c7 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1506,6 +1506,7 @@ void bpf_timed_may_goto_save(const struct bpf_prog *prog, struct bpf_timed_may_g
 void bpf_timed_may_goto_restore(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved);
 u64 bpf_prog_report_recursion(void);
 u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux);
+void bpf_prog_cancelled_to_kernel(unsigned long ip);
 bool bpf_helper_changes_pkt_data(enum bpf_func_id func_id);
 
 static inline bool bpf_dump_raw_ok(const struct cred *cred)
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 588800956bea..023606ae570c 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4139,10 +4139,10 @@ u64 bpf_prog_report_recursion(void)
 }
 
 /*
- * Called by the landing pad that ends an invocation, when the frames have released what they held.
- * What the value of an unwound op means is up to the struct_ops. This is the context of the
- * program, with the locks of the caller of the op: see what ->cancelled() may do.
- * Only programs of a struct_ops that has the callback call it, see bpf_pad_insns().
+ * Tell the struct_ops that its program was cancelled. A landing pad that ends the program with
+ * exit calls this after all frames have released what they held. Only a program of a struct_ops
+ * that has ->cancelled() gets the call, see pad_reports() in pads.c. It runs in the context of the
+ * program, with the locks of the kernel code that called the program.
  */
 u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux)
 {
@@ -4150,6 +4150,35 @@ u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux)
 	return 0;
 }
 
+/*
+ * Tell the struct_ops that its program was cancelled, where cancel_exit returns to the kernel.
+ * bpf_cancel_target() of a JIT calls this when it finds no cancel_goto and no unwind label of a
+ * helper at the return address of the frame, and that address is in no program. The frame is an
+ * async callback that may also have callers in the program. Its landing pads end in cancel_exit
+ * for every caller, so they cannot make the call, see pad_reports() in pads.c. Together with
+ * bpf_prog_report_cancelled(), a cancellation that ends a program calls ->cancelled() exactly once.
+ *
+ * @ip is in the code that asked. If that is a helper, in bpf_unwind_leave(), nothing is done. An
+ * unwind_exit of the program that returns to the kernel does not get here: the program chose that
+ * way out, as it chooses exit. Kernel code that calls a program with bpf_call_cb() and does not
+ * pass a cancellation on has to call ->cancelled() itself.
+ */
+void bpf_prog_cancelled_to_kernel(unsigned long ip)
+{
+	const struct bpf_struct_ops *st_ops;
+	struct bpf_prog *prog;
+
+	scoped_guard(rcu)
+		prog = bpf_prog_ksym_find(ip);
+	if (!prog)
+		return;
+	/* The frame keeps the program alive. The struct_ops is that of the main program. */
+	prog = prog->aux->main_prog_aux->prog;
+	st_ops = prog->aux->st_ops;
+	if (st_ops && st_ops->cancelled)
+		st_ops->cancelled(prog);
+}
+
 u64 bpf_check_timed_may_goto(struct bpf_timed_may_goto *p)
 {
 	u64 time = ktime_get_mono_fast_ns();
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index df0c8b211048..a1d93af26bb9 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2594,19 +2594,14 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 }
 
 /*
- * The kernel called @subprog, and its pads end the invocation with exit: the main program, whose
- * unwind_exit is exit to the JITs as well, see bpf_prog_can_unwind(), and an async callback that
- * cannot leave unwound, see unwind_exit_insn(). They tell a struct_ops that wants to know, see
- * bpf_prog_report_cancelled().
- * An async callback that can leave unwound has callers in the program, or is expected to. It has
- * one pad for all its frames, which ends in cancel_exit, or in unwind_exit for what the program
- * unwinds, and cannot tell who called. Such a pad tells nobody.
- * A pad that ends the invocation tells whatever its site is: also the pad of a call without
- * unwind_goto to which unwind_exit of a callee came back, which is an unwind of the program's own.
- * That tells about more than the kernel has stopped, and it misses nothing that the kernel has: such
- * a pad of the main program calls the exception callback, which the kernel can unwind in turn, and
- * the pads of that callback tell nobody.
- * The exception callback is called by a pad of the main program, which has told already.
+ * Does a pad of @subprog tell the struct_ops that the program was cancelled, see
+ * bpf_prog_report_cancelled()? Only a pad that ends the invocation with exit does, at every kind of
+ * site: in the main program, and in an async callback that cannot leave with cancel_exit.
+ *
+ * An async callback that may have a caller in the program has pads that end in cancel_exit and
+ * cannot tell who called. There cancel_exit itself reports when it returns to the kernel, see
+ * bpf_prog_cancelled_to_kernel(). The exception callback does not report: the pad of the main
+ * program that calls it has reported already.
  */
 static bool pad_reports(const struct bpf_verifier_env *env, int subprog)
 {
-- 
2.53.1-Meta

