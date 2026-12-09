Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847866;
	b=I1EerxDrB8zEL8eSRfL4jZZ12kBDi1+Qi6hkBLuzlCHkBiCSMOcC0bJt2XhNgDne+Jn1
	 I59Npcu0T0i2YGMOPfFDGLSk7/9pnnieick7nK4jUphnK1e82keejIRAAwnov97Z4uu7l
	 p2EvqO6OwOkhkUaKAm2aw++QWxJrHq+/oG7dX+cr31EZfdSN5zYRPTWbBjkYm054cId74
	 iAQ3h4sOUjqfqgyGx8l04CcRBjvj+J1Tu8QO/hriqy4OVGl7g631D2zSkUcUw3i47lMBf
	 9WEHMQxQ9PeFp9x46yGY9FFYYIXMwrD9ryaPtXaffIdfFZBY4UcQYVnV/zHHaeHaWbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FGit4t2AOILGKx/n+qWm3Qj5BnWVvLcJEZXZxIP0fNo=;
	b=YKWsLYxOhdj+IGYVQqREPle6TAXXNbdtOTRMBcn61LC34NaM/MQcKKGWv+y/W8QLFppD
	 HD5k/txJaw9uVJUzHETqbFVDJRG9H5aQrtYj7pig8aRmTaYMB2rUDlx6c2xm/vNu6xLkW
	 MJJx4VxfW5Mlnbt1bS3zy9T42aicnE7yMb4UQujaT3JE+oaySsN95ajQwDuZJaXVLpTYC
	 6Y6AG7F8b09uJAKWH0UJh1pVo7C6qxn9Sx2z6MiWBMFYB/hNUWwDuKkEjRNH9W3mch/Nx
	 ljPQmlCCPWl+Zk+Otpch8+nL+HWWd4gsiOC9pNzXebHkiw/YEPBOoRGAoHf0bMtyHoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=PzU6MrGQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F8F606A336
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F8F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=PzU6MrGQ
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1396687d50.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:24:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847864; cv=none;
        d=google.com; s=arc-20260327;
        b=A1ppvEl/6HqSLDFyZhE1PW0gbChh5XgExoGsPO1+uL5ciJMHpKP/oC6LBliRXsVRb5
         vTqlQbMrd5gHV4cnXyjO8EPTCJXxvmPhS5iGmpsIEXP8E+8HTk+pwLOyY5qbVqx6OJS/
         H0VB6LYUenB00ji3wV4u/vU9mEEakBNjsILxW5yV7hfw5cLdmgRUA3RVS03kYp4eF0X0
         /8ib4XB4t6X6wqFbOAqvO3F9LLSTWHXsvi+iKf77OZBX4D5PKuM6CT29bljWsO11cvV2
         RjebtaA3haJHPwYC08cZkH9Y0oicb0Jh0ODvUwKejDMqbbwR2n9D4eg6ukJIWtafZ7dB
         aRsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FGit4t2AOILGKx/n+qWm3Qj5BnWVvLcJEZXZxIP0fNo=;
        fh=GsizxCaGQ2nVZN5bHfNu+gnasnbmBAOTZ+FBDFs+xqE=;
        b=KKTtRrctMG/mE/hHmL9t+fcLR7SwNov0Z1q452OYAQz86Ivi3dZ4msCrHrL0qbCmuX
         n96U71tvPhTOpshAdxFy1azduOfKg5mrDug2+mcUh0Ir0/VIfVg+BiUngdpFpWL/IY8m
         lKlicdvtXRFLYbfg290RcSJkvc2KSJ/k2cClSe9ePpnmXcptifNW2wv2VWHNcsjwdgnE
         Pdw6HavLdio/iQlCoOht0RI4BbzhlF9q8mQVuBe9vHrjNSAw1FYm5Xpsx4+FSDu7ZtH3
         0bH6dZZVDb0BKgzVO6/Q4f/Y3nFxzxH4+pyYCPn1U39mJBt0TEJHw4/TLHIWmSnfKoYG
         xm7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796847864; x=1797452664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FGit4t2AOILGKx/n+qWm3Qj5BnWVvLcJEZXZxIP0fNo=;
        b=PzU6MrGQko7x2MiCnsAhVBRphp3hx5YiPehGgdap/5TS9lh6BDPQxrSAuIyFgBXekL
         A7TbqtRuD+NDs3Yr1LtWLhgyNYkCVzwP7q/5SfSOZxw1MfNxFiN3mUA3spM3Vz5aE0zo
         hjlngHhXQ6hOg9QScXvLcK6eD6qQVsWqFfTFOOlO5YfsTakMpfOQkvDnT4cPkL1gBbs2
         0HdWYfBXUzyNJ7GXHJc1AoBe31DV7GSUkkMoG7TukfIlEXQLuDf3P1jJ1ZBZmsvgSkJ5
         Vt70+ksF1FW59POETqadUiAbZf6LuN5yXuxJcPHFN6KHaXsxr6mnv+y4EJsb5FQb3nLV
         XOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847864; x=1797452664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGit4t2AOILGKx/n+qWm3Qj5BnWVvLcJEZXZxIP0fNo=;
        b=Bh7GDypfHlp+Z6cx/gWW6KiCqksi8oMFCrutsDuCwDiswG1LdGIR4/On535XqX4vRs
         o3d4rG3PVhOsrcq1kRXp9xnnwcm4JALSYFAt5ypSKTAbtBrKPl5iCLz0JggtymVRB+fH
         oDqrLaYiPsbnpbPS/aj2DRTzgUzlq2Mps+1z7V9ROBNSQGl2fPh69IhgTV4IRWAG3DWj
         omXuRghEZA7b/7+NsstO/t57nvk8xSvzpcmVXQVLQKoBhvTvI3XxyvnIqGfIqN/W3tNL
         W0nmlpvWx7CT5bet86nsW2JNnIcSIN4hhmHP1o0zy56/rX/IeOxaAY03741UNk2+/iFs
         g7Sw==
