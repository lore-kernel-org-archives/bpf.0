Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499954;
	b=n8tm1eEEoVcjBjPKLOW55xlADkBN18cZvHBb1mpQU1c7m4GRIq+fxWtdCc41x9RWUMzh
	 x570m2oS7PjEZ4AA6lSqltAEHC+ri1o0EM22OzZkWT0ulvl+ENj8Ho8XQfSWaJvjuWGOU
	 kTanU62ca15+WFBanFXGihcAgoHLBgkjiKH6kcfYJK/rqfEqmNPemNLWDL+ruwH8BXCWt
	 9bMw9Z+BnPo7Iw6WxcgCDwlN3cQNo/+zfKKh4Cmf1dDXucVhle5fP2OWh2x5fa1nU3+00
	 HAZCk/noqp/aBYEHuVoatFOPX0IrXd3i6/txSlmogCT3Qisiqs7Ugc6AsxgDJunb1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499954;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U4dGninyDLdoc5+F60e05q55qJQJudh8yBXHmx+RYpE=;
	b=isnZn0JdWzy7W6uUv48DymsD+BVq4xXRiPaP17HgqcYDegCRt3q4I2CGvcIm3rrs4MCH
	 zvzoJRj+K6JSt5MAINC6l0XUdgZGf8O2OgKfuZz8wB0WTF93bfDyz93bFRwLaxuZi1hY/
	 w99lJAYB1yY1SF4+9ajNvRAAG5zN5JDmdKF/Xelgguh3FdnD2ox4RrDLQze0olPo/o1/8
	 Ikvnv7bP9kQE23mr8Lh5tiq4q/aGi9UeSapeHYnEATooraIMJRkPyzl+Ulh6CRxnd8aoO
	 n/W5IfDX0LXNgI+XDlNgd6v7pncHPatifvAGmKLV1pOkXng5fNXBf92RfCxQSk7EZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDM4X3F0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C38606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDM4X3F0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DCA1F01565
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499953;
	bh=U4dGninyDLdoc5+F60e05q55qJQJudh8yBXHmx+RYpE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TDM4X3F0mT3lvsPxuIy4SBlagO29eOgYWLpbmKFHPvpmUmHvmQ/ZuY0uqxvSWfu3s
	 f6dQTcfe9LpijK0g0MHmqm8z6F5xy8JOEQFII41LanDlwqRnPcswexg+fQMMl0kJp8
	 JIcSqnrSHL4Xa7aW1l+M/wlVm9b91gUZInHq2aowItE2W1rGIdlZ3uOF+u5UhMXBH4
	 PBpg+YNww4ZiIF5gBo7qN8S9fmL8FN+GVdu3sGHX1x/c5Ic7n1LEWXncwGLMAGM5pc
	 QU/506eWVcWXYa566crJ7gB1JFYTLJZjtj2LBn4UMfON32KGZtnEMeula5ZzbZp2FZ
	 NYwTPMj3VEsrg==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so483495a12.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:32:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFth6tawkM7mVdN5k3MzwjNT3nP3Imdb17oMNohIjRUpp9qhrT0RuDlu9AW5QsRM0PvJho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwmHpDahX7dgZRXXODbqPIUH5jiriK5d8iPHY9WEzWFfIXUCgD
	CyiByG6M1d5KBRiWSryrNIZJKkARjYzwZVWILVoQVJpasQOJCgXPD1DJ+cJk7MI5pGen3KWpZUs
	4s44oDkYvZuNKeSTmMmozpEMF+e3D1tQ=
X-Received: by 2002:a05:6402:254d:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6cb349b8505mr747716a12.7.1797499952246; Thu, 17 Dec 2026
 01:32:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118081201.10498-1-yangtiezhu@loongson.cn> <20261204071102.14309-1-dongtai.guo@linux.dev>
In-Reply-To: <20261204071102.14309-1-dongtai.guo@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:32:19 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5x+TR0f-eh3dL8R3CvbBjEiEAJ+LfBOXGd2ibiSScWbg@mail.gmail.com>
X-Gm-Features: Aa3M54paJK5qxQjm8R7yV8M8l3V3N_YUV3IIWjiO6iLoO9sDOh4riKKQMNp5_Gk
Message-ID: <CAAhV-H5x+TR0f-eh3dL8R3CvbBjEiEAJ+LfBOXGd2ibiSScWbg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
To: George Guo <dongtai.guo@linux.dev>
Cc: yangtiezhu@loongson.cn, hengqi.chen@gmail.com, loongarch@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Guo <guodongtai@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:11=E2=80=AFPM George Guo <dongtai.guo@linux.dev> w=
rote:
>
> On 2026/11/18 16:12, Tiezhu Yang wrote:
> > Optimize these loads by emitting ld.d for signed 12-bit offsets and
> > ldptr.d for 4-byte aligned signed 16-bit offsets, or falling back to
> > move_imm() + ldx.d when necessary.
>
> Tested on Loongson-3C6000, together with "LoongArch: BPF: Fix the offset
> of stptr.w and stptr.d stores". The jit_insns tests passed, including
> the ldst_offsets subtests:
>
>   $ sudo ./test_progs -t jit_insns,jit_insns_blinded
>   ...
>   #196/26  jit_insns/ldst_offsets:OK
>   ...
>   #196     jit_insns:OK
>   ...
>   #197/11  jit_insns_blinded/ldst_offsets:OK
>   ...
>   #197     jit_insns_blinded:OK
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Reviewed-by: George Guo <guodongtai@kylinos.cn>
> Tested-by: George Guo <guodongtai@kylinos.cn>
Applied, thanks.

Huacai

>
> Thanks,
> George
