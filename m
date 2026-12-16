Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440991;
	b=KqTWdh0ynxwHsUO3JT5liK024+9CprzCUDsR+MBMJ1u5XUir/QuchxRuhfGe3cAZbHel
	 yRI/RLkF+TyX7VVCUhacYfWWk8v9Xh5nGABFiE8R6x31l0c0iMdB44WrazlqwaSEutYGK
	 WnYLP0QM9YYdY8fta2cGAr0NnMKJUUNmiOsIdH+aCeucN1VDgy/5g75g5xRyhqSQhezq9
	 pWKxlmrwrZ8yNlCYO17I4M1vcsOG0ORlz+JNRT9oMY34oUgIArikwgAJtxDXcJ0LmLbaH
	 PHOJx3qlJeDbHaPWR6nSATQyeNC6CkHD/YRqMC1hQL658B+aNFVaQXl6txcpmFcSBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
	b=zP574o6BJrJfz09Hrt6xY/l1QqmCZfLEdKfauA9PhTGpclyE/3EiiYjYwT1hiyGDP2jU
	 PNfsCoHYtmW2mhh6/KcIiFx9d0A25HOl1NJW+Ry8Cs88pVL8yfC+Dm5OfwiOOwL8elce6
	 xGTqMspIBWhHzYF0pTWEoJcEvuRvyMlabBfs4cmteWqNs0/l6u6DYerdxf59r0tElW5Pt
	 m166A0+gi8mFZT2qlLn1S4ym26nv6QkJp8Av7+38liVROuM8/FIu3h7qX/0Mad4snKz8J
	 l/jgml7nn/geGD96w1b0V1Ui6bgB3oCFWapmVXoroFne35pcEaAHiAtVX7zlvf7DoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4F8pgUG;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ACD606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88ACD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4F8pgUG
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2da166818so1211384137.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 09:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440989; x=1798045789; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
        b=F4F8pgUGRgc39dqfSx9aBc9Cl4HOZaXIK5ycggSzfHrYwUNUHI3nFtIRb8T/L8UBp8
         9j4xFUDQ08UcvU7EE/AnJi7IWvWGhYHSbeFH+Aix9N4Qm2K0k7oZkDNxwEn+CKGBoKFZ
         PUc9lQ79qeynYKUMy8HjVlHT9hDu2J4ZGeE0EIzUSuh7jX5AGA/jAkYjGvaUwXMQrtY5
         8aaZ8ewPE54PEyk8fuC0z8kToEpA64SHNLjb58JVYbp7cFlmJNA/XNjUFvfvLt+7nNmP
         q7oBMNoNU46+C0wwBDk1dgzF+WWm2E7WaXr1t3+/U6Sn1EzCxW1d7GEC5JQevFWB/gIs
         EIbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440989; x=1798045789;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
        b=Br7VUSzp+1eopiUgNr4cThe7w+yxKrAQ/c/f2LZYW4IE8l9zW0B34kqBYM397+znpF
         Zt2YjX7vV0m7fzPt1nkUHqhAt368u9WRbCMacWmFxStPtEbGWa8X7ZHYuCzF9c7SBQNv
         esmGhDMclszSUctJQkORb1CqiG8LhOgTcdLw4Cj530/aYx7JzJYZD2sDkmanknAkqW1v
         wp5L9asxjznBybuFd54hDNLeOWLRf+FMHNoZrV7MjfkAPDN0ZyV4w/x1hbJOHmBng+0g
         bIXwFUBeeE8JaLd/8Cv8M+Lh88/aTQPAbWt4bFtXcS4X1uHDGmREL0A7XeDkIBxHz3W5
         jy3A==
X-Forwarded-Encrypted: i=1; AL+hErGzFsJ9B0NCy7ltJvaiecJGtlM5q664lw7LGvxSUTumhhowy6HV/0KIc3Icna6HrKtRuLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe94SPFYZQ7hRBK36pQvqHNq0t3vWZ/i1DvrM4tfcLKnpQapQE
	FuQZeugW48Kz5hNYdSuuwczctrBok2FAEnkFJ5zmj5KkIl+YWvKX1YF7
