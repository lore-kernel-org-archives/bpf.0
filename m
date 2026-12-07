Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687245;
	b=M7MI9evlyeq1GJInBDFPoDPsZCij9SlOF2owp8mvdgWL+Ai001i+xoAGSjBOsmCsUcNw
	 GUhuZ2UHR6+ehPrpb0kOlvwiSepZZWklsSPir0FO4nkHawWzxZ8PwrLrpFNNXdDfqEoxb
	 FLqjW96uAG3oG6iI4+EIvOS1GegXvUskzDaXQ86DFis/mh+VTXoy0i8LwN2t+OViQ6Ng0
	 QdypbKwTu1RYLnKHv9fUnzRCyvgFHbiAK4pzkUbBU9nxISpj8Qb9eN7jg82Exjw2hPFhv
	 nIHoJ0q1cJsPf2VT+G+2lmSM5T3VrFk37mQySsnKmfascJ6pkXggs1BFwp87wHNXG0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cjrlFmTHCgp/q3PR09ChDr3RHX84LuKH56NnW1fDTEg=;
	b=0W0J6iK9KnvCDpyE1cSwpbRzjWv/rGbOi005LD/OlQ8vlxFO9pGAOcur5PHBetGr8Th4
	 FWDYbNXh7Y5EwpjPn47xLkZstyJAbIiJnv7HaxZfts/KYDisDdyVMJvprWppJQe3hFn0v
	 OFVskbT3twzth84dHModluAtArOgTOR/jdVDky+s69Zu7I9wyT1me5hzr6eL4OVxGmud8
	 eotuRGRPcH4pYFg7fdQ8tB+ZMUWPZBA1tCfTxy5lll+tf/tBbF/N8OnYBTI7ULHPigHh0
	 lalfZWpq7XEzl3XAvXlV0gEBG9sTx8c1tmUlvVUauF0d/1+W375iydbNhQQGfR+NsaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tp30yXJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01606606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01606606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tp30yXJf
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2284533f8f.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687243; cv=none;
        d=google.com; s=arc-20260327;
        b=jorgUv4KJhi6BNkdmu4dxRbt78bqmOBnjHAiiAUDpJvN3WD0OepxvWHLCDYcMAvd7o
         WMc75rwi6Q8QLgD06ApQ+kibOoDR2LDuDqjK3GDs95x27675Tfvn9JpDL05zbCjUUHqN
         NlGf9KencHqE1DB5RJNaeZsGOmhTRd2UyiT49qN0ex1MQe4KqF/x3BtGJln9OH9yL//M
         kQrg6LNnixJjC1g9qZnbmvH0msEIbCC2WZXHIGqK2MNr/euO4ydw2YuDOYkqkaXgHNc7
         Eq59uzpySgq+Vxq9K5wnrBky7FOBpE8OqueCqPxedj0dILtkPX0qGzpUi/gOfkJn6xcq
         J1bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cjrlFmTHCgp/q3PR09ChDr3RHX84LuKH56NnW1fDTEg=;
        fh=hPjYKWZnGlethMjNtz8Qa6NfyxZeJDDQiF85qRCX4v0=;
        b=JWJeJ+HYMkYl+HuuiTAMfbzaYFYOGxwtTR4k06sDvIDptHzeOImQgKLacwRAOn1KQJ
         oSIjvGxpyOyiWNgOU9ycvLlavf7+p+l3wJ66VU2tynWM5ELuiz7/PK6ya6Ni2MvzJ+m8
         QqtbuhLIltgyIDk3uKWPZnOdzVpdghwhJ7VG77w9WmJ6KNblG3KBr9seXf5NfRNXI3Bc
         kixPYtNI4TlPsQVU95hkeiH1+y072Dm9IeVds9Oi1FZk8usJeZptnTCmWPZdvVV8h83A
         CJeQdX3cRlsNw+bVee2pwqs97BUVifXEW7qpn1sh6Kh5sEz14gHI4kncVKaVuhsB0rFf
         pvxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687243; x=1797292043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cjrlFmTHCgp/q3PR09ChDr3RHX84LuKH56NnW1fDTEg=;
        b=tp30yXJfGMabVE53u3kAa13wWsxyjjgmH2p/8YXoq4KPItUwuxNi7bkBb7vSMto0mm
         zklXMG/pHJsQOiLuVl5uL0TRKAvoc6p2AxYw+8SNFBP+gbBB4srtfbokUArNITLNf9/G
         gOLftqrsHoXa0Of/3GUOP5hDEy2fIu2TH3gB42Ftu7jEONjZlr3VRleSSB1ppbMLtLfm
         059KXEBezruIlTjzlXl0lQasK+ib2nt9f1VuDBf1zX69zlqOyssl7L0kSF6E/ULvXI9B
         4qb5Cmpz6oqGLXJcVA3Tsqpawy1+FUul0FFV07nvGG0WuGbhkpqRrhoR4KC9PwSaQHlQ
         zUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687243; x=1797292043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjrlFmTHCgp/q3PR09ChDr3RHX84LuKH56NnW1fDTEg=;
        b=p+salMhv8e1Z2tgSRCGytMnbjBmQkbFZmRSC36YXV+8+EcJJeqS2KxfunklWCDRtYq
         6hsTQgCAO8QKQkHNiF5F+NQPW6mG0gHvRSX/Y3hrUCVErYQzdCQcA5U/Mooc1RZpUP7E
         bGLxhSBd5t/OIA6bempnkksrLbJbnziiMPB5pLlVEhN7lDHdl021/iF538vH/fgxg7lH
         ALcJQpw4EnbSSAe9xyfAelnaVKBXfcn+CDbG7uEH1hO+G19IAUPn/BocWwxeG/M4hEXo
         ZjXsP9g6wSlj/OufdNe54wTdDS+2iTntcdY9GU+rKvhLG4AuxsN3Vkch3PF6O4qfEKjI
         MMAw==
