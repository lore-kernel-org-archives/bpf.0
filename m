Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328152;
	b=m01TehXgEegjrHKGOh4sxxd0P9gSEmTxM1w+R1mX0pP1EmCb7+H9zP7jcL/26doZs+IR
	 FDceh28pSuRXpf1S/poEbdtpLt16fUTHlcMNCIGXpc284+jp5Gk7+XJ/c6jgdCrcSKmHt
	 0s+WpfOBLnOH7rjhFRt0urzSE1rTR6SvNsBREdK4LUz3P0QS+KXQSu6ZL3LkpJHGXyv+R
	 GAzs0JRuNMP7mriXXA492vpEzdsuBcuHRr9idrQEolQIebbYI7iGhNvlRgpvctbTedR1u
	 AkrXLHxBH9FrZ0GnCdksRRW/o/CjHhOTn+F71/Voat0TFLB0Bx4xxrFZ4WvDAL/42Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L61vW4TIOWfTM5mjguZj0R3LSIV1ZzSFYNt9Ll5eedU=;
	b=xoNAQoEcaJNRtDBXxzRyOKOKyfjKTFdCUzbgbTOKAac3WHr216XZGzPzGafKT1/P5Ygl
	 iMJBDLtD7uzkh887vvJUPc0VAZi91gXvzssifzKnOMQIgtYNFKwOZXtUruDRI5m7kLjtz
	 uSXppWf6L2vC1ZzdxHZCOBa8YVLxve2Mxuf9FnfLgWUD3ZxeZrFzcjY59FyPbKli9ST+p
	 BysCCLC9QoYwx8yk+6qb41AeXGMldrZfC4cLNJBEts7KcVUkp79b1wLuWyDiStwI8CIrw
	 9lJlM/lFzX+5z41x+4cnHigU2IZ3oPmPQ8Pk+X3+HM2zwRGrI2yQuxhG6lM0tUI0zGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jtk9BHCu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718DD606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jtk9BHCu
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso351631d50.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:49:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797328151; cv=none;
        d=google.com; s=arc-20260327;
        b=XziUc60NKQh1DjbwSGnHgjcCm/iWTAngKWQZlMMbCpiVfKIZ7HOvkpI7xCFYMoPyJ1
         rKoDGtOUf8I9+R5JI8NwWGBM+7ltF9XDRIcZ0aufVaS8zIrU3CVTyYuYU2TjcjxZXntM
         AA/oFgVE53bX/AHVSNLcNYvvAb8hmubaUMFeLWe/iBMClBl5jBpbCsHLMrrTLnUzy8/m
         wQ8nhSQ71lhlOik76Q9R+/HEfGOSjaaHrwQJe2GTr6aAki1b89D6dnb3XpS+vhY3AUrx
         YHYbHBztAPWC1/izUYsB/s2GrejdDn0y8ufW4d9Xyhm/Nqq3Xz7ln6P4LNbo51FpQDxO
         W2jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L61vW4TIOWfTM5mjguZj0R3LSIV1ZzSFYNt9Ll5eedU=;
        fh=4FTq3rZa0PnAZziFgtm7xyxsH7RNZ03u0v+HbHOlRdg=;
        b=okbgX+wbsDvZd6D4zB5AEShWMlnB8QGvycL/04LWxpgyAkHHixk9UQNkj9Di9YwHty
         K3vWLIcU3yRUA1otNAV3jjDtYdZVCiomFTpULutZVYR1zYVQ4a+XpWysaQAClNfYCh14
         KR8a1sQIp0CL0fL2YLFXOH4eHMTofwDGLMRhWgx/ecmjQbE9bKLmZGUjmU4/Q8JEllcl
         R9NWQiAlWQrGH4UsQQJ9YJYryOJLN2o5s5gs9rWnhP2Iofz9tUE4dnP5SmpQaqmUTcEw
         VuEyjxvNiyuwZ5LoVRrkk9fDQx7bC5lBBf413t6V09rql2CqLpx45/DxmicsAGbdZzGX
         x9/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328151; x=1797932951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L61vW4TIOWfTM5mjguZj0R3LSIV1ZzSFYNt9Ll5eedU=;
        b=Jtk9BHCuow7P1SIUQfVzzkeppQ3qjiy/IXli13Jbwz7JZ69LttvLflxHjU0jhRxpVR
         Mqni4NjmY2PlvRziv8xriDKLo1wPTfvuVnS9QNBUaIsNYpPiwsmTIP/EKxI9ZxQvpOVz
         Re0bwyC9A2b7lod8oEMXJOUaO+7gKpKEoUw9NZXkEryu2U1CTDyJ+PxeJY2aIGL9FWMv
         b9iV0Th9EHqCez0xxWRK8yEUltNttt9bhz2NAxk+/m6jE6kyZpEdewCGh0P66so+9+aR
         aFp/Tiz3Dj4YRWpWVwGKCYAHwib4bm9lhrz5DlfNTYM7z0aYfvAfmtF4PEp9yXthN1vg
         0how==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328151; x=1797932951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L61vW4TIOWfTM5mjguZj0R3LSIV1ZzSFYNt9Ll5eedU=;
        b=HdsYOnEtZ10t4rWWibekZGQigqBZ403zv0hvU/V2ut8CQ2tRa/QbPsTLYKhReZdizw
         JdVkhNzruSBRO5sYscf4qcXU0zdjXOwkeM6gKmNi2WzMysCTSfC05P4sSrudb0Nj92wJ
         FnOZx3CxtlgyQOYx1HDxlI59Ih0FvV7vqVHBqICl7U26Mgb/ZXFqKhfxwMcx/jDYjHw4
         Ju2pP26en+UD+NoyzVy1opfiVct58RxjXz1k3BB8b3wAVPEJn5HPXY7yDWu0JMmP5LWc
         mvszYW8L7APX37gQSNsBhG/5+Hj4htpgeSXBJ4r81XqUOHHNYTLuoLkxZOrJ5+S0PoxU
         IQ3Q==
