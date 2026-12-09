Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842868;
	b=KVsvwKdJokvDtN2B+GhlNI0OHH+c3W6OJb9PkrpFmdx4IIsWDplQqEf9gNKIPOyo8F1Z
	 WAEX1r9LG6cP1cpJHljSdwM7WP1SUWdQaBseoE6X5t78wShQcSRt8WZNR3pogBfiUtvmD
	 gOy676iHw+RG2UPwQxF1TVfQqBZ4HmnfIDVwestAcp/dVcF9sYCsvx3f+XS1a+TiqR6LI
	 crOneW6UufJR/HHOO0HGEPDDNMlLgXoEU5/M2NK8U1Hg6rjpazelg57pIvHgytQwyFpok
	 /lU5h1hvpnTrAIdTrZeqP//JqBtFZhQ7xFAGBL3IQq1JXwqlH4BgeaAIeXVzcqviXEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=r4WL4i66D2ezVbXmyE9kWsCWlykovm6Tb5Z5gZfLlQ0=;
	b=1OMkrEN69SySnpQNaHqrc+HjwAU0UOtMnH8D9MmiGuuXSmlcHyHoJk77NpGZDQZrOLgw
	 aoRFhxL3+mZjegdtVDiXcDPAldIT4mQLgfq84fOF8hqCfddTBZfUNNuLrh8HE4LZIFNWz
	 FK+t7DxOudMCuZd3SlzBWXOZDd0YGhot1pBy66fXkUvAL8tbxpjbD4PjozPwBPNlT1hid
	 b4crzwfmGZyyYPsLQIickg7sTjO2iLcSDzNQ4/OgZUbwqf6uIZt60nuS5/HfhnDFIyJgg
	 v/yVg7e8QpgKKMwBDeHAbPcMRi+El/cjzJZDzcqV38sZhFv76GIKjTF7U8AF0bMbA2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=dX7OUuRm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91C4606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=dX7OUuRm
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso1718655eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 11:01:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842867; cv=none;
        d=google.com; s=arc-20260327;
        b=nMZ9IfFl9JGx7mjZ9Fa/KSHzFJEAkPyghtxZHUc73QM/XwOF4RR8AcVde8usOrFwNt
         cbqeS5ojbJhyXtyDf1H1McdjnwRRQxX4pTjAE0E2rjOl2jlr2hg0xT4uwHhlN31v+375
         mpwsGSeLgPOrRXeOvGFOS4gG1Zhd5LEtp5us0Cb29FbmAypoASxTKHo6qZprDwARmdbD
         BqbBazDMBolUf2fpn9xrm6GFj6xmRvr4fSGwqEguTeVVAGevTiItjv0uRAAukw1/fKEK
         b/B8rBQ8GD2AOofsCYNwz8XuByRH85xxsgInI5lie3PYYbJOV2d6bdstevtShIzHeQSz
         VtDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r4WL4i66D2ezVbXmyE9kWsCWlykovm6Tb5Z5gZfLlQ0=;
        fh=nA4GeJLaAa/c5TDyeAsJdKyQTipIqGftkpGkjru1Klo=;
        b=dWfRoqgF4YwVKNN0OoPbDRe+eJvIo7RGXfZOARcNPSbrjOfPHxCNzgb6hIfebQlQOw
         v/G4RC9g2HlEpGWSqkfJr32jlXc3vLnwlbyre9E6c7VGwWRUup07KU4/t84qy3Hva108
         V745ebHpjTyoeFFqPTGIsTeHSt57qFA9sw1PkVMkfrkXNfK6fVUJ8SiYC86m9DNGQu+m
         xcV3qW52b72rePpP0fFgexV8JwuWkvjWzlew1nEEaejfin33wVoVj2glunkST34/mSBa
         8rQinNMNlayICmcjfFvL494KDrPKPJuc5I10GsxlmRlXHs1avpibAXBxayiD69mqLjuM
         JMog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1796842867; x=1797447667; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4WL4i66D2ezVbXmyE9kWsCWlykovm6Tb5Z5gZfLlQ0=;
        b=dX7OUuRmmStkeoNvMC5QEMou2kYDk2DHS+vy5dXtVeIuQC3mbjePtRYEInJTQNP8X9
         3v/LTsW7NnlrX4wLsOuWPGCU3kM3a4AxpzLQM0e2RIcCU7BY+jecSlB5GAm4xm5G2SRv
         9pVFsCSREkuMGY3FmxKPY+qwNLSCb8T4YTrB69ACjXtpJEl5+F6PceOfSWwUvG/5zGnU
         yXFEadLCt6xVp7LWt/g79gVITLormg3B1lav1+X9UXMiLVoouHoiH0U6JlCjXzv2WsTQ
         s7NLBH6+e2fDluYsL917GR+QFWPLUq25V2Z6EatnikQO3X/qsiuRIoVf0sfz/orHhq7y
         ncEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842867; x=1797447667;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r4WL4i66D2ezVbXmyE9kWsCWlykovm6Tb5Z5gZfLlQ0=;
        b=IKcSkKWhox37bq1qAaAQMyewO8Tzc1eDbVpNFyx+EBL+TgIqdU2CTzXRPNMlJuejsu
         3oHE2gopL0GRuKddqg9Nc3lyYiTU8QGclJRZbmmhNTiiLODvrYFl31naxIaFFKEGrnhA
         v5Nl1RemJO1mX7EEn31V1djhBOIV5VwelQS+uqAqsJhdvN97+jJfDj7GRIo+xLyFjF6G
         43cfC9F6fBCz2MtyUDMhhR+7yxIjS6LD4vscgnZa5SRVbU+eIB0pHo8Wph/2X4T/eIlF
         Oz5A2Wl1VyLHJKshi4iMzhkVgVmT1qj7a9ug+RobLJIMdIzDpGCtORWgqHGVN84P9lPf
         62DA==