X-Forwarded-Encrypted: i=1; AL+hErFxsv/N2C3ffwf0aIHQBPT4JrjJ2wUZyvLDMG8WVojxiTYDXOo+rQSMVngYQcWsGvgPsjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHitICrCnwjM5F9d/YfPHIKj7PL3jb48P2rNF6U8PB0kDUvlu6i
	Jqb7kEAqy49SV9YeMZsUAY5uPYRvazQRVc7OBavvf0O5iR/4wiJrmPj+la+nIh3tT0md+v1D50L
	MRZH+MHHxUPAuyGU70i3XDd2rTWEW6p4=
X-Gm-Gg: AZFdTZfDO8DaAlsquGDIfop29TJ66RKhuQgy4nXl0hMMfuAn+TVULSYXxpwAS3T25cW
	cJRIcSyj+ruWWcK35O4SeKeieYQqbfFVQIYbI4+clRs/NzrsOalamBHpS+T2LLFA92Y7uM/KRRh
	dpgzKi2eVaZz6oHP6VVy3rqLCjCUurRpMEyMmSS3RR6YEetrFfCzz4p7BDUe8jc/XaNWlw9dGxK
	ELSNNRBp0xfUwPyGAvvXGG+OBP8TKIQls5ZqSqliZPFaSv6bDBp00/yhtFTbn9lV35PRqBQ/T7e
	o0XUcBSUg/3LZe+y84VIxkvPWcHqXOtNmoUrTIfn3h+q3gm4NuRSvzbTAiJs8RjNrF1rPN4rkUC
	2pF+75/zqyqnUbKZnf90VR5C3OFjHq3aHRO15sbHrifZwYoHZKj3t4FgWGpUoxj+jBYJawf7/GF
	91YJgwi1hqOhnOf0zDi5qtAnsxaASa9KFxSg==
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id
 ffacd0b85a97d-4d1eae45707mr23109519f8f.49.1796687243261; Mon, 07 Dec 2026
 15:47:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk> <DNCMZ4YPRCWV.2E8INKUST1PV8@gmail.com>
In-Reply-To: <DNCMZ4YPRCWV.2E8INKUST1PV8@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:47:11 -0800
X-Gm-Features: Aa3M54py9z_bGRruuzfnhJd6HNvYgeStfNZTMOYqlD1hnjw3tmsGxrEo41nC--g
Message-ID: <CAEf4BzZFeocBNcXu21GjbVKGiLfN_DO8UmJxPKN61=ck19qYKw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 0/6] Improvements to access module BTF with bpf_token
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:55=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon Nov 30, 2026 at 11:56 AM UTC, Toke H=C3=B8iland-J=C3=B8rgensen wro=
te:
> > This series helps seamlessly run an application inside a user namespace
> > with a bpf_token delegation. The need for these changes was discussed a=
t
> > my talk at this yeas's LPC:
> >
> > https://lpc.events/event/20/contributions/2441/
> >
> > The problem the series aims to fix is one we discovered while developin=
g
> > the bpf-rbacd application discussed in the talk: when delegating
> > permissions with a bpf_token, a libbpf-based tracing application works
> > seamlessly when it is attaching an fentry program to a function that is
> > in vmlinux, but fails if it tries to attach the same program to a
> > function that's defined in a module. There are two reasons for this:
> >
> > (1) When trying to find the BTF ID to attach to in the module, libbpf
> >     uses the BPF_BTF_GET_NEXT_ID command for the bpf() syscall, which
> >     requires global CAP_SYS_ADMIN.
> >
> > (2) Even with the issue above fixed, libbpf does not have the token
> >     available at the time it does the BTF iteration.
> >
> > The first patch relaxes the kernel's permission check to make it
> > possible to iterate BTF objects with bpf_token permissions, fixing
> > issue (1) above.
> >
> > Patches 2-4 changes libbpf's behaviour around accessing tokens so that
> > token loading is done on object creation instead of on load, and passes
> > in the token when iterating BTF objects in the kernel, fixing issue (2)
> > above.
>
> my bots found few bugs, but overall the series look good to me
> and the bugs can be fixed in the follow ups.
>
> Andrii,
> please take a look.
> This is something we discussed for quite some time.

yep, left some comments, but overall I agree with the direction. I
think we should also look into adding "GET_INFO_BY_ID", with just a
(safe) subset of information returned without going through ID -> FD
-> GET_INFO_BY_FD dance. This will make bpftool show commands less
privileged and useful from inside containers, etc.

>
> > The change in patch 4 temporarily breaks the token selftests because it
> > relies on the old behaviour. Patch 5 updates the selftests to fix this
> > up. Finally, patch 6 adds a new test that checks that we can attach
> > fentry programs to module functions inside a user namespace, which was
> > the original issue resolved by this series.
>
> it's fine.
