Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100226;
	b=zTzPkEbE3ggI2xrpD+wzURUoDffOCp+rfZT9qAkCB7qwyeyMAhqrdgoppy/KHzGWblWm
	 LnK8eM0A7gLi1ADnQY99rypeorv/wXX19KltcV8Qz0DWO+OKnmSI5nKR/pc20YsdX67WC
	 qQHs68ZrSsXuxg40mFQo3OZ1Gg6HkoSGLx81HGjXqVeZXsddUs/QPkK0HLkwM+Rg2IPyE
	 G1cu+y/aDJ284qcKjFOScJTHW0qCxi4ocynKjO5Hrpt3u3igXw/KD6Zzc/2qsHf8pxKWT
	 HkWI+qz7vYCCgi9XBwmhx2kyFoOA0R/+g5q61v8QSbbomJxUN3gIbqhmeVMgwwbxLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=KY8Tgm5b4/lEaggqOjG11EUmhyi5bxGqRMJd1i8Hfns=;
	b=OroCB48QnhuTWJ2v+uy6koWf+gquNzF3ScdQVKpEs0m2uQuHFtjKE5GJaxpPr479zIzV
	 M+88uj5t2yK4tHNW+RlvMknTSIieWuWg/Lz8RO0TwPMTNxwoe6szVXubWptesmfzBkNFh
	 sNmfMHm/H/7oDdO9vJ1f8F0ttrh6seZwT6eoXPBAM6PZeRLvZRUj4SoSLHTDR1unRDZN1
	 tGP1/kWaH9KmkE46E12YtLRBo/UhldFlO0L3axkv2gL7k+oLLEdlnIx45mlljs/ZnYPKG
	 ZXpV/5LbAyM2j0rmJ25rBoB/6qypJF4LneRu3KVCiW/gG86YXDpQoGxuAkCdRh9Jx8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMuGSvKB;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22A3606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMuGSvKB
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-86157a76365so1451277a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100225; x=1796705025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY8Tgm5b4/lEaggqOjG11EUmhyi5bxGqRMJd1i8Hfns=;
        b=GMuGSvKBf3jLMM4cikzDg7qySaRTP8RpmgD+15E+NlSYZjAGyMVROUkkzLCKi5+ybW
         P478fiT1LuDC0Ng4aYdKzcEtTa59fSfxDwN55XEnItN8FnmKwkW83ILX1Y0oBTa5b91R
         sPTJS42X002rpHKaBF5zAydKU9BYYIlB1aRVVLujVyV+ZCFEe0P3vBgiTcyiiJy7zxxh
         zrVv4ajQ8x6DAnCsV5NuMzd3Zxbpgj2rpkBou+yvloNr1aKHn77Ti4TLdt/M7tC9pOrP
         YRjQrptPKM2p0nJNzZGghnY1F1pg6W5b+o4HrUeamZP0LEdvURDWkKjOcmS3NsrcmWec
         AJaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100225; x=1796705025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY8Tgm5b4/lEaggqOjG11EUmhyi5bxGqRMJd1i8Hfns=;
        b=a+dleUgLlwwaY/fUsJ4rLgrVVaUx03wbUfOywAzHdyu2TZVG0qOMbWxrtmhNkog4x4
         c1fLj1aYs9vLoKHOaQWGLmvPzsSMCksSGEavGu2lC3zTagHiGkObiazSpmd+ZiKM9tnI
         IrFlSNaFQgw+jF7d9XH3eETzoP8dAPTe+kThnx6jvjsz1i/5t3ib+ndyNoB5z092LK0Q
         TPYzDOX02Mn6A2KIVPtCB4jSShTBV6+4TMaiwD0mGih1U0wffoq6s42S0PmxF7OH4IU8
         nUDz+sLq7jSB8vGFlAETOb0jtDvp4752jyeHxCi7jkxU32uk39i7y6Od+clQP9RUbXH7
         bg3Q==
