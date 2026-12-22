Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907506;
	b=LXPR9FvHe/HfSx2NIdutk7uDpRGMR4yC+VHlTAVX9HCZFwydhbOHhpS29HEJ1IHsfRyT
	 Rk1z3INu46UC2okJfig3gagATfK9eEzT1lYftgpi/kIc4tIqMmKE09kHpjmI85B05vwhf
	 T0wELRLnB5mlf4v3PGO6xsshJgDPexc3WwqDZU9caOBWQ0PU67iL8vCt1LpGTOswurekX
	 ctmAwxICyZda0IWlxr8Ez+4j8unYbQx6XR7r/IAa0PiareRXei8MU/M1D5YGk/M7hqU1r
	 OZESncH/Me2S9uVtjmSBRMHwpLOuLFsGsgsKWUYekx/mINpiO1riZ2SRSA8qZmAk1gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
	b=2aY65tK0m28s22yiCrHQ6uefWN3T2HJiSLzO00Vz3g+nwCywCosBqAHzUO4ujQRUfWma
	 5gWtkhhEtIl9ukSj07rK8mGGf76e+WKwEGlAINse7jrqqasdT7rI3LCpnraKdwxACYU3S
	 3Yo+eORUKhmnb29HHcYep1MeY2fj+3p+NDHFc7bbJzdnDLhzMPUyZDYKSzWALVulunNrc
	 uFzuEJLiXfAHrM1+8Nvh0hwmaOcx2ceQcKVlikRN4SWszSJ+w3FN06b8O3Dyu3Wqxov0S
	 s78i08ymo4fmt+YUs0kBn/16I5bbSQ+Kf8I0z1GDlJc/Ze+8/bHxjeqFvb8GzvjhstQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sQTCk/Ir";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E28606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E28606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQTCk/Ir
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-512d4493c85so122455fac.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:45:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907505; cv=none;
        d=google.com; s=arc-20260327;
        b=OhMObDjAH4rRQPwp8Rru4a33Ux4dmN0mdK3ytgrHFSDPsvArJHaGfakrh6flcFzhBc
         ggXPl7nt79DZWCIYZPreM0fQSfPt0heor8als0FK8Nt+ky7MdfHTzjFSWK5HjMMEs8pV
         V7gkrgx0x6QiRAOnoLfWB8ViR3fdVwouXplT93oi5IZSSH00odK8khFuWbESBlmXCaMv
         d9hOqtoTCto23OZ/lARKnSJ66RuwHjPGwt7f1qq4m9ty2SBUkUXow168oo/f/amPawNm
         rEFZYukFgCNakoktYs0p0rx0XY4bTmcVxrdQ10o2YK31YUJdu4H012S7xjKxwdifY7cF
         ajKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=Dl+QWyWkC99BZGXQoK/UIDo/cNGtVroCul1zalCFRPVAeRWqncgNhqlgjzrmlQw/sy
         tK+AKEHtAvCSaklH1CtD9SuhB5kVBlrxo4GThw47+aBORbFl9C3FCmduJ0Nnc093S/QR
         lWKCRpI8x//mOYsV9K1q7bs3B+4wtYPh+dHKbh6ocWmDmVJuEVJbvDL5ze0wVV8Rhu0W
         BnvcvLWbZ5k8+s19nsQukDgiQcMumtnwDE4mq4wwoj1aI83qVMUQa9TeSK5SwNUs/jDz
         UayyFud/0VON8HZgEJs9viJf9ACZaMGAZUYgihDejfoC0HfFEytsvvXjxaBUAdHUzPKP
         HaeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907505; x=1798512305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        b=sQTCk/IrTVa0iwP0PTMvb1vUXMIcPZh1WzosQL5miO+GK/rhgQX/I5INm92x6oTFt/
         2UD7xn1EuGp0AnXa9KKjZye3E4Tc2itIDm0XsLcx9BxEQCoScupG/LE0oRQmd4RXKDJC
         uzcfsleS8fVOjn2SZuEEg5DftCpDlBYDhrfxsEUX+ynLmUvDnjWM/qv2lTYHXjHnkdIc
         UMSu4DlXuxHu3YJnaXOPhSzsBYR0k9PVnUbe7fsXDBEp8rO09w8Bs+R2vvesJlSFrwaP
         hNYTdH9obmsUG1YMCkyLHug6X+vqZvXeKOtiF+y1qS0Izq8Nel6A7u3gbddvkfis9X/W
         f/Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907505; x=1798512305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        b=cE0P5MXqvH4pBM8otJWiVU8tlPLDNLX9T7iWZuAfwqIpiw1HcarYOtK20D/WxmxH9V
         6QuQ//o6OBOPwLmp8akrKQiaZh1RP+BZXkh8LjXKgMS0ijlpdMsS8ZiANDtcbXqcj39d
         DOx/8nWC+3od3ug3jRpTcBJQxWXd4lZQaM0dS11AmwvXZVu/6bH/Q0oWUhLfmyrWtPf8
         s4CZWCDSx5N+l/Y9OnoThR2aKUzdr6v4RqmMCFrFLcbJdL8iFQ4KeBNfe8SdMY/thrkd
         izGd9m/OR9PLspfbOsPiO/4wzxFdIia51Tb2n7NQHswyTX8qdmzqqr3re1+umuHDNP6p
         mIdg==
