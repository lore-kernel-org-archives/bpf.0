Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159344;
	b=TAi0U75YjN8tyioJ4SsFywxQ5jzmNbaJn9sHDvaCVrvXA4BFvHyAnoH/+rhzFMwmjlAx
	 MRHQkYXJQV/5s7p1C95OO0CGLWCJtMkFg2je3uu6FhQA4B4kGKvWPi+WgiJIKEwnAoaKq
	 cZd38vp123WniNaIWR/YwmVGVN6dpaunSLnup6dArop309txI9/AoujLaZxQmzFxn42EW
	 M3QL90b6UGkhLk165Uyy7CtX/L4vVcKi9iZztUhCe70ghmcojRXBQpTkWf7wetMY/AsmT
	 XDopp3KjBt7tCzjCT4FtObbQpgN7tT/fk9UBH7LAbEmSB1yiuRi1P57wRr78Xviwxzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RyXnco6XJ2Dxtxf4tdZ5towzxfjuGuDMSQsMOq4633o=;
	b=fKKO4RxN6OWlivnPEJadzM5aRv4SFBx0tV7MbyUVcTcd8W+VqWzHolTzHUgHpGeEIQfp
	 LKOQzFONZjGwddR0vUn+N1wgY2zhQQfXJVdafCyTT4XzTj8jJcJXujn0m2Yc9ZccEvLVW
	 +Po5MqdO4zVhnx1PrdNw4wNJLFx8gD70KHQ3OstukwCu9/ylUqZ5CCbZWddu/2SQuJ1A2
	 ZdJN8IXgdYnnM8rcRBT4ajEqx+HTwZpZr9DuznqTJJkswr3g5CcHYBIIdb5jO1DwZPd6f
	 eXfh5BVuKWjQOfAljoY4L0+DzEEMDJjOnneVClMC3OQRFmUvBloVe5gNlR9vXBtpMUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQItnijO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85060606A322
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 21:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85060606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQItnijO
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1226233f8f.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 13:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159343; cv=none;
        d=google.com; s=arc-20260327;
        b=ZCJt7N0UeVC0EQSmaOvBGxx74KnU87Xg6QitC1napP/uJxefZWalofhYXT6EX7WzaR
         YylDiEUj/2P7iX0VuNr/6FfJBhvMqs8xb0qtEjePHpEYf+mPPngkaOiCF1KhN2AnMWyp
         Pc1so4oxao2UKEvK9y2u/lg380iac9jjyPePzWdAnrN9nJJ0MupFbAeNExnpXvI4Co8i
         jLQ9ILNoSUNxfeAA3j5WFkglgIDSPpCeE51BxSDR9CW55waXMJC+GNbkE3KLpQVe2bnw
         4dO3O/OSNKAFAT3BWDlsuudmXOCC4sidn7fVSSZexyzIjWtb+eAoDZrVvVXbyo3wsJW9
         xikQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RyXnco6XJ2Dxtxf4tdZ5towzxfjuGuDMSQsMOq4633o=;
        fh=dswrdAFwaYcnq7HYTjSxuJmKkPVyCKsedc2/N1ZPBI0=;
        b=cUWvkJLOnZ2erD4N9KIllh9eDjHIXawghzrvlOfXUvYhfpVg0wPvd45Bc6BUpA9N1J
         Bn5eJYcoJYuNcci+b0Y5JNx8oJRcILLkAhDL88t3h8FCNAi2X0ZxXFOMAEyth4hCmmjQ
         RxRbeZnquBDtxZMSobADrwlrRVcmNSSblSRQVPJ+euMqe8xtvfzWSfHyl6AJWCAsIkC9
         YiNu1EyDa+sR9fBrH3ghGM+LN2JoOMl2I6d7E/sXBAFhMin3CgqTKPQA5zyY/ObQMlwP
         TX54kQF9Pq9HIkRIaD4jtm2exsB29UgaW7zJz8QXQ9UOfY6RAOCGRcTeP1x/4+xdKKG/
         +79g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159343; x=1796764143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RyXnco6XJ2Dxtxf4tdZ5towzxfjuGuDMSQsMOq4633o=;
        b=rQItnijO5/NOEl7Zw8w4yPvnLmtguc3+qT1hoTUUOMydcyUbH0L1LvwP5fh0cz9vge
         wyzwNLd1pMZjiRfENT3Tgs9f8Vp7KPO9UI8f7fjIdBPTt8Wp2MrGZC5SSNhVe/tPV1Na
         q1o+XQDrAUZOAwT8WiNdI9V73hMo4H4JZmDB41vg9/mDyx0YHLlvUBQRJcZOfmFswvil
         Y8G/IeF6Wd2yYqMdWOHhDA+3+ZhDp7vilq+uyxZ3wNxzU47fZdDqaWw5EIgCCeF1CsHx
         VrmwSUGTuwK+zZje95/Bb26XZAPrOebz66pt2+rdW9VqHqq+EwEnAxQVQIpgyAnFYk7M
         yriw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159343; x=1796764143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RyXnco6XJ2Dxtxf4tdZ5towzxfjuGuDMSQsMOq4633o=;
        b=QgGMNpmep6so5g+aqnwlPW5fHQLVjY43oLyJoIsUgHYQEu2UNaRj9iciagLnLFhcNw
         IQsJQw+0zui2DubjQ3ZzAElUaA0DBF2ma1COw0oq4xz047HsyW1nVWCImzMSyU9v1ZHS
         h+HZhmbVJv0iKZ9vAVlm1jVOsdKBRhnVDwFNNAc0nqmHPiOB0vqo14AH3FNCIcINi6BD
         5zB6c93aFwSGvYE8oUHX+YC+wzajj0cQrMGeTYhba4KtfkDwTSSUeVXutqEViottVkar
         z5G5JnQ17bhcHRComSYEbKNFx6shJjAij4U9GWqsaMwpPPHpgNAj/Vh1xvhtA/sI0pHH
         /D7Q==