X-Gm-Message-State: APuU4Z8+ctmyzKvoQPiT/bj9g5xQ5fS+7iNvf/34ZTwoH0iX59DHAQQq
	/8eIAhWr6526jMAHPLqx9VxEjNbEbMdK0IytArEBmXu1QVNPIdMX6bWEWWinZZKUPo0=
X-Gm-Gg: AZFdTZdsZOsNVqBlUX24+rPWjKdj2hVj3Fq4gxwwcko31uxNiTV0YxVq0nL+S7KGBKg
	AcVh1ZnMT6vNCi0+w8trjemBy5fboOXGA+rJUENEYoYh2SDl4J8B2Tqi3wk7rNe+1/+MtUsMnwD
	KsBE6z+9vyUAcIo7wn+8ONCUMzF+AHWD7Xm3AwGugZYhP8pDqvkxjix7s4rpcSGnCQHg9sTnx02
	KGAGIquwZEe2ncF3o8eTa4l6yavwPYP3aooRqHl+U61WBnWOp7kQPv7AF7b+csC1DXbDb4AMQUs
	Ffh0jAt/kbLpfqxJeM/jhCD+2Q49gJzO9sIOZKRZ8/20vLaOBtdER3sU8vhD3spj3VWVJbmPOQc
	ZvVP+QFNadotpWVJ6qdRf5xHkwDZHBg9Nz+VgYsBQez133mz6F7e+bVaOsrT05TSFZiivVFkK5D
	EZHr5tViLoBE3pqdDeeB0CtkAHHRmhU1leHP9IUiIM2SYnmu/V87VtFwRTVj9BhkzW87foN40r6
	W4tgu5hS0RKrBn8vvuxrw6X0mu7RI1O76zo6Z+G6EjRs6yNiI/JCUG0hAEbiS5IO4jzjJGbb3sA
	NnhFcXkGo6sX3t08SknNznoc34fR1lVWnd2do3wmNoEGjnMzz4UiN3373IQEMqgN8jIbS06sKnD
	4AMjv25OdoZUQulzjgO4Z5vO4AmKCK0GXcwvL
X-Received: by 2002:a05:6830:650f:b0:863:43a6:244d with SMTP id 46e09a7af769-86343a62bdcmr19333710a34.5.1796100224907;
        Mon, 30 Nov 2026 20:43:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dcf38sm24782186a34.9.2026.11.30.20.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:43 -0800 (PST)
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
Subject: [PATCH bpf-next v1 71/73] bpf: Let a struct_ops say what a cancelled program returns
Date: Tue,  1 Dec 2026 05:39:38 +0100
Message-ID: <cb007f163bf69529d824f96a66358f60e2e309d2.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9102; h=from:subject:message-id; bh=MYfMYrxb4gmDm3+ypJTUbO8x3vy6skXG9iykSCIQ+rk=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb8nvGBG7jAVmL31/a7Ld+X7jg4BQiXHAA4bAmHUTVuxm m2baUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIkcMGFkmLG550tkM/evHRM0pSO+7O tLXf6/NnJOVcveh0veLJOpKWP4nzO9LKojvo51wutq/ZjiR03L7u3oSjNYqzDffbaK49FoTgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a cancelled struct_ops program returns 0, or NULL for a pointer.
The verifier chooses the value by the program type, and all struct_ops
programs have one type. What 0 means is up to the member. For
Qdisc_ops::enqueue() it is NET_XMIT_SUCCESS, so the sender is told that
the packet is on its way. A cancelled enqueue() did not queue the packet,
and its landing pad frees the packet if the program still holds it.

Add a callback, ->cancelled_retval(), to struct bpf_struct_ops. The
verifier calls it at load time with the program, and the callback returns
the value for the member that the program is attached to, or 0. The value
becomes a constant in the program, so it must depend on nothing but the
member.

The verifier does not run check_return_code() on the value. So it asks
only about a member that returns an integer, for which every value is
accepted. A member that returns nothing or a pointer keeps 0, and so does
a struct_ops without the callback.

