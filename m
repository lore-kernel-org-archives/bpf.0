Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936552;
	b=dBL+0OLRD4BBvG/MjyROwJucJ4AI1VHeeTAbkXaqJp9hb4fQTdVz3N0UdfyS7JMwMuob
	 QFbOkom+Nr7TJQadBo0Fof3SfeA4xR5q0+AlFiD0FoJTNZ26LPIrzIYN5eONm009ZwLV7
	 1TockKTSTYr/UpO3i3GawmMT4olY9PjjiTo1B5xCxzxzL5tduBGRavE6nMw4bWV+z9tkO
	 fE9yGUMJALQO9Sb2awEC600AIwtiT6G47wQ4FFtn6POlZrEjU7lC5uePYOJ7Dtdyup/L4
	 1AC9upB/GIAeHPhZv+4t2+iaLa5jioFgaHaMZ3aobmOoJ8qCsWEURmhHHq21HLjxLqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
	b=jHUNfw6l502y4BvVdqCPBCgdGBGhjRdiOv8oHmjHzT1QeBCpqeZKkzoXoDwtDhdwUFYA
	 N8TEOwoQWFCzRPhAbmR7V6HvM+SfeqmtXNahxMX9eJiXR3QCF+80GR5FxYvw19cd78plp
	 OCJXpJ8cFSyKJDQefiJzjmILVoHKBJCZ0F3Sfw77ECISbBDWYAiF1bX1RELRa2fx/wYu/
	 YiH10Okx+y8lsGkdG50lcOBm0ecmyiAy4a2b3xEdXDBg5XSRP65F8QPlnEUt6P7lT6eO2
	 vXKejNG4joUHlWzyyK8ejWWUlp3Ph9Pwbh8N5b0wV8wLHBbP8/oYu60M0CQbfHTZ/wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGp6zBHx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B49A606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B49A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGp6zBHx
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48ed0b68895so22477fac.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936550; cv=none;
        d=google.com; s=arc-20260327;
        b=iJcZ2JjQyFgB5PL8HdPeYliqUcSDVlQm6TaaXgyuiPtEfcWTG2kw5xZwU/pWnPOqjZ
         gBIOM4xcnblh2+yEXtEKMYpNQwKIpP8EaobHzv9NbOh/D5BGUZR1vxjdV4isvt90IK6t
         /7BjqbTSgWnawX36+c6SvQIWRhgslk+JIqNxjghzEaR2lIlQE3/a1Oflj+TvAxNs6Oy1
         sL36UPLYKggQkOqJUD9FKc9ubNCtMICo3OwOR24YrfTDUH0Ck56pqoC7SX3YbX8dXiCk
         1MlbEvkRhrG7n+N1ObutMrLqR2u1WGFhts3K0frjSFKR1vKzy8jMitMN8895aBUaQ0QB
         YPpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        fh=ouNRz0NovwaTQhQhHW1jnhVvh7C8rcQyg7ZeFfB5ub0=;
        b=Una7U0DXMWYisCp8pwYDhld3FW9MARo8+sNuzHg2oB7SgxxPQaKMaVkoCCPff4L1ex
         MmzYnH7Yan/hlWuGiYm9v8+Bmv1Z8pR1zDKsipAsY461ObJjoKoxZKqlZ0VawID/pgZH
         YaDEVDN16oRlkf37lonq8VoxCDQCVcOr9PAwptKACnCPYiyiFyhPk861HwgHALYu84WM
         gi+Skg+gFZOxxKByXjVjDH+6780x3ZTFPd8V+KPW9r9/LIIWYldd8j7bUOdT4bqXlktF
         InGoCY1W4nY3uuyMsW2BloCl9FIydv7faSYh1pFnP7QT1H1Q7NaqrucL8Nt9Gjp+CGuF
         jRBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936550; x=1797541350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        b=qGp6zBHxcbgrlExrJAHDhP6DiwtkjZB7/RuX732S56Apg/d3HjjxBY5JNjl7gD8B9n
         Jrv3A66KFP2o9MlavdH3S2NS49LgPVmdN+8hT0luXh0nRwYIrpDVUiv/G++SH6+U49v8
         iZe6SO6QNtdzS92DnmWkUXLoaGQ4fJFDl1J7KGYYpOuyCEBMn0/M9EYVnCGdm3YewRjj
         BFiV9hJz78K6dc21Ajs6qfr1Fsgs27yZ/Th9uyRiz/9L54m7APbs7IQqNn8tnXy0GJyQ
         R7p0SgpfQk/iIQonZdu1PyOYqNlrR4vnTa94pf13XZ/VtWLnIfQQ/Yzq3fOpUjtS5qBj
         TSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936550; x=1797541350;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        b=Lvvi8owiaqrEU2vwoONbKwKvce+QnT/wsjvI1F3Fmcbx1Mt4GHV2jx1K0lDx5EntyO
         JAsbUbG3wzvfyHcklcBnTiQkFTmxCdZrSX2vCf9U7fsRwq6EbxadDVIpXXHW5ktlPN24
         bIMN0rCWOeFLxslAxB7CMLD5RGWpVKcowCPGcavbUUNwBUUDWqoWhYmdP0/imTqay2x1
         afBgrlrGfaaDPTAeR/hpp+kRSvkSCsYmgHrpZ+4f+0cbfn/7NRHNRjHYk/5yiFcyKHrh
         DxqRc6LkhYBDAG6v8jUjPOO3sO+zx/31PbvteARixK101UUYu/fwn5T5HrGvvtzVva+k
         H8GA==
