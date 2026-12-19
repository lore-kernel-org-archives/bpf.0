Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663494;
	b=QHc6bKS2Q6kcWgb0mC2356b58u+XF5zBaR/qGtnw0WSOZ8np7bUChBNEhNSpSz6nnPTZ
	 XoihRveTvUqYq6LhLkiS6a1Oj9ASPNydW9iymh4r646zer1grxdKqu/+sYR48PJEga/7k
	 bBud/4xQfB/97qvLXsNAa24qZOiQS75LLulroNo5XakvCE8mTqAd/84oK0y72WKGnH3xK
	 UIJysPOJEuUMHH4d3Fg4o2KlMHblbEkJwOFE+b3ZPvqh1gQ3YTe0j+4HwO6t4v8JCMO7z
	 JapFVwVN9v68cZgokMzDIlscnJhN1i0bErTh/Z5Z1np1UMl7emv0z94VyKpjx60WJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
	b=OLfa5GU4uMbGcaoX4BXMvTqjKBSt61rSknWM9qOvfHmp2wYzQ7XTLeMLtAJERuCP9bYB
	 TPqfH0/Y8qMLgoGHEgGO6D50UWPaL2DVb7iIbV0rQjRm3xxBE6hZ0GbOC/jxLQvDhO1yi
	 /rVqVjHOgEGD6Pz6/xiylZvh5RDnqZ+UDGUh0MMgE5gv5fmSPID8BBp4O+KolLe+ImoF9
	 z6QvsIbQUfKISCPmjS0jPWZWWMb1FbzMElXGagQO3iBuR03xfvCnnaRFKGgd+8R+T6dze
	 GAZmWpN2E3GDI5qX8/+mSBl7TCsZ6uowjkrEdldFHJtftlg5n2QFONcdq4WTpTH1q+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536DD606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1504922241.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663493; x=1798268293; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=GBNxgdqR2lGYT2yWW7Udjh+irEOp1IctbubrjpQ8LLjNSMDuamEST4S95QA2A9/OMz
         Hb/M4VNwS1hDxNZySuMwJbGXtayLLu4hDkKwHTjfyUojIpEc5oSgvkDGjZaBY3vcFJrQ
         Cf+sh21KziAVho72uBMznIdK/C5bLI/2fcGM36sNiYiTEN3ORXa05eBHB0kR+P+t/0KG
         6QkysQIsFk7HWbVbxB+6p9AwQugParAys3LJRD5Q7UMp/Imn+wlCefVaj40H89ZnbAwF
         7BpVTiE5QgyOAU1jNgjTmRENgT2S8k/lQho4xdw0T8RTiRmMjNUWndaK4KugROrXCrqd
         yFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663493; x=1798268293;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=H0dWPaeAjqMbj3MxeZRafpreqlT5Hv6nciNrHZAPOvRfD/V1sBcNtvdYHGzOeEAiYT
         kEUc9rmDB+EBjLUn2foqZbKl/l5C97o6VkyBv89b7C36bSxZ8OxJjZvQX1RJ4BpSmrKf
         UInxUk52yDt++R2DLd7rd++lyT2W85HumWCJLW3mtD3zP0lB/RGr4GKIchTcNuIniMfJ
         S/kZNNTgr0D+TSvUCC5s8TA6qk54Di3M5tCOYr6wav3wBQWisAwAE0Vs4Rnh59ikxS1j
         m6Xb2/RN7GY3DgrrGaRIVc0paM5ORqcT+r+pp7qZsGcu0082fqNje2ZluGml2+f1jfrg
         ZMPw==
X-Forwarded-Encrypted: i=1; AL+hErFttZ8zLtHB4giVfbHbseqCZfLO2FUbBxEvRP5EdKq3gj5V+5k6w6VyuGqLQe2x9eK7e+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmYlbpz45ocgARlQWYdm0cNhrlMolYf9kkBsfbipR9LV75n1EO
	YWfRhf/D9tVRv5kSuNqOgcHUPPfatgSoB/tVK5oXfD1Gak8c1+TkA7Y6