X-Gm-Message-State: APuU4Z/8a7gtFCW8WqPpByZQAMawGVVbP2+mpQwtG9OmLvoajYnzQNha
	YET2LvZVhk3B9016mSUdA1IvmE9fKhC6tr7j92ai3rn4/mciTjURGpR8W+BIqAgGvkJrzTegMHL
	03gVyG8TFnQfSgvmdtKkO8c1D7l5XYsxaCnM+A8T/05rInvgfiDk3hro=
X-Gm-Gg: AZFdTZdakL2+0OIABr3Up7PlZj5J7Q5s8NETlAgCHjdYz+VbVm7Ge3F7XyHMlk0j7Sa
	ZAN+o75J9XWkLrl4rjHszSeubKioS0GcnNN8BVxPr2KcNVMwslm3JaDSPjDpP1T1wTIYDLesqb6
	FuhUUmk21eu+2Ll2QchEmYiUy1P/+IlpcRkciwQA2lmK51dVOxLJEP9BeQ9gpuXBg0Sbs0eC5bt
	FxdzOVtGeUjRhwiUh+gwcfnL+tkJvUM1GU9HReVD+obgEObQfs2UzBDfQRb+2i0WNwFFcePVZst
	6juOeqyFfzvlu5+EzpMTqYpMsVXIjBP3CvhS+/NbrRonW362qpVvkeb5MQ0CexBmQPGe4W5xunx
	jEsvaX3mue5HtqVax43oKe3kJByhTERqjPjSCYzYS1GZsTHXGKCbJVkmy77XSmCf9s9SjJe+mRw
	==
X-Received: by 2002:a05:690e:134d:b0:67d:e36c:6bf8 with SMTP id
 956f58d0204a3-6802da8dfe1mr1498503d50.27.1796847864145; Wed, 09 Dec 2026
 12:24:24 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207191339.4929-1-emil@etsalapatis.com> <DNF2F4V1NWO3.2LVA9VO3C359N@gmail.com>
In-Reply-To: <DNF2F4V1NWO3.2LVA9VO3C359N@gmail.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 9 Dec 2026 20:24:11 +0000
X-Gm-Features: Aa3M54rvlpl90mcAA6cVQJjEFQcVeju4YY1G9huC-QJqFqUXHJcqsdU4y9q9ErQ
Message-ID: <CABFh=a7Rh+-+bXEzLvG+TKgnnAq-jvYXWg=dSpHQxW49OwG1VQ@mail.gmail.com>
Subject: Re: [PATCH bpf v1] bpf: Deny tracing RCU read helpers
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, daniel@iogearbox.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:27=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 11:13 AM Emil Tsalapatis <emil@etsalapatis.com> w=
rote:
> > With CONFIG_PREEMPT_RCU disabled, the compiler can emit out-of-line
> > copies of __rcu_read_lock() and __rcu_read_unlock() that the verifier
> > allows as tracing targets, risking recursive trampoline entry.
>
> I don't think we need this patch.
> 'inline' implies notrace, so these copies have no fentry nop.
> The prog loads, but the attach fails with -EBUSY on x86.
>
> Song's series drops notrace from 'inline', but it marks these two:
> https://lore.kernel.org/all/20261201042201.3199928-5-song@kernel.org/
>
> tracing_failure/tracing_deny can fail on such kernels.
> It expects a load error whenever __rcu_read_lock is in BTF.
> Is that how you found it ?
>

Exactly, it was tracing_failure failing specifically on an aarch64 kernel.
Agreed that we don't need this patch since Song's set marks them as
notrace.

> If it was a selftest, then fix it like this:
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/tracing_failure.c b/t=
ools/testing/selftests/bpf/prog_tests/tracing_failure.c
> index eb58591..be5ced9 100644
> --- a/tools/testing/selftests/bpf/prog_tests/tracing_failure.c
> +++ b/tools/testing/selftests/bpf/prog_tests/tracing_failure.c
> @@ -57,17 +57,8 @@ out:
>
>  static void test_tracing_deny(void)
>  {
> -       int btf_id;
> -
> -       /* __rcu_read_lock depends on CONFIG_PREEMPT_RCU */
> -       btf_id =3D libbpf_find_vmlinux_btf_id("__rcu_read_lock", BPF_TRAC=
E_FENTRY);
> -       if (btf_id <=3D 0) {
> -               test__skip();
> -               return;
> -       }
> -
>         test_tracing_fail_prog("tracing_deny",
> -                              "Attaching tracing programs to function '_=
_rcu_read_lock' is rejected.");
> +                              "Attaching tracing programs to function 'm=
igrate_disable' is rejected.");
>  }
>
>  static void test_fexit_noreturns(void)
> diff --git a/tools/testing/selftests/bpf/progs/tracing_failure.c b/tools/=
testing/selftests/bpf/progs/tracing_failure.c
> index f7a0957..a686a42 100644
> --- a/tools/testing/selftests/bpf/progs/tracing_failure.c
> +++ b/tools/testing/selftests/bpf/progs/tracing_failure.c
> @@ -19,7 +19,7 @@ int BPF_PROG(test_spin_unlock, struct bpf_spin_lock *lo=
ck)
>         return 0;
>  }
>
> -SEC("?fentry/__rcu_read_lock")
> +SEC("?fentry/migrate_disable")
>  int BPF_PROG(tracing_deny)
>  {
>         return 0;
>
> pw-bot: cr
