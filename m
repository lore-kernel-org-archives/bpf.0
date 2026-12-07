Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796613149;
	b=1VdVtcpeGNJETqUR2S5waCn5pSbSiEJ0xdZTNAwiFz12Me0ZC2vFmdQoidxMW3fvY7Om
	 8F6Y8PLwXYOts2l9EoOL+p2x7idZt9Tb55GZMGc540RGRuB4YGWBsxfWIDSbmJBgS5oNg
	 SPFvVCSdlg6bwoWMFiCJh6QzHnP4hBwDRZV0AlAOvVvP9xdAyr52oB8HdnrgBcQ4BsPZ3
	 yuwxy8T4fjPhc1YJWXzgGhNaKiq2+ptKHmVR20UbN/CFnnQ3Tg7xMZ8eJ5oBZXOHWOg+1
	 JO/kPlrnWiEdv57Yns5X699DQub7NhNzYhbiQBtByZQ05XfaIBqLTNu+XMTXJWNMnvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vM2oyf/HM5KVf4ua9KnTrOU+Mcn0Jl3QF3kIbrDFapI=;
	b=THB6LtlY5Yf60AFqU/XJX19nHOLm2OOJPZJIdlhUAHL3B4hKVb7IAT/m5kWac5k5DiOc
	 tG/8vPbjadUwT9Xx3sHrxNfF24jDLW/IpsVh5/IifOv+r1JQctBblO4tpWp/1D5aq8Bv4
	 7bCXerQzwSqDaOJ13jqpQPF/qDBtXl+BO0uAbdmMqnjoJbvNvKXdncGQh7kXhMDqKBUnd
	 0FbPDhLCxd2G2pUIo2U5/CO4U8vBHFZKE/VySu8dywUeHd+r0fh3oZujYJNDi585vXvWu
	 lHX0lZIl7izhfhK1tkZnEpOj2Xu72FfRawAmZUsDM9aJ8t2rLWB4DKSmJgDQFxjUS/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcfesTtf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C85606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcfesTtf
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df3fcd6dso21591996d6.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796613148; cv=none;
        d=google.com; s=arc-20260327;
        b=EWYxuzj/sv34TdFXicbH1aSGOVYMuVM6yiakhagNypoe4FwH1R8MumXKBhCcRWxyeV
         X40smc/nUClgXcHd3a/77HUgWew9c29pBoJojRlcuXiPjMCkB8gecVMrsHmPF8pr6a58
         aRSlmFqgITpDfObk/X0QTHJXzrciD4A5sA7hFbqu2bBYWpZQLne1jf1bGX1wWifbIDnT
         sSluDd6+dUSvYxrh52flXgik4/XeaLc05l357/DiYckzVQ8eMf1pOJ+ch9ADbuAoEFor
         q/XZLwPTriOWZIREei15xPWEr5PesbOiM0TwYG15xO9SkaOdclJivG517rjXcgZePMnF
         FQZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vM2oyf/HM5KVf4ua9KnTrOU+Mcn0Jl3QF3kIbrDFapI=;
        fh=VpX4NPi+SaZWXK8ok0g162m48MCR4wOLZL9Mi9CZTmc=;
        b=NBBWc9DXo/CC0qTll1lT3kf7A8HlWLqY40V1srH8FTlXXr9ZMq1K2uvyyzkYKiG4G4
         r2GyOjRtrwdhgsAoBQARdNJwbJarxM6G2FueKmwAPAr+NTj1YZm6qUFrpghCORXbrf+D
         MxT69XgAl+dXvI/hde76H7D1psq2N82aml/0A4cI9mNSecgxkIY05Aw8Jp33t5NvRp+h
         qStrFj3YHY8dzBf/56QprTy/sBnj2P7HLfN4axQoqIVUSg2pp1cD1jeKLtwUW4XcPBhC
         OpadmRUmp2XCn/uBJLeTt+U+8sAWeqEDjgJ4vhN46hJdMV6HcW3AfzhHK2cIGmI9sGTZ
         D8GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613148; x=1797217948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vM2oyf/HM5KVf4ua9KnTrOU+Mcn0Jl3QF3kIbrDFapI=;
        b=HcfesTtf4nJs9/IRD7vLT63L1RCr69/F0gX2Jl6zTyvF4yHQ2/yhUuDml5l+0F2Y1b
         w+3OXZg+KDjDi7Yb7ux/Hc8Ak7qtvyU2lxlp8a886caHAFdRZGBJn8nb20zb/nb/KI/V
         CvMLsvpJzLdtm7ThMj0sdwoWdFxfiVlAWcQbDSy2k0hkoSIhxjvCi8IkFTYnKf08Hs2a
         IWKzKCmU3MluSS/ii8kKENjfUIeAB1t+6rhECHNrsD7ZGTHY+NV4aHc7AnBTy8gpsFM0
         4TNtuRPJMuzTEYS6PW9jmTRC6MAADXgTMf/eKLXyaKsqih4LAM2DXv98P7BkuNnmOCfv
         m80g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613148; x=1797217948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vM2oyf/HM5KVf4ua9KnTrOU+Mcn0Jl3QF3kIbrDFapI=;
        b=I1LCWfWOPPJ2GE8Ohgh/XTwnJ2ld3XuoIxde5nSuVs/YMG8enOj9XV8iBgh5ouAM8b
         buH50kYjCcdH3GYEwALiNVGK+SGeG3QMsI0jQPQkiKERkkZ1uNTlpAmA83qgCJ5M2FuM
         rh4wAUjlbAzFjLSw8c4drDC+VUPfJELCPXjeUEwFEY5aaUnYIrhW87boahlkbFHWuUy3
         nxqu3eMXLFGim+v1k8HZxkM/B9XT6ZErmrH1chTDietyLgXMs+B4BCRRdICqss6d+l/H
         JNgAI0Feyi0JSKbzklLCv66NaewzOo5yn81ku2CML+ozKbOe1FcwJMfcyQkGRM66NbxM
         XlVA==
