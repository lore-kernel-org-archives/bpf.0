Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500089;
	b=03xeqV5UWHb6OS2JkPPsnUBnH5hDV7to5548zcmbaRRFFTAiUpNMcG/ed+MrILh4tATw
	 rSDJCBeDg6pofFEvPvu5lRNMMX9V6Q2PdClv+wMxAMkcoQdfZ3KQkjjt5WeLJQldKcsLE
	 t9QD6PCUHTkAEkcr9FtUvmB5zBBb96ZdBamH0OgIctNWU2C1cCLRQnr5gH9VucTn+ClVs
	 eHc7HGqk1ts7k44FC2REJtYmE1ZCiBFJdqb6ZW6duHUkqu3L2XW/RgiRnfXzqos8fD1Ex
	 GCDxDcj5B+Zkg/lWF98GWcrdCRCFfTDVBfBDq3kkzLYtosLcHEIP4r90vpY46cboEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500089;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	b=ipa7JYDoI9pJgGSwvnIXKMDbPaHpt4P9lEgcqVftbI3IaRWUnFpNMtRERsPi296Ccl89
	 wcvwgYPtmVG8bB5Eu4JTomZc9EkKnCyD/NAnlcHO7z7rpCBg8RSA/rSuCt7xx8SxNxl6h
	 KITYc0Mc97lfEzWe5DtyUWs67XTIOF7NgouVKKaH0ipFH/O3DzbgvYMtrovxhCiE03HzG
	 0+yN5f6ZhHKFLG/eZElowq25oEtJBZWUoCNd0tXRAMsalXOvSxAP0KwFCguBkjWQV8Fuj
	 wgULGrvLI1DZa2KlKkqw7Z8tdwE36Vk4Gq2NP+PNEoP53zFeEMJ60Df51kQHzN0dSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9F5606A32E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA981F01568
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500089;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d5h++ekvkmEADsoFlOgM1wMSFwynMr+/9uWdsHWe2nCUrSzJH1fthVlvWBEvj4ei+
	 TjPkG0qocRkel4HShBJFxYAMWcSHCbZ7S+xGUzWRU8NM5+/223JU8ujvrCos4ilgBj
	 Gd63aUhi/A8ICxEuEoZiD4gZ+i56zkaR7AtiAeVWQU1nnKJZEGc1BnpZo041HfVDz0
	 WiZTtJ5tsGzHhcpUx5qF8lymtGZMk+M787QjTEfeU9d+xWWCd9TYOmXC0GlG1zBZXS
	 YbJTQ4WsO2oQjwV959IeDHD2w8yzukMlNEFCAowdVDQv9ETlJs4GMNbCImUgU68Zdm
	 tQ3xoPYyMHaFA==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso812786a12.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:34:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAoKHKCyOjN8tCVx9F+M8cQ1kl5r7kXehYAB/a6aXlC3qyXQT6r5kR7H7Ay41kJcLM4pI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQkONtos3+3Q0My6McmolczR+qgFU8XJByiOcrWmO3oFZG+sap
	1vmmB8fgEhlIj2Zrb9AYoJmx0VGYmWKxcS95TVY6ITVhMkfMJoE7zf/NY0PwymuIfNZYciE5pdO
	qBRS4SBrChc/QZV3r7V1joj9nLIzjhAE=
X-Received: by 2002:a05:6402:5d3:b0:6b9:c43e:19df with SMTP id
 4fb4d7f45d1cf-6cb350a74e8mr760990a12.41.1797500088171; Thu, 17 Dec 2026
 01:34:48 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095106.468000-1-dongtai.guo@linux.dev> <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
In-Reply-To: <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:34:35 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
X-Gm-Features: Aa3M54riI7pKrDbS5gcCRGkvl8kfkM5zfDjh5l9cIoE3JJNobWVB8ZRSefRfBRs
Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions,
 large stack and arena support
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <dongtai.guo@linux.dev>, hengqi.chen@gmail.com, guodongtai@kylinos.cn, 
	bpf@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:06=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn=
> wrote:
>
> On 12/1/26 5:51 PM, George Guo wrote:
> > From: George Guo <guodongtai@kylinos.cn>
> >
> > This series adds the following features to the LoongArch BPF JIT:
> >
> >    - private stack
> >    - 2 KiB of stack for programs, the same as on x86-64 and arm64
> >    - exceptions (bpf_throw)
> >    - sign-extending loads from arena (BPF_PROBE_MEM32SX)
> >    - atomics on arena pointers (BPF_PROBE_ATOMIC)
> >
> > The series is based on 7.4-rc5 with the following patches applied:
> >
> >    1. My 1 fix patch:
> >       LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
> >       https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.=
guo@linux.dev/
> >
> >    2. Tiezhu's 1 optimization patch:
> >       LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
> >       https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiez=
hu@loongson.cn/
> >
> >    3. Tiezhu's 4 feature patches:
> >       LoongArch: BPF: Support instructions array, indirect jumps and ca=
lls
> >       https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiez=
hu@loongson.cn/
> >
> > "LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
> > stack stores beyond the signed 12-bit offset range use stptr.{w/d}.
>
> I tested this series on Loongson-3A6000, all related
> BPF selftests passed:
>
> $ sudo ./test_progs -t struct_ops_private_stack | tail -1
> Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_large_stack | tail -1
> Summary: 1/18 PASSED, 1 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t tailcalls | tail -1
> Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t exceptions | tail -1
> Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_ldsx | tail -1
> Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t arena_atomics | tail -1
> Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t libarena | tail -1
> Summary: 2/45 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t jit_insns | tail -1
> Summary: 2/52 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Applied, thanks.

Huacai

>
> Thanks,
> Tiezhu
>
>