X-Gm-Message-State: AB4q+uGXH4pwF3VT4zTN4uHB9zrDv1MZ48wN9JXa/Natfph+wcTavdbz
	ynxf+XZD0rp0+Jmkqs0q3Pyrc9vQeR1hU8yZWCzz4Q+8+IXeizH5xSkakAMqjAGRrNV5G1vxLak
	3hDoER/ciNFWRZLbYY+nL1HJowKKcSwM=
X-Gm-Gg: AZFdTZd0ifsCEzDKJIRxrbY10wqXH0ag7+s6cNOkTZf+hlAtlJnhTCemDVefkCIRP/m
	a5y+CuuBAoxf/JAf1rcEdI5/5y3PHL+MdT50pZvBgcOEJbMrNx9wn//x21qMYlo+m0rOHLm+yYd
	QTfvJPAbX74mhZOoAMoGCmPHvw/2mwBRlSoQXUy5+azT0srqfawOW1MjVJaNwNjQwg8f15ocA3T
	xK+lljie6YDbzFuAKOrNKOnqXIiuIYCVJXyrRXrBtFCCRIL5oS39nyCxByYZ850eyCFWox3Vrqp
	Rpe1PVjnAHmqbZL0uTfMOgJOyk46EbB8x9LUV1K08Zobd6XuQNs5dCOhzv6qjqLWhBMYKiJ7sIM
	aTQ1CF+jFdYAMpun17CaLFU0Q+fzn48EMTRrRchJrzztiPcpsnLJh0lWaDizG
X-Received: by 2002:a53:b04b:0:b0:67c:1907:922a with SMTP id
 956f58d0204a3-68093c3af52mr587373d50.18.1797328151020; Tue, 15 Dec 2026
 01:49:11 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214161027.186610-1-a.s.protopopov@gmail.com> <55544957-8236-4c62-be11-82c7b18be821@linux.dev>
In-Reply-To: <55544957-8236-4c62-be11-82c7b18be821@linux.dev>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 15 Dec 2026 10:48:58 +0100
X-Gm-Features: Aa3M54oIfNUWTgn-Tvdmnp9B62p2L3b0jImy1nWsIdV3gvFr5wGACFTzILzyWGc
Message-ID: <CAGn_itz57c6s0HyQ9RtsJ=4_NfULF8ftyJaYpmNkN6qPy0A=Fw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Reject fmod_ret programs on functions
 which return void
To: Leon Hwang <leon.hwang@linux.dev>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, KP Singh <kpsingh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:18=E2=80=AFAM Leon Hwang <leon.hwang@linux.dev> w=
rote:
>
> On 15/12/26 00:10, Anton Protopopov wrote:
> > An fmod_ret program can attach to any function with the "security_"
> > prefix. Some of them return void, for example security_task_free(). A
> > program which returns a nonzero value skips such a function. Its
> > caller cannot see the skip and goes on as if the function had run.
> > Commit 6ba43b761c41 ("bpf: Attachment verification for
> > BPF_MODIFY_RETURN") meant to allow only functions which return an
> > int. Reject fmod_ret programs on functions which return void.
> >
> > Fixes: 6ba43b761c41 ("bpf: Attachment verification for BPF_MODIFY_RETUR=
N")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  kernel/bpf/verifier.c | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
> > diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> > index 7ed3721194b2..d508763eb9e5 100644
> > --- a/kernel/bpf/verifier.c
> > +++ b/kernel/bpf/verifier.c
> > @@ -26253,6 +26253,11 @@ static int check_ext_args(struct bpf_verifier_=
log *log, const struct bpf_prog *p
> >       return 0;
> >  }
> >
> > +static bool func_model_returns_void(const struct btf_func_model *m)
> > +{
> > +     return !m->ret_size;
> > +}
> > +
> >  int bpf_check_attach_target(struct bpf_verifier_log *log,
> >                           const struct bpf_prog *prog,
> >                           const struct bpf_prog *tgt_prog,
> > @@ -26617,6 +26622,12 @@ int bpf_check_attach_target(struct bpf_verifie=
r_log *log,
> >                       return -EOPNOTSUPP;
> >               }
> >
> > +             if (prog->expected_attach_type =3D=3D BPF_MODIFY_RETURN &=
&
> > +                 func_model_returns_void(&tgt_info->fmodel)) {
> > +                     bpf_log(log, "%s() returns void and is not modifi=
able\n", tname);
> > +                     return -EINVAL;
> > +             }
> > +
>
> The fix looks good to me.
>
> Acked-by: Leon Hwang <leon.hwang@linux.dev>

Thanks for taking a look.

> We already switch on prog->expected_attach_type above. I wonder if
> we could factor out the common checks into a helper to avoid testing
> the attach type again. The fsession check could benefit from this
> as well.
>
> Anyway, this can be a separate cleanup.

Yes, I would rather keep this change small.

>
> Thanks,
> Leon
>
> >               /*
> >                * *.multi programs don't need an address during program
> >                * verification, we just take the module ref if needed.
>
>