X-Gm-Message-State: APuU4Z+vVTau8dLljhIvr+7XK202cwqvABG9kAay0JaCGDUoOYzGYa0O
	NqtMZoiVZ93oIqe3cKf5myN59FkV5ALtdN0970I1dIkiLpyapVkLFQFPcndEd2AsbfdT4eN7efc
	JV/5YuLrh/7vYpFf3de0Uv54HIL4sKKM=
X-Gm-Gg: AZFdTZdNqWWvILKIZoWhClKMiKaa27w3eKdHY1/bfGWgorJj6XsSOxZHmFJwbi7bKRw
	rypEghc5wgjEmWSONPTJoVCO1fyiVRCPOGShl/tABt3/epzohRyqXpmbF1vrUbRZcqFVI++X2gR
	nd0lmQsTqo6XtUBLbaB1AVl18/3kAQqrVRUqX++CoH1UpILkwrgBJprDwFPogp3ix6+UF2HmAp5
	fRGvqyk8l/s+LVlxp41HB5egmOkktayL2bO55T8UUjFFPn9dS176ZD/u8/gVEP1Ul80Cl5S2bDc
	xJ2q/uSt9NjApTih/4Yb6t0ab6lgORwiFAdyDW+gu72T53P20NSnz6uV/3zgRU27S4PsWr6VDTH
	n4QSJVfKx8grcwjbXDHHFdKpJ4IVPoXSOFk89Aio2f1uTTvzpPMQC0aiWulPCMppKPedS
X-Received: by 2002:a05:6808:2f10:b0:4cb:f21b:6f91 with SMTP id
 5614622812f47-57fc6279c93mr617143b6e.36.1796936550484; Thu, 10 Dec 2026
 13:02:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207212227.1207691-1-priya13swarn@gmail.com> <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
In-Reply-To: <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Thu, 10 Dec 2026 13:02:17 -0800
X-Gm-Features: Aa3M54rw0p_ua4F67rqjPmii8yKu-tfWgehRrdSwctiiqRCAB7Xs3QszzaMp7gE
Message-ID: <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Alexei. We=E2=80=99re developing BeePL, a typed language for writin=
g
eBPF programs and a formally verified compiler that preserves eBPF
properties till the bytecode. BeePL lowers to CompCert=E2=80=99s internal C
representation (a formally verified C compiler), and our CompCert eBPF
backend generates the BPF instructions. As part of our evaluation, we
generate well-typed BeePL programs and investigate cases where the
Linux verifier rejects the generated code.

