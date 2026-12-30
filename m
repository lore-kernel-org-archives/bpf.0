Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666475;
	b=NSSMN6c5yB7ApCQeCR+pyKTdkokENgWtID+cPe4glP4gdP3jV/rVg15B/4JxIWNgIyEN
	 fszibLbNrEDPn4CsbOig4XDVFqOlZUbRw5j1Y9VT9uXh+QLkhVDEAAwj8nyNJ4d/fRvVC
	 Ez+bSLHDJ1mCUpPHUh38YTCqsKOrIdQ+aEcGJSKL6nj+Z383mrODBR/phupbWW/EzTBLp
	 8IFdISifTXMQEipd8gsS75jJJRo9Saa+9+COhbnof8Ohttdq8zi/ONRDaWvifDjt0MPX3
	 8z37piCL4XY97dHT99OtWIVj34f4Xqivqsk+W7EUGiBSPaCEDXpVMqJZyRCqIdpZYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
	b=Z7lslym1PQdKlr0oVJlWIT7ktgjzR5Yd61OfE/IcU3AWns6on12z2V2Q1LJ0TKD+PjXu
	 Q9jJHvhLQh/MRf9k8jRGO9dDH6jXJxQCeDQ6cjZEOvqrjtTgCE2LxcPa97DDh3J0t98RB
	 Q88VRU2qQ3WGZz5u/Q3WcRa7YlgJGgKqEWijnsWL93Nf4Baydt8MVl2+N0JJMc1SiSqn6
	 rrEcz1Isjm6oP59G2hMCqjvpvfmYr/+JLYdthpt8LWqELExdEgX39A6SUkzGbUY8B2Gcp
	 Sa2bFgBgvYLgYa2O6FBSB5AZcD8B9jtnB9eUhG31pwT8STkEi1Ab6aU6EmayyarJczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvPD7wtm;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD05606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvPD7wtm
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952e66f8555so939288385a.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 13:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666473; x=1799271273; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
        b=kvPD7wtmi4e73eaQHCwpIBuLeTRPZMqipKSwladx8x7us5PslaQNiB2aVCR6ZE1Yd2
         7R3sqY4gvEfKLWduPc5b/O8WU30CzDnx2KHmb7lLOx571MjVpyK8FStV8xg90MrNnFnJ
         /GAdny0LzOb55q4BK253WJjVjJg9nLCteGVdB3NI2ezUib/xe8iVjGopzoWfUaCasxm5
         Ie4aOmRXOnlxhLcLWp3G29/UwWjtt8fS6KpWmdpYbRxkN4a2m9flbu+wCMNXPNKLdK6I
         iilS+Ua7yqcCMCIqRmqU8hMw/yKhtW4j5YMOUR1+3C/yGzfUoJHijj6/itSTWK429ERz
         lmSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666473; x=1799271273;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
        b=ZE95BhruHgGo8OI/H8Zcd6bs9z80gI7YJEzQ31XBPvzWkT0dxUXwlMWzNdIC2vUMQ9
         vSwz/GJWNsAG+nR1w0RlJL7mU+Ccwcvy7l8TRAsQUPLPeugxyWZT3gAFFZLShKqoyo/D
         Xh4ZTw0Z6y652LGoIBNlX5NhBkTina4cZCKgO9w6Zu8XgCmjKF3maW8Kp5chZMiYHQAh
         FclbeqFAqeJR/k8EVTRxjNYJ3o10HJMkvZy8Svlo8NJvNY9oLZTorD4YLVhSg7jTFdvy
         h9OKEExXwptN89ezG7nUS3AcV0bzwnQ+Mg7H359NgfcBs3tg4YjlFXZ/B3N44sbmafb5
         C/EA==
X-Forwarded-Encrypted: i=1; AL+hErG6zs6yyK7hQHqs3ThkVFuI4geNOhUqkKlVsS4m2GMxpg12nDnxgd8r8Nv4nFYXyK2DlzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsQgRIbU9SlBSvUomlmBSoMJ+FZNQKHIcc6bBSF5jxmxe5ESz0
	i+WgcmOM6wBL8KXyzvZlhsozVw3RCB3tsxI2r9BVOJepddF79sPwyRFv