X-Gm-Gg: AZFdTZcEQT273lnKxbotQXnafy11Pzp/5//ITzi0pAPMnRzUWoQtlaVjaCb19uyq5/E
	0XB160Zq7zN4+5omZjweTZql70UnZIu3i4Lq1w3oMhdA56/IaOWaf6mBg2g4X0bDVWdTeudvvdE
	qzhPeDD0PN5gk1Hh7ZEJVbZk0SgRoFe0mXyaI7gQ5GD+hWgbuRk3eXqFlK3UySQO9sO1MX7s6JN
	yvUG8shXok10kevC2rtc0AMVTiswASBIwwNhlTps24rC941dh9N8Ynmzl2UumUYJHuCGZNfPOpp
	AcFMiBvaVODHJ8J9Z30mfoYJZV8v/v74DTkbE1wfSOwpKkrbAb0tdO5fnDQ5azGoHLBtQaNpHlr
	wzwwo7F31LNc3krpgDPDVlyTO59085xC7GhnlduUWhXHg1+tJ+cGb3TiQViGJeYbMc0o75TB4Kq
	uhvt7kSVV8cMi/euEQo4OARnfq5Ekei8mhsPGjYfFivHHE1OiZuWLxBdF5F5WNGrIRMJckzP9Or
	NWx1RE8gCnZhlkvsUmbtNEaX8Z0Vl9boE+l4KfqDAw2t+0QHrNo81hWLRNVh66Ewk9r3Cs6FY1K
	5u+O2ZbjL2k2+dxbJe1tS+6WTQ7+2QOhlXf7WFLkXZ7E4rEhTQuipCDSVNpiA0ntmSkLIC8Mw3T
	motJtoJKqJMllU9s5+SoXFP660/2Rh+NRlqg5zZztwAtduFZWaWq3wT4=
X-Received: by 2002:a05:6102:149e:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbd02441admr1931339137.24.1797440989359;
        Wed, 16 Dec 2026 09:09:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc083a179sm1890345137.11.2026.12.16.09.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:09:48 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:09:47 -0800
Message-Id: <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: "Eric Dumazet" <edumazet@kernel.org>, "Neal Cardwell"
 <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Amery Hung" <ameryhung@gmail.com>, "Simon Horman" <horms@kernel.org>,
 "Kuniyuki Iwashima" <kuni1840@gmail.com>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive
 TFO.
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261216054342.1697307-1-kuniyu@google.com>
 <20261216054342.1697307-4-kuniyu@google.com>
 <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev>
In-Reply-To: <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev>

On Tue Dec 15, 2026 at 11:06 PM PST, Jiayuan Chen wrote:
>
>
> On 12/16/26 1:43 PM, Kuniyuki Iwashima wrote:
>> Currently, no test covers the scenario that preceding commits fixed.
>>=20
>> Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
>> Passive TFO can be parsed.
>>=20
>> We could add the same test case for legacy SOCK_OPS later if really
>> needed.
>>=20
>> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
>> ---
>>  .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++-
>>  1 file changed, 91 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c b/=
tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> index 244605e69e40..4f7302422f4f 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> @@ -71,7 +71,97 @@ static void run_hdr_opt(void)
>>  	close(cgroup_fd);
>>  }
>> =20
>> +static int wait_for_estab(int fd)
>> +{
>> +	struct tcp_info info;
>> +	socklen_t len;
>> +	int i;
>> +
>> +	for (i =3D 0; i < 100; i++) {
>> +		len =3D sizeof(info);
>> +		if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
>> +			return -1;
>> +		if (info.tcpi_state =3D=3D TCP_ESTABLISHED)
>> +			return 0;
>> +		usleep(1000);
>
>
> Please use a busy loop with usleep; the framework has its own watchdog.
>
> Nowadays, the host running BPF CI is under high load, and we have observe=
d many
> connect timeouts even when the timeout is set to 1s. This is especially t=
rue for s390x,
> which is just an emulator.

Agree. Applied first two fixes without selftest. It's not really
necessary anyway.