I checked the register-allocation dump for the original bounded-loop
example. CompCert spilled the 32-bit loop counter and placed it next
to another 32-bit value. The eBPF backend emitted accesses at fp-36
and fp-40, which share an 8-byte verifier slot. When the verifier lost
track of the counter on reload, it reported the loop as infinite. In
our earlier test, moving just the counter to its own aligned slot made
the program pass verification. I=E2=80=99ll look at giving 32-bit register
spills their own 8-byte-aligned slots in our backend and measure the
stack cost.

I also checked the C-local case with Clang 23 and BPF GCC 14. Both
compilers placed two ordinary u32 locals in one 8-byte slot at -O0,
and did the same for volatile u32 locals at -O2. Those were source
locals, so that result is consistent with your point about LLVM=E2=80=99s
register spills.

For v2, I=E2=80=99ll drop patch 2 and use your narrow-fill diff in place of
patches 1, 3, and 4. I=E2=80=99ll include your Clang callback example in th=
e
commit message, run the verifier selftests and a before-and-after
comparison on bpf-corpus, and send v2 without the RFC tag.

Thanks,

Swarn


On Thu, Dec 10, 2026 at 12:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 01:22 PM Swarn Priya <priya13swarn@gmail.com> wro=
te:
> > The verifier tracks a spill only at the start of an 8-byte stack slot.
> > A 4-byte store into the other half, closer to FP, makes that half
> > STACK_MISC, so the stored value is unknown when it is loaded back.
>
> You asked whether a slot can hold two spills:
> https://lore.kernel.org/bpf/CALwH25TAC0T-rkOJT=3DhgQQ6Vpds0qGTSe8dFx+-y5n=
Z78AG1Rw@mail.gmail.com/
> No. sizeof(struct bpf_stack_state) is 88 bytes today.
> It's 136 with a 2nd scalar and 168 with a 2nd bpf_reg_state.
> Every prog pays that for every slot in every state.
>
> What compile do you use?
> Can you fix it to give every spill its own 8-byte slot?
> That's what llvm does for register spills.
>
> > Compilers put two 32-bit variables in one slot: clang and gcc do so at
> > -O0 for plain C locals, and at -O2 for volatile ones. We
>
> The series doesn't fix the simplest such prog. clang -O2 emits:
>
>   volatile u32 a =3D 3;       *(u32 *)(r10 - 4) =3D 3
>   volatile u32 b =3D 4;       *(u32 *)(r10 - 8) =3D 4
>   return buf[a];            w1 =3D *(u32 *)(r10 - 4)
>
> r10 - 8 has no spill at the 1st store, so stack_low_half32() returns
> false. w1 is unknown and the prog is still rejected.
>
> > 1. Is the verification cost acceptable? veristat over the selftests
> >    (8049 programs), without (A) and with (B) the series:
>
> No.
> Pls use bpf-corpus from my github.
> It shows that 6165 programs change.
> The largest changes:
>
>   prog                                insns                    states
>   ----------------------------------  -----------------------  ------
>   scx lavd_select_cpu                  21587 -> 82892 (+284%)   +267%
>   kubearmor enforce_proc              112447 -> 84127  (-25%)    -25%
>   selftests tcp_custom_syncookie       12913 -> 21093  (+63%)    +85%
>   bad-bpf find_possible_addrs            696 ->  7426 (+967%)   +745%
>   scx lavd_enqueue                     20540 -> 16509  (-20%)    -25%
>   obi_packet_extender_validate_h2_tp    5850 ->  7400  (+26%)    +29%
>
> Thankfully no prog is rejected, but lavd 4x jump is too mcuh.
>
> > 2. Should the other half be tracked as well? A 4-byte store into the
>
> >    slower to verify. Is an equation over the low 32 bits of a slot
> >    something you would want? Likewise, a store into the half closer to
>
> No to both. A 4-byte spill has an equation today. Patch 2 loses it.
>
> The fills are worth fixing. They need no new state.
> Pls drop patch 2 and respin the rest as in my reply to patch 1.
>
> Drop RFC tag.
>
> pw-bot: cr