X-Gm-Gg: AZFdTZeB/koO/dh2pPKSGOFbGODYVHYEPqP6V+GXY/U8lig1Tm9zHw/gV0wrJSXohLu
	ZQmQKUVLaTA8JvuI9DFPXh98NitmmYJRQ1LhVgURbhRPMWKdFhREgqA7ZAX+OOV84GYwRMa84L+
	DyhlVbGVbE4rg/86halpdEc0bwHdyyQHAjfBP5aMQhHcySKlp0ep1+vKie0C4XnU7xuJNdGAKJk
	0BdOF0b6fYf0fjAwiSnYOevtDqrx9bndvZBCReRj2SiwXDy+ffBn6eCFVhYDkCzmAGOv18iW3UY
	QYlndy7wEfw/VCmha30ty+vUi4FQczUhmPyvG0avqwqLX94CliFTm98lIhXfE2wFUPk3x+4y7Ll
	Sik8xYVsNAgeRGT3mbQnS5rXeFf/vOa63BqC1hBcnAb9BeddVbbPoU/qraMlcbpLe962lw46Sz5
	7Bgo7EuwZOA2fHRJxjyFTAPZPpt0gxHpAMaiSEdwMfy0qyCL3naQJOOMfp7BC5IjkT63oHzn+Ad
	emVjznY0HohQEFaW5FiF3aQHyohcp6p23YT/8w15qLak3qIop495OV3KFjP6x+psrvzsFQFiz4F
	zsS/CnSMCXLfhP8Z+EReKdJgo6eIVkKPBs8sV4s/X/ixrKEQ4iUMyA==
X-Received: by 2002:a05:620a:4710:b0:954:a700:4642 with SMTP id af79cd13be357-955a2924381mr5092155885a.30.1798666473452;
        Wed, 30 Dec 2026 13:34:33 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:33 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 16:34:16 -0500
Subject: [PATCH bpf 2/3] bpf: Unclone the skb for bpf_cgroup_read_xattr()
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
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-2-cf9b6eb8bce1@gmail.com>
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

bpf_cgroup_read_xattr() writes the value of the xattr to its dynptr
through a pointer from __bpf_dynptr_data_rw(). The kfunc is registered
for all program types, so a tc program can pass it the dynptr of an skb.
If that call is the only packet write of the program, the verifier adds
no bpf_unclone_prologue() and the value lands in the data that all the
clones of the skb share.

Treat it like the crypto kfuncs.

The issue was identified during an AI-assisted code review.

Tested in QEMU with a tc ingress program whose only packet write is
bpf_cgroup_read_xattr() and a packet socket on the same interface. Without
this patch the packet socket reads the value of the xattr; with it, the
bytes that were sent.

Fixes: 535b070f4a80 ("bpf: Introduce bpf_cgroup_read_xattr to read xattr of cgroup's node")
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 kernel/bpf/verifier.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a0079f8cda6f..2d766bf40eb0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15142,15 +15142,20 @@ static bool is_kfunc_dynptr_write(struct bpf_call_arg_meta *meta)
 }
 
 /*
- * These get a pointer from __bpf_dynptr_data_rw() and write to it: the output
- * goes to what their third argument, a dynptr, points to, and the next IV to
- * what their fourth points to. The head of an skb stays where it is.
+ * These get a pointer from __bpf_dynptr_data_rw() and write to it. The crypto
+ * kfuncs write the output to what their third argument, a dynptr, points to,
+ * and the next IV to what their fourth points to. bpf_cgroup_read_xattr()
+ * writes the value to its third argument, which is its last. The head of an
+ * skb stays where it is.
  */
 BTF_SET_START(dynptr_data_rw_kfuncs)
 #ifdef CONFIG_BPF_CRYPTO
 BTF_ID(func, bpf_crypto_decrypt)
 BTF_ID(func, bpf_crypto_encrypt)
 #endif
+#if defined(CONFIG_BPF_LSM) && defined(CONFIG_CGROUPS)
+BTF_ID(func, bpf_cgroup_read_xattr)
+#endif
 BTF_SET_END(dynptr_data_rw_kfuncs)
 
 static bool is_kfunc_dynptr_data_rw_arg(struct bpf_call_arg_meta *meta, u32 arg)

-- 
2.53.0