X-Gm-Message-State: AB4q+uGXjiSmv/ABakztfT70rj7DVQguxfDYA5juqwDM/DdYkWh+21HZ
	+QdIV81/vdj9oOxyvRW9E2PC9/AEOo5mChcXqrlB5EEAtnwFvMgckZDFeAtdOQOgVIn3xqQnW0C
	aTDmcEnPDHpuF/ORv1cGerMafiJM+nE0HTCVohQPVhA==
X-Gm-Gg: AZFdTZcUJUlVSYR44dJ3N7lp3nhD/H9RfKOxCjiSyXiyhaFnqQVQlbRMs36oIG5kylI
	iiAv+fGKXOpNBjCvf+lZGhLDqbnI8QGacdHAsRJO3Se2gFLpO3PpLOHAFUiD1cwtkBfm+S4DZt2
	j5yUnlhwICWoSNRkIKu7VCmO6dZMyQBnwXktCXM+ycjdGtwGxnKnDpdI66LrPIpcb56eqno8+6m
	pjZouiAqOy0rQFElBYzvoOwQlGgHyiAhYMn5MujEMgf0iqUxXLNmXi3v8aah+HBWisRM+MHrPhg
	04frim6zKXOn5yIYyCX9fZDAkpiFafq1jSBSFitJeWSPbFm5SNt6DK594OMRbGBLpdLGgu2+giV
	QdRziyo44zCT+3a+goQwv8no8bt6YiB9UMhl5NSa7HxZet+rEA9C5newoUnCKBImLqsNFHnICR1
	5D7LDr/fRHioBzAC9aspXDBQs/HHM3JwrNsfpLqMw2MQ5OK/3jlNourbsRT7IEPN8S/IwVca4aF
	736BP9BrzukBeOxfyzZaF/NVtfN7fdUWtAklfj+nj+d6g5S8rGfRWI1nzBIY5WoOB5/ajaQSaKJ
	SLcMR9e4y/lAfHtCjY5g9JraB4WKp0IpiLWou/HSxudSMjxQCtv0qWJVFWxyMcxP9fcyj21Gl+M
	ScKbwwboagY8JD4VD5xP9
X-Received: by 2002:a05:7300:a59a:b0:386:c4bd:7ff0 with SMTP id
 5a478bee46e88-389bc54ff26mr4230175eec.13.1796842866671; Wed, 09 Dec 2026
 11:01:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com>
In-Reply-To: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com>
From: Langston Barrett <langston@galois.com>
Date: Wed, 9 Dec 2026 14:00:54 -0500
X-Gm-Features: Aa3M54r14oW0FjdaAE-p1LJd8ap0Ef0Ly8Zq_1YbYDmIuWVA56Dof2q_trFEcqA
Message-ID: <CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com>
Subject: Re: bpf: tail call in interpreter results in OOB stack write
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com
Cc: bpf@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000c9af9c0662381403"

