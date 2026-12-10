Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947063;
	b=xQyRMUgBgTY6+faW3g6KhKPKwjZPIPfvXEbd6+sZyUUXY6HK9t3DRLh/m2fc6coupOLa
	 w8aGkWSAcyGvvp5XDmtFeOByIe7qKcVKZmybWIO/545AAdWuZCAlg4NPw+04IpoP7CDDK
	 7PxWYdq6yeFkwZkD4oh6pmdcQWUHaiBK1MMYvlL62nlRf0ILY1GyVlEYPHjRXn6XXwB1f
	 2pWzoAi2RQ9QI5av4+y+ybp82RmWMUzcSMFFMW5sMY3sd9juS6Qb1TyeVtUeYtUXY5ai6
	 QSBvsYWRaz833ExSRXyEhbf7NA7scqpoBK7EOPHzgsggVBhhJLTiMWUbB3yqqie6cYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
	b=1KmHv7bh0YA+OXN72umL3sdwj3fVwUWhplQj41uvQe0MoM5dfyzSropdUrYLC9s8zk3u
	 8I1u37ruveUi88ZKFga+XQr/zbuGggZk0LaTKVL2/WHe7vh2E0XVovyCbRM3ke6iQqOd7
	 XszPFP3sAlt2atmew5Vj4knxD47cYuNVKdAN258QUQA/dEpFF7yZUdNShbirFnvrt+wL9
	 qpiberxlPD8I4VeZHGTKfuRy5Gx/CLD3r8WHyZ7cXhqXL3aqPZOumOOuKlelHuxSgCg4c
	 IXHBplFsGdT0eXKRyZd2ehtXFMP9z74/0wlh5gEOI3V3y2tqB10HriKEx3PkMbAtvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w60fXKw3;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF6D606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w60fXKw3
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so177659241.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796947061; x=1797551861; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
        b=w60fXKw3wrE5Du9oO/D9SIP8dQZ15OLgnDuQ1Md50HeYf+lizoYqGS8PqUPaJUKDiG
         3WtIoolpkiKDi+WRk2k2zcYCbbV+IEwOREtzn5+rqrELlkeYv+9/LGzU71kiU0MJFlKR
         18l4KYmEdomHwcVibHSAqJU69Ys0a01cAq+gkRqnM3NtYHlMw4VIwThuf15nxQ6fznCA
         qB9swoPB+QtqA02w7a+gv2r6HB7W/wsmqfeKeTS3Fl6yQ7/H03FutWsYD3DkHbQNGVaD
         1GkjICvJdWRFX+5wwn/P4xnKAUqrP328Mvbx0L9WnnKkDngKRwK985nJ5ijS1FwbBPPY
         VoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947061; x=1797551861;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
        b=fuDoId25xQNLvNALPe5E9OSN9uknjW9hD0D2KAuPgWzK4X60zwzAGS1j8nvFb90xVB
         XVl/+c+xKTcXJO9zO/eOFjOe13X/iKZQQaBQAbbyXzbdH8e4BZgzq+dawgK6q3QyTNTT
         KC45/D7cnHdzASUn0cbPFY1A3td6SH83tLjPgeSrAjZVIxd2g392J8inj70AvPcUsUaQ
         WeWC6wpcjg+4f27/wF+Z+w+/FdLhOhaosFFJ6hTrUSYqmyeiE4cu2Ivk66MiRY2j+vbZ
         xpv7BcYqvD2yY+MtRe6uIPgUPICio5cktpHiN7ieDubdT5/3DzB+SXEOREYQDsJ6I34B
         IFpQ==
X-Gm-Message-State: AB4q+uHmtZwPGW6g5WCc5JsOlOSaFvEibLzRQ41i4EbwV5wuWUd3ZaPx
	/RSXkuZKH1ekg0aKTjg8K8jmjoN41WCpbQsco1QMkQ+v4Sx+/Y0EkESr17dg1Q==
X-Gm-Gg: AZFdTZcIDjtlMKFVkMDFljSwQqnqCTO772i2ahNyJ2+zVgk73pPkgWvMKMBpCtxpB03
	0GAdC+9PcI5nJ0C4yfkwgjtjt4IAECwGmjGXoq3mRnSVR7ttfE1BR4mMv6NhOiQ/wKqI7J4Xpct
	RPVwKb2yuj1VNwj7TyydZKhl7+lR6NTXM/5e2PvaQaR2Ndt+mFGUi81vK1ex8RxckQIUFLKPpi3
	ZHVgYQjd5m6kcgRfGZMYVxgqijb/eAbG1988r7Pa1+Ytq8Rf5+Dctikt8zKm7RN45qPGVdXSDDP
	aVk7bxXrfi7U05sdwZZEHmecYAC28oE8iCXx0kK0kgotc4FvEoGMFpd1hhswUGL0uTGdZltg7MB
	Z95Ds7Ej9262q269CDFcOH/0DNj3ep3DM9kwWGQMfKsBX5RYtYT2FBS0Q/EC0B+FDM1f58AzQFC
	OE0DR+Nu4atPpLiskMn2OUju7uDSSe7HSfipvdJl1u3vZ+JlEXRj6CCyTSBMXNKXAzBO6252XfQ
	VupSf29lIJJ/aONBA70k1ZG0hb42RzsFMDj8zW1yGKdvJ/gi79EtvMhTCH0kPDbvmgxbxcMJ3gR
	b+mOq2OZePTY70LPKyTqOianqbHYAO8CRj2HpUhpGQEHacWO3R5WocKOqVzgmkD3IcCpInk7HOO
	J/psvIE9JJk2cNwkRixY6Qbg3t1OEEqv+9g==
X-Received: by 2002:a05:6102:f07:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7db7317a0bdmr724882137.8.1796947061454;
        Thu, 10 Dec 2026 15:57:41 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4eec2sm331848137.1.2026.12.10.15.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:57:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:57:36 -0800
Message-Id: <DNHGKHMJSSMH.38N75POKY030K@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>
In-Reply-To: <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com> <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com> <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:02 PM Swarn Priya <priya13swarn@gmail.com> wrote:
> I checked the register-allocation dump for the original bounded-loop
> example. CompCert spilled the 32-bit loop counter and placed it next
> to another 32-bit value. The eBPF backend emitted accesses at fp-36
> and fp-40, which share an 8-byte verifier slot. When the verifier lost
> track of the counter on reload, it reported the loop as infinite. In
> our earlier test, moving just the counter to its own aligned slot made
> the program pass verification. I’ll look at giving 32-bit register
> spills their own 8-byte-aligned slots in our backend and measure the
> stack cost.

The stack limit is 2 Kbytes on x86-64 and arm64 now.

I think you hit "infinite loop detected" on an older kernel.
That error is gone in bpf-next.
The verifier adds may_goto to a loop that it cannot bound.

Pls make sure you do all your analysis on bpf-next.