Implement the callback for bpf_qdisc:

  enqueue()   NET_XMIT_DROP
  init()      -ECANCELED. With 0, qdisc_create() would attach a qdisc
              whose init() was cancelled halfway. With the error it calls
              destroy() and frees the qdisc, as for any init() that fails.

The other struct_ops in the tree keep 0 for every member:

- For hid_bpf, 0 lets hid-core handle the event or the request as it does
  without a program.
- bpf_tcp_ops, smc_hs_ctrl and io_uring have no member that returns an
  errno.
- For sched_ext a cancelled program is a failure of the scheduler as a
  whole, which ->cancelled() can report.
- binfmt_misc_ops::load() returns an errno, and 0 lets the exec continue.
  -ECANCELED would suit it, but that choice belongs to its owners.
- tcp_congestion_ops needs values of its own and is not changed here.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h   | 34 ++++++++++++++++++++++------------
 kernel/bpf/verifier.c | 22 +++++++++++++++++++++-
 net/sched/bpf_qdisc.c | 21 +++++++++++++++++++++
 3 files changed, 64 insertions(+), 13 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 269ad54faf5b..6eaff33dab09 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2297,18 +2297,27 @@ struct btf_member;
  *	      reason, if this callback is not defined, the check is skipped as
  *	      the struct_ops map will have final verification performed in
  *	      @reg.
- * @cancelled: A callback that is invoked when an invocation of a program of
- *	       this struct_ops, an op or an async callback of one, was unwound
- *	       up to the kernel, before the invocation returns. No path of the
- *	       program chose what it returns then: it is 0, NULL for a pointer,
- *	       or what bpf_throw() was passed. A struct_ops that cannot take
- *	       this for the result of an op reacts here. The callback runs in
- *	       the context of the program, which for an op is that of its caller
- *	       with the locks that it holds, and it can be reentered. It must
- *	       not sleep and must not take a lock that is held around a call of
- *	       an op: it notes the event and defers the rest. A program of the
- *	       struct_ops holds a reference on @owner for as long as it lives,
- *	       so the callback is there whenever one runs.
+ * @cancelled: A callback that is invoked when the kernel has cancelled a
+ *	       program of this struct_ops, or an async callback of one: it
+ *	       ended the program early, at a loop that ran out of time, a
+ *	       recursion that is too deep, a fault in arena or bpf_throw(). The
+ *	       program has released what it held but has not finished its work.
+ *	       It is about to return the value of @cancelled_retval, or the
+ *	       argument of bpf_throw(). The callback is passed the main program.
+ *	       It runs in the context of the code that called the program, with
+ *	       the locks that this code holds, and it can be reentered. It must
+ *	       not sleep or take a lock that is held around a call of a
+ *	       program. A program holds a reference on @owner, so the callback
+ *	       can run when no struct_ops map is left.
+ * @cancelled_retval: A callback that the verifier invokes when it loads a
+ *		      program. It returns the value that the program returns
+ *		      when the kernel cancels it, for a member where 0 would be
+ *		      wrong, and 0 otherwise. The member is
+ *		      prog->aux->attach_st_ops_member_off. The value becomes a
+ *		      constant in the program, so it must depend on nothing but
+ *		      the member. The callback is invoked only for a member that
+ *		      returns an integer. If it is not defined, a cancelled
+ *		      program returns 0.
  * @cfi_stubs: Pointer to a structure of stub functions for CFI. These stubs
  *	       provide the correct Control Flow Integrity hashes for the
  *	       trampolines generated by BPF struct_ops.
@@ -2346,6 +2355,7 @@ struct bpf_struct_ops {
 	int (*update)(void *kdata, void *old_kdata, struct bpf_link *link);
 	int (*validate)(void *kdata);
 	void (*cancelled)(const struct bpf_prog *prog);
+	int (*cancelled_retval)(const struct bpf_prog *prog);
 	void *cfi_stubs;
 	struct module *owner;
 	const char *name;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 4506ff1fbcbf..65e0f96031ee 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -22173,6 +22173,23 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 	return enter_callback(env, false, NULL);
 }
 
