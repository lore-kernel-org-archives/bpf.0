Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270450;
	b=M3p6ekdK77q/v4VWwyHDYHU4MhPvQqY+ZmBc50yk/+gEHig6Qds5LmhQCF9BfVEFDYhv
	 7IRruyODz1iNmAQ+M8Wr5XqPo+dCELntCTAOJuyYMQKHB+D0Vc+tckEx7/PLTeDU0UoS0
	 SG71jkek51P7rawayCIUczdm1R02YlAQAtOQnA/i7p9kTz/gj0zUcxlYLVFP30EHcW2hf
	 miVn37Qp4cXNUTLZEndeDt8lEMuXDP94aiS7DjfjbOqdThD11GcrBUFUcss0EuKBJ1lFH
	 i68KsBfVRFhmbYI3DmyUmAOx7UyM75C2Bx1V5ZvjbbRZrE7e1t878nUuuLdGrw/UAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
	b=sKxSS8j8+k1LqCOxsYJi7DB8cITPyKIeHQ/8RjT1ZppLKyhREHx8t9I5WdwE2jPC8v1u
	 2smwnpIoJpA7h+4JWIVSBGRCAYiTDPjEO9Rl8zQn9ZAGv45O6i/PAeb02ZlYjNdjSTr/Z
	 9jJ7x0rBNFr1L+TPPrE+hVpHzuNTMlTDO96prQYgcUUaYQN/TZbzYwbrA1V14D5Sc+ewb
	 63Tr6LCQqbwXiq47x9J7SUHv2NcA94F+GPg7ILTQKmJSDauMTicoDyPSt/cRm9w8TVqzg
	 1F6/aWdeycI7xWntgUI6numBUcZrQ3TtftkpKjV67NEOhaePtahzZJH5ZNnq3z6xE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RqkEfZY;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B25A606A326
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 17:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B25A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RqkEfZY
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso23487645ad.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 09:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270450; x=1797875250; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
        b=0RqkEfZYMYjmkyBrby6D9K4gHj/4KY0Lo3tmGtkUbH3soMNnHkQ79KOPYbZFO+yFxe
         Ue8JhwmQLfsPsjIF6PDywluC450lAfJ8nyMTvbPYzff8gipcwsOBTYmz2IOS0jWKVIZv
         M38fJN+lQy4Qxoev4DjDvpBxNIghnU1I0tHuo0MDSa1ErS1tGHJLsKTkuVMwSwohFT4O
         h4uETZDIrHwzV7DkK9kTP98fx1Uy5szfPNdpjKn4/G0cCpN2+mdHMbpm83G0aathQkEy
         Uwv2/LAgBottjzfBCuC5za2kPmEN46TrCBCzw3u1Q2gFsewy1bgOCDgFtZp6iyexdVfQ
         amPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270450; x=1797875250;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
        b=qt18z6/CfWtmyx5h2tTlAolFYtxYE2ygVVYXKcxxxiSaH47r1qZ7ONIF8YzeUWBEZz
         DWTQrajlZfePQNhmkUPKlqWvYKUppYZDMXQkMge4hyS4/Z1e+F3Tum5B1jejKZp74A6J
         gpv/+CBjblBxnP70Y/vvKMVe9awRZQUxa68bteCC/G9MEKWh8Kdm8cJ0TfxVwYv92Y22
         CPNcoBjll31SiZmVvoC7iMSfwXlzfvvmhNpD1k43vyIz04DA7xPPq0rgTBJs2SDF0dcd
         WzXzjBw3MlO7THpLME3W3yfUFGV4rCwBQfCWslDrO6mz+YLqCR3fY3K2wOkO8W0rxluN
         ONKA==
X-Forwarded-Encrypted: i=1; AL+hErGOb1mZYtC7vJnU1mIJ3bLW/2Sb1yVJMhr2L7QQGFYPWmAaM1PkCQhRzjclGZT+b0vB/sU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vh2ZoFhaj6p0Z9TsQ6Te9sdWiSCXBkd2dF2apNLN5iiJtlEvx
	LOPJs2MMRRD6pmsNTvDyqUhuPJALvYGeW/xFqgzG+IYxtoolzqDmacUsEen/l9OX