--000000000000c9af9c0662381403
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Apologies for the malformed patch, here's an updated version that
addresses the feedback from Sashiko.

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM Langston Barrett <langston@galois.c=
om> wrote:
>
> Hi there -
>
> This bug was discovered by an LLM, but this email is written by a
> human. Following the security bug reporting guidelines, I'm treating
> this as public. I have a reproducer available upon request.
>
> Line numbers are relative to b83b037f934ea2bca81cc159e11e6814bb435ac7
> in torvalds/linux on GitHub.
>
> When an eBPF program performs a call, it must reserve sufficient stack
> space for the callee. For dynamic tail calls, the kernel can't know
> how much stack space is sufficient ahead of time. From fixups.c:
>
> > If we tail call into other programs, we cannot make any assumptions sin=
ce they can be replaced dynamically during runtime in the program array.
>
> Thus, at fixups.c:2272 in `bpf_do_misc_fixups`, the verifier
> conservatively sets `prog->aux->stack_depth =3D MAX_BPF_STACK`. However,
> at 2782, the stack depth is reset to `subprogs[0].stack_depth`, which
> may be smaller. This smaller size is used in
> `bpf_prog_select_interpreter` at core.c:2645. This becomes the size of
> an allocation made on the *kernel's own* stack to hold the eBPF stack,
> so a normal eBPF stack write becomes an OOB kernel stack write.
>
> Here's a snippet of the KASAN report:
>
> BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x150c/0x39f0
> Write of size 8 at addr [...] by task loader/35
>
> The repro requires loading eBPF programs, which generally only an
> administrator can do. However, if eBPF programs of the right shape are
> loaded and attached to a listening socket as a socket filter, I
> believe that the bug may be triggered remotely over the network. It
> requires CONFIG_BPF_SYSCALL=3Dy, CONFIG_BPF_JIT_ALWAYS_ON=3Dn, and
> net.core.bpf_jit_enable=3D0 to hit the interpreter path instead of the
> JIT.
>
> I've attached:
>
> - A snippet of a log from a run of the reproducer against
> 4df3737acb8f5e3a8728d9669edfa0f738f7c05c (after 7.4.0-rc5) in QEMU,
> full log available on request
> - A simplistic candidate patch
>
> It appears that this bug was introduced in v6.9-rc1 in
> 011832b97b311bb9e3c27945bc0d1089a14209c9.
>
> Please let me know if there's any additional information I can
> provide, or how I can improve my bug reports in the future. Thank you
> for your hard work as maintainers!
>
> - Langston

--000000000000c9af9c0662381403
Content-Type: application/octet-stream; name="tailcall-stack-depth.patch"
Content-Disposition: attachment; filename="tailcall-stack-depth.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxghssz30>
X-Attachment-Id: f_mxghssz30

RnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBMYW5nc3RvbiBCYXJyZXR0IDxsYW5nc3Rvbi5iYXJyZXR0QGdt
YWlsLmNvbT4KRGF0ZTogV2VkLCA5IERlYyAyMDI2IDE4OjM4OjA0ICswMDAwClN1YmplY3Q6IFtQ
QVRDSCB2Ml0gYnBmOiBQcmVzZXJ2ZSBpbnRlcnByZXRlciBzdGFjayBkZXB0aCBmb3IgdGFpbCBj
YWxscwoKVGhlIGludGVycHJldGVyIHJ1bnMgYSB0YWlsLWNhbGwgdGFyZ2V0IG9uIHRoZSBjYWxs
ZXIncyBzdGFjay4gVGhlCnZlcmlmaWVyIHJlc2VydmVzIE1BWF9CUEZfU1RBQ0sgZm9yIGEgdGFp
bCBjYWxsZXIsIGJ1dCBhIGxhdGVyIGFzc2lnbm1lbnQKb3ZlcndyaXRlcyB0aGF0LgoKS2VlcCB0
aGUgbGFyZ2VyIGRlcHRoIHdoZW4gZmluYWxpemluZyB0aGUgbWFpbiBwcm9ncmFtJ3Mgc3RhY2sg
ZGVwdGguCgpGaXhlczogMDExODMyYjk3YjMxICgiYnBmOiBJbnRyb2R1Y2UgbWF5X2dvdG8gaW5z
dHJ1Y3Rpb24iKQpTaWduZWQtb2ZmLWJ5OiBMYW5nc3RvbiBCYXJyZXR0IDxsYW5nc3Rvbi5iYXJy
ZXR0QGdtYWlsLmNvbT4KLS0tCiBrZXJuZWwvYnBmL2ZpeHVwcy5jIHwgMyArKy0KIDEgZmlsZSBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9rZXJu
ZWwvYnBmL2ZpeHVwcy5jIGIva2VybmVsL2JwZi9maXh1cHMuYwotLS0gYS9rZXJuZWwvYnBmL2Zp
eHVwcy5jCisrKyBiL2tlcm5lbC9icGYvZml4dXBzLmMKQEAgLTI3NjUsNyArMjc2NSw4IEBAIGlu
dCBicGZfZG9fbWlzY19maXh1cHMoc3RydWN0IGJwZl92ZXJpZmllcl9lbnYgKmVudikKIAkJaW5z
bisrOwogCX0KIAotCWVudi0+cHJvZy0+YXV4LT5zdGFja19kZXB0aCA9IHN1YnByb2dzWzBdLnN0
YWNrX2RlcHRoOworCWVudi0+cHJvZy0+YXV4LT5zdGFja19kZXB0aCA9IG1heF90KHUzMiwgZW52
LT5wcm9nLT5hdXgtPnN0YWNrX2RlcHRoLAorCQkJCQkgICAgc3VicHJvZ3NbMF0uc3RhY2tfZGVw
dGgpOwogCWZvciAoaSA9IDA7IGkgPCBlbnYtPnN1YnByb2dfY250OyBpKyspIHsKIAkJaW50IHN1
YnByb2dfc3RhcnQgPSBzdWJwcm9nc1tpXS5zdGFydDsKIAkJaW50IHN0YWNrX3Nsb3RzID0gc3Vi
cHJvZ3NbaV0uc3RhY2tfZXh0cmEgLyA4Owo=
--000000000000c9af9c0662381403--