X-Gm-Message-State: AB4q+uHHLiMsG3E0C3vP/59VmEuGP23Q8z8mP6hHQ932bmVhJzbNKUu4
	lD67teAyTpfBEa1kvXLSh+fPMPLhY6xO/YL+VN0MAtz2WaSCxOfTyyAfxUM4DY+3HHaFoA0REh+
	uQLJWcjbvDjMqMOOFYRwYHDwi2YrKSGPpMtJ9Bbo=
X-Gm-Gg: AZFdTZfLoffnBGqSMHFvf5LsmzBUOcgUZ0oJUn5dh9mci+d/Vm7Trm5OUCJbQIhteUf
	U6ciImHDBTyJVETjtrbkO328WB7zucNo5zjIDaJjaZwXzsV1z7RzTCbruKO8TvS638ZOp86tuLf
	q3TV4rCcCklP5kJjLWITVn9lVYd7gT128pQ3e6Ce4SARgijt2A+TjswnfbKzkToDZmjpdimWvMF
	n55NRhFLDsA7qqD9wEH91Wos5hWOsZarSrwCdesC1TaozPP8Kno0/wjXgJOycy6Us4XQ/GP/2rQ
	of91q5B/Dm+2BmpHwsxpcTWxOQDE9xfbQqCY3xb9MGN+A4pOBj4ssnHSdj0X/A2OPlmyB5Zp/Sn
	28MY10A92NxOWemxCxzxKeky8QTtTAmAA2b58Rm7ZzN32nzPfSAABj9YkLfsl+kjTSNsj57UOs/
	pKWSRGpGfgZpekKw==
X-Received: by 2002:a05:6808:350b:b0:583:3349:d687 with SMTP id
 5614622812f47-5899e2afdcfmr686399b6e.48.1797907504954; Mon, 21 Dec 2026
 18:45:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-2-priya13swarn@gmail.com> <sashiko-outbox-283610@kernel.org>
In-Reply-To: <sashiko-outbox-283610@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:44:54 -0800
X-Gm-Features: Aa3M54qQFr385E-jm8vVzb75GxGcku1-oNTAYzqDdiA6W7aQ178T_aACSlaXWU4
Message-ID: <CALwH25RqJrC_OE0N2uJuHJp2tESv1iGCCs_K8QkDdPpqTV_M+Q@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop()
 passes to its callback
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, v3 puts the opening /* of that comment on its own line.

Swarn


On Mon, Dec 21, 2026 at 6:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: multi-line comment in set_loop_callback_state() violates
>   BPF style
> --
>
> commit 372af1bfe44484cc2e70ae1ed4fc25b3c954cae7
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> bpf: Bound the index that bpf_loop() passes to its callback
>
> This commit bounds the callback index register in set_loop_callback_state=
()
> to [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1] when Spectre v1 mitigati=
on
> is bypassed.
>
> > diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> > index 03817f2f7ab4c..5a6960be60581 100644
> > --- a/kernel/bpf/verifier.c
> > +++ b/kernel/bpf/verifier.c
> > @@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf=
_verifier_env *env,
> >                                  struct bpf_func_state *callee,
> >                                  int insn_idx)
> >  {
> > +     struct bpf_reg_state *index =3D &callee->regs[BPF_REG_1];
> > +     u32 max_loops;
> > +
> >       /* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
> >        *          u64 flags);
> >        * callback_fn(u64 index, void *callback_ctx);
> > +      *
> > +      * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
> > +      * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may st=
ill
> > +      * call the callback with index nr_loops: bound the index only wh=
en
> > +      * Spectre v1 need not be mitigated.
> >        */
>
> [Severity: Low]
> Should this multi-line comment put the opening /* on its own line?  BPF
> uses the modern kernel multi-line comment style, where comment text
> starts on the line after /*.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.41=
67978-1-priya13swarn@gmail.com?part=3D1