X-Forwarded-Encrypted: i=1; AL+hErGL1+D87LwNCDQvCkJ9B+ZVeksECAW6KJG8MVMlOCBYmukvTsKVEnQCLdr0qx8L2LFadJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ONxaM33D1jdlwwjhCHm6E1kP3N4vlwsEOZT6Bc+Avz5eicvrc
	NKJcXjy4Y2wfPPPJY0vLWxErCZz14CWzEE3Au4UpPqocBHSn36ANWHe6sPQHsy9WsVMg7EeJBTj
	hHA2SToGP9/UcxOhtI7lnAy0JFfSZGEo=
X-Gm-Gg: AZFdTZePikz90pYvF3QTX78cGWVv7luw6NdRM/JPF9lKXHm1I4FCxVpNVXpOaAGODVf
	XRTBdkovYdz1+o3qaSCrLw9ml6tJau++PkhQyVO0I4L1hfWsjUJ966ng86DzLD52CKPLANYfg1j
	qUNgYA9Wt3kEYsErA7bWBhOxOFDYkp85D7PDnARoHOsPnxUdggJGmYa5iodiAnJBg2BgBd1T0Iv
	gudGuSsk8NEJX66spVLPTYfnF0bNVKoDnbhe50iFHNth3h0aKqMxVJjGY3u3w+XqYfKEzW7htDj
	bLsORoBJh5FgRX/t8vkh5VrhFEhyYMAzRt8ak0zUDNK3R29/sj4Srl2rQRCFychIEdV2dpk/kZe
	7+aNNe/tUXJILreCsavd6zSqlCVi5Rz3d7rKf2d1G6ik+mpl2SX/pJbHmEpikhJ4WeA5COtxc9W
	IkknvgnxQJcHzvt1NvTjT4wuIWWNNzLesHkQ==
X-Received: by 2002:a05:6000:41cb:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4baa47af4fbmr41439492f8f.1.1796159342794; Tue, 01 Dec 2026
 13:09:02 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125165845.45806-1-almagui@kernel.org> <CAEf4BzbkrVyCSW1aRCo_s=2pxK7NRfUnznk21CY4-txqveRcnQ@mail.gmail.com>
 <DN4UE2L5FO1X.1MKV1JVQWDT7C@gmail.com>
In-Reply-To: <DN4UE2L5FO1X.1MKV1JVQWDT7C@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 14:08:51 -0700
X-Gm-Features: Aa3M54p2l9YjZqPDnGqi3Bh8uZKJaqtF20P7J5sUsdXDY-epIhQ6Lh4jaI_ZPiY
Message-ID: <CAEf4BzbzLLmEnhVfFRRM8JrkDYvBb4SaO6GTbTEHrDE6gSioKw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/5] libbpf, bpf: Utilize CO-RE for BPF
 program parameter presence, ordering
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alan Maguire <almagui@kernel.org>, daniel@iogearbox.net, andrii@kernel.org, 
	andrey.grodzovsky@crowdstrike.com, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	john.fastabend@gmail.com, mason@kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:02=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 02:49 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> > we need to make sure that we can use
> > __attribute__((preserve_static_offset)) together with
> > __attribute__((preserve_access_index))
>
> Yes, but pls remind me, did we make it work in the most recent LLVM ?
> So some sort of __BPF_FEATURE guard is necessary?
> I don't recall whether we added one.
>

we talked about making this work, but no one did the work just yet.
And yep, __BPF_FEATURE makes sense, otherwise would be hard to
guarantee things work on old and new compilers

but you guys figured this out already and Alan already filed an issue

> > And I'm actually wondering if the better name for this would be
> > "bpf_ctx___<flavor>" or "bpf_ctx_args___<flavor>", because it's not
> > always *function* arguments (tracepoint, BPF program, etc). Keeping it
> > more generic as "context arguments" or just "context" seems more
> > future-proof.
>
> I'd keep bpf_func_args___ to match existing bpf_get_func_arg() helper
> that reads the same slots and works for tp_btf (which is not a *function*
> in your definition).
>
> bpf_ctx* sounds like it works for every prog type,
> but that is not the case.

ok, it's minor, just a bit mouthful, that's all

>
> > Also (I only skimmed patches, haven't gone through them completely,
> > will get back to this next week after holidays, sorry), I saw you
> > mentioned the limitation that this context access can be only done
> > from entry program code, right?  I think this can be lifted if we
> > apply these relocations after subprogs are appended to their
> > respective main programs. Not sure how ugly that will be, but you can
> > try that and see how it works (please do it as a separate patch to
> > distract less from the main logic change).
>
> Agree. good idea.