X-Gm-Gg: AZFdTZeQb1QDUV8KZJNfiAh7sDoF82F4LiasTS+onP1QgMQ7G3AXWZ5/UmYebR640Wk
	zNFtCHjNsbi2V4kW8Axc/NNiO+6cWobBNV2R0+TPXvo36bDU5T8sdtVwDacIsRptbjlz3IW8RUa
	NXrWHHEOqgal5msY/gjbYkD3fK5V9Abll0HjoQca9C96UMoyxcuJqJvPPa8gi2RXkFTa+r23QOR
	esjBywgzJCqoFjpkyHzR2lM10zEUlfrnMnYOcr/cr1nLWmcxttrz6OvsSRLi/ZnXqZZAeuA+6xY
	2VzQhDaMvxrndPQNys09VsjMf+4f3AMdhDEJmfZ1l2Ql6TIk7e/5J4WmqXffs8dhxoIBurrnZpO
	7ZG47oiGjxp9YlvrtweRJTFolRtGBxNpBkUbNC9bFZI6dEf8fO42YmRWWVbHFvNmK7zWth1s+3C
	30XVsnkeiz+T8jtBVLAUhYl9NkwycrCEUpbh5yG+X4tIt0kEm2FE17mfsxagvfOJkx5rsIiw4vG
	X1ZvdyYgzmnPJS3dtU554rZSZc0EZLI87Eembr6fh5fzH2+sh7yT9IquseSHPB5crretaAwNOhM
	3TKmSfP9G7rmXt9AQ/yPwVS8ZkV/IXApO3uow8BPPuPWLCWuQBrcx2Pv/2RIF/dN3jkocPKgLq1
	9VfQffVcv74+orW1siDdGsEu/OfSmhldcsIFpiSUMgAHdwTOha0CGDzo=
X-Received: by 2002:a05:6102:4498:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7dd908e79cbmr276753137.27.1797663493204;
        Fri, 18 Dec 2026 22:58:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm204094241.6.2026.12.18.22.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:58:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:58:08 -0800
Message-Id: <DNOIITRQFBA6.1AV868B6O4IVR@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <yonghong.song@linux.dev>, <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in
 test_run
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261208070905.128385-2-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c> <20261208070905.128385-2-r41k0u@ubuntu.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:09 PM Pragyansh Chaturvedi <r41k0u@ubuntu.com> wrote:
> BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
> max_ctx_offset of the program that it runs. The target of a tail call
> gets the same context:

bpf_trace_run*() has the same problem. Your own report has the splat.
On sched_switch args[] is 32 bytes, and the target can read 96 bytes.
Pls fix both in one patch for bpf-next.

The oops on syscall tracepoints in that report needs a separate patch.

> +	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
> +	if (!ctx)
> +		return -ENOMEM;

No need to allocate 96 bytes. Keep them on the stack.

Don't zero args[] in bpf_trace_run*(). It's a fast path, and
raw_tp progs can read uninitialized stack already.

The diff below builds, but I didn't boot it:

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0..6163db1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2192,7 +2192,8 @@ out:
 	void bpf_trace_run##x(struct bpf_raw_tp_link *link,		\
 			      REPEAT(x, SARG, __DL_COM, __SEQ_0_11))	\
 	{								\
-		u64 args[x];						\
+		/* the target of a tail call can use that much */	\
+		u64 args[MAX_BPF_FUNC_ARGS] __uninitialized;		\
 		REPEAT(x, COPY, __DL_SEM, __SEQ_0_11);			\
 		__bpf_trace_run(link, args);				\
 	}								\
diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index d6c9dc6..1631089 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -787,6 +787,8 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	/* the target of a tail call can use that much */
+	u64 ctx[MAX_BPF_FUNC_ARGS] = {};
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -809,14 +811,10 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
-	}
+	if (copy_from_user(ctx, ctx_in, ctx_size_in))
+		return -EFAULT;
 
+	info.ctx = ctx;
 	info.retval = 0;
 	info.prog = prog;
 
@@ -847,7 +845,6 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	    copy_to_user(&uattr->test.retval, &info.retval, sizeof(u32)))
 		err = -EFAULT;
 
-	kfree(info.ctx);
 	return err;
 }
 

pw-bot: cr