+/*
+ * The value that a cancelled struct_ops program returns. The struct_ops chooses it for the member
+ * that @prog is attached to, see bpf_struct_ops.cancelled_retval. It is asked only about a member
+ * that returns an integer, for which check_return_code() accepts every value. A member that
+ * returns void or a pointer keeps 0.
+ */
+static int struct_ops_cancelled_retval(const struct bpf_prog *prog)
+{
+	const struct bpf_struct_ops *st_ops = prog->aux->st_ops;
+	const struct btf_type *proto = prog->aux->attach_func_proto;
+
+	if (!st_ops->cancelled_retval || !proto->type ||
+	    btf_type_resolve_ptr(prog->aux->attach_btf, proto->type, NULL))
+		return 0;
+	return st_ops->cancelled_retval(prog);
+}
+
 /*
  * The value that a cancelled program returns to the kernel. No code of the program chose it, so it
  * is the value that refuses, drops or changes nothing. That is 0, except for:
@@ -22180,7 +22197,8 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
  *	tc					TC_ACT_SHOT, 0 is TC_ACT_OK
  *	lwt, flow dissector			BPF_DROP, 0 is BPF_OK
  *	syscall					-ECANCELED, 0 tells user space that all was done
- *	lsm, the hook returns an errno		-EPERM, 0 lets the operation go on
+ *	struct_ops				what the struct_ops chooses for the member, or 0
+ *	lsm, the hook returns an errno		-EPERM, 0 allows the operation
  *	the range is [1, 1]			1, hooks that cannot refuse
  *
  * Each is a value that check_return_code() accepts. It has to be, because no state is checked with
@@ -22220,6 +22238,8 @@ int bpf_cancelled_retval(struct bpf_verifier_env *env)
 	default:
 		break;
 	}
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return struct_ops_cancelled_retval(prog);
 	if (get_func_retval_range(prog, &range) && range.minval < 0)
 		return -EPERM;
 	if (!program_returns_void(env) && return_retval_range(env, &range) && range.minval > 0)
diff --git a/net/sched/bpf_qdisc.c b/net/sched/bpf_qdisc.c
index 5098cf5a487c..4b274c76163a 100644
--- a/net/sched/bpf_qdisc.c
+++ b/net/sched/bpf_qdisc.c
@@ -453,6 +453,26 @@ static int bpf_qdisc_validate(void *kdata)
 	return 0;
 }
 
+/* What a program returns when the kernel cancels it, which ends the program
+ * early, for example at a loop that runs out of time:
+ *
+ * ->enqueue()	NET_XMIT_DROP. The program may not have queued the packet, and
+ *		the kernel has freed the packet if the program still held it.
+ * ->init()	-ECANCELED, so that qdisc_create() calls ->destroy() and frees
+ *		the qdisc, as for any ->init() that fails.
+ * ->dequeue() returns NULL. ->reset() and ->destroy() return nothing.
+ */
+static int bpf_qdisc_cancelled_retval(const struct bpf_prog *prog)
+{
+	u32 moff = prog->aux->attach_st_ops_member_off;
+
+	if (moff == offsetof(struct Qdisc_ops, enqueue))
+		return NET_XMIT_DROP;
+	if (moff == offsetof(struct Qdisc_ops, init))
+		return -ECANCELED;
+	return 0;
+}
+
 static int Qdisc_ops__enqueue(struct sk_buff *skb__ref, struct Qdisc *sch,
 			      struct sk_buff **to_free)
 {
@@ -492,6 +512,7 @@ static struct bpf_struct_ops bpf_Qdisc_ops = {
 	.unreg = bpf_qdisc_unreg,
 	.validate = bpf_qdisc_validate,
 	.check_member = bpf_qdisc_check_member,
+	.cancelled_retval = bpf_qdisc_cancelled_retval,
 	.init_member = bpf_qdisc_init_member,
 	.init = bpf_qdisc_init,
 	.name = "Qdisc_ops",
-- 
2.53.1-Meta