X-Forwarded-Encrypted: i=1; AL+hErGpZdwNEZU0rKa9sCa7ZVeqnGg6g6zddLYEq1hkZv1QmpNTGKIpQTMz3tBrrt9sEjz0qPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYHevzPPV7xOD9WRdeAGUfFLQ1iYYt6CtulA9WCXulQbXbkzIy
	HkzdFUb1z/8yentoYGtrYclYhrjLcItJ5LZD1MLmCW8TFSDSqPLkXKYGHvsnyCuMTdiOTT2FABA
	4en5zhoUz+g4FPsj4DcNlTP9Q5+8rzoc=
X-Gm-Gg: AZFdTZd92RDhhVgCY0CAYlOtDtuzIGI4dYubMkSgsVV8l+McwL/Si/sPMl+fckxIOTE
	pr3sDehbhw9HbD+5ORcuuVxFsEIJ/+vAVB5O2kh1y71q5pgpBYu4X6Nfp6KLGQP1y4kZEvhqt3m
	EwyBXZQWoBu2adoORb9r/pV/M1GvGYlim7xbtAW1ip8//JsKQjDbLENkXlubgs9ibw8TIYuHtkm
	BbST88hElvAQp4dI1/+hLtpsdTBW/CNpIw4/Db3ikzczYEeY65RB0x6rFBya+bPrOBrLSvs8KDc
	UJrA4QU2faEMCGnsFtD+48OgmgsbntsxRSRH0xDEMdgx4FaKS4uwaxb9/6mdPw7fcdSBPm8tMbC
	1QPg+zxWNrVcwLKJX63IdFZc1UIgAzAbWVD2iuQ==
X-Received: by 2002:a05:6214:2f02:b0:921:69ec:ebb1 with SMTP id
 6a1803df08f44-921e244c6a8mr131612296d6.12.1796613148475; Sun, 06 Dec 2026
 19:12:28 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKW5h4XXTMXkOodpj+DTfo_R89mNh5wdBh=CgiMff=guOp=Dsw@mail.gmail.com>
 <2026120712-erratic-refresh-3357@gregkh>
In-Reply-To: <2026120712-erratic-refresh-3357@gregkh>
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Mon, 7 Dec 2026 11:12:17 +0800
X-Gm-Features: Aa3M54qjaJEAzM2E-9o7TzEinpJfXhrHXq9iI6t5e9KDQlXEvHVUHaEyWB1s2EE
Message-ID: <CAKW5h4VB69ZxsjkA-fE_-0bG9QozZyYPFMTdtzkBc=EfP9JmOg@mail.gmail.com>
Subject: Re: tun: release the BPF program reference when attachment fails
To: Greg KH <gregkh@linuxfoundation.org>
Cc: security@kernel.org, willemdebruijn.kernel@gmail.com, jasowangio@gmail.com, 
	bpf@vger.kernel.org, liuy40307@gmail.com, yigejiang86@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, I will!

Best regards,
Xuanzhe Yu


On Mon, Dec 7, 2026 at 11:04=E2=80=AFAM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Mon, Dec 07, 2026 at 10:36:19AM +0800, gaergga treha wrote:
> > Hello,
> >
> >     We found a refcount leak in Linux 7.3.4.
> >     The root case it that `tun_set_ebpf()`(drivers/net/tun.c) does not
> > `bpf_prog_put()` when `__tun_set_ebpf()` fails to allocate `struct
> > tun_prog` (-ENOMEM).
> >     We provide a `fix.patch`.
>
> As that can only happen if you are out of memory (i.e. not a
> user-controlled issue), this is just a normal bugfix.  Please send this
> patch in the proper format upstream in public to get it merged that way,
> it's not a security issue.
>
> thanks,
>
> greg k-h