X-Gm-Gg: AZFdTZee141ibYlhUAkGUgJ1LY6KygQ5oPj/lANSfqH5cAHumHlXrFvRgD08ih0jRtA
	ZKbhb7upkl9mGFwwaLLeaqRPfqODVUIAi4CP3OFbSAa04lrhpqXEWs/IXtND0vIsvxkFrYHw49K
	CCoau5hYuR0QmLVpDPNQXZDh96z97YA2I4rUXRKShA8n81BmJH31UU+E4xwBNGOqR67PTTltdrk
	LgksB3tq52dpJG2+I/MtDrU+VUzbYZPfcDTlRQgFOTVGeuij/RXbM0cQxiEstTbhEEBdigSpwgS
	CzUK8OM9qm6nUT/VrGT2Tu+ZdU30WARN4A77JW1690C8tIefnMcGEjshvY0kXo9WKcbdjFPkTi8
	VzogZIJjSD2dGrYOFJpr7pkGcfsoatkvOB/g1F8My9QvYi/bB94xxQ77ZyVWp7sPn6zoy5YEPeq
	wcl6aRWIDrNNjdTjgsnpxJuvmb9cAg9N7h3gXvcQPPp3wCKGghegQjb9KWXFeMsVso81gMm1OZJ
	jh3rbZCa3S+FGPBS7uMA4Jj42ZQPNd7wJKF6T85l+R3kBikAtYYc6Iztrnb4R02CHp/ZLdZm5Zg
	ejcs2c0P/oleVa1N6D4eikhSSawPG2j7iYSNUOsNUDkE4RPLwk/VQSuXrA==
X-Received: by 2002:a17:902:fd8f:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f4a92b13b3mr59652515ad.18.1797270449669;
        Mon, 14 Dec 2026 09:47:29 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm50059745ad.64.2026.12.14.09.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:47:29 -0800 (PST)
Message-ID: <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>
Subject: Re: [REGRESSION] bpf: SCEV loop widening rejects packet access
 through pkt_ptr + loop counter
From: Eduard Zingerman <eddyz87@gmail.com>
To: =?ISO-8859-1?Q?Aur=E9lien?= Deroide <aurelien.deroide@exoscale.ch>, 
	bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>
Cc: regressions@lists.linux.dev, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>
Date: Mon, 14 Dec 2026 10:47:27 -0700
In-Reply-To: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
References: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 11:00 +0100, Aur=C3=A9lien Deroide wrote:
> Hi,
>=20
> Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
> happens when a loop adds its counter to a packet pointer that was
> checked against data_end before the loop. This is the shape of the
> memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
> programs, so copies within a packet using these fail to load:
>=20
>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>   R4 min value is outside of the allowed memory range
>=20
> We hit this in CI, where we load an XDP program written in Rust with
> aya, as root, on upstream kernels. The program loads on v7.3, and
> is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
> on bpf-next.
>=20
> Minimal reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
> =3D *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:
>=20
>   0: r2 =3D *(u32 *)(r1 + 0)       ; xdp->data
>   1: r3 =3D *(u32 *)(r1 + 4)       ; xdp->data_end
>   2: r4 =3D r2
>   3: r4 +=3D 76
>   4: if r4 > r3 goto 16          ; 76 bytes are in the packet
>   5: r1 =3D r2                     ; dst =3D pkt + 0
>   6: r2 +=3D 70                    ; src =3D pkt + 70
>   7: r3 =3D 0                      ; i =3D 0
>   8: r4 =3D r2                     ; loop head
>   9: r4 +=3D r3                    ; src + i
>  10: r5 =3D *(u8 *)(r4 + 0)        ; reads pkt[70..75]
>  11: r4 =3D r1
>  12: r4 +=3D r3                    ; dst + i
>  13: *(u8 *)(r4 + 0) =3D r5        ; writes pkt[0..5]
>  14: r3 +=3D 1
>  15: if r3 < 6 goto 8
>  16: r0 =3D 0
>  17: exit
>=20
> Every access is within the 76 bytes checked at insn 4. The same
> program is below as a selftest for verifier_scev.c.
>=20
> As a control program, the same 6-byte copy written with incrementing
> pointers instead of a counter added to them still loads on v7.4-rc6.
> Insns 0-7 are the same as above, except that insn 4 jumps to the end of
> this shorter program:
>=20
>   8: r5 =3D *(u8 *)(r2 + 0)        ; loop head
>   9: *(u8 *)(r1 + 0) =3D r5
>  10: r2 +=3D 1                     ; src++
>  11: r1 +=3D 1                     ; dst++
>  12: r3 +=3D 1
>  13: if r3 < 6 goto 8
>=20
> This loop is widened too, but the widened registers are the packet
> pointers themselves, and they keep their range. With log_level 2:
>=20
>   loop header at 8, widening r2 to 70..75 step 1
>   8: ... R2=3Dpkt(id=3D2,r=3D76,smin=3Dumin=3Dsmin32=3Dumin32=3D70,smax=
=3Dumax=3Dsmax32=3Dumax32=3D75,...)
>=20
> r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
> r=3D76 instead of r=3D0. What breaks is a widened scalar added to a packe=
t
> pointer that does not change in the loop.

Bacporting [1] to the `bpf` branch helps.
Alexei, how would you like to handle this?

[1] 45d59681f3cc ("bpf: Keep the range of a packet pointer when a number >=
=3D 0 is added")
    https://patch.msgid.link/20261103234104.208239-2-alexei.starovoitov@gma=
il.com
