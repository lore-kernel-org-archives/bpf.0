Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262299;
	b=pwyk9X4eFiKJaihOxFL3TsEnq+Juy9S3umz6AQp4wRSf1oBqEz5qw1h86fE9aBDKiuWW
	 77YnDz6+iWpPzJbfXEL55x2Ym8kaOAnvBlSQfgMUrXksc7MpymjLSW/ExZ9tn6/6TGwN2
	 EeMqnhaUNwzKY3qs98eYQvMmeaxVvqTe1ZE9Yb7Fx0TDL6XIiHBFzD9GpYcczzCB97a8D
	 mqsJwI+2nUOAdRr0nOncbF5wOn6P3hBbw+yDsopD6ku2ol/CVacOfEgjeuy+4flONZjc8
	 kjZLDjU29k8a7K8XgVI8oBDiF3wNO3Kpb7IT9ob5Mn/mP/AlZjKy7ZLaoKvygGLL5hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
	b=D21PSAUHLzsGx1UIeL1o+VEHiH7CYsmNsrSezTwKsHEc423ak1UTozSjoA/zjo0rcts/
	 3oM8f3KZV14R4MITQPkK5lpBwXAvy/tWDfD+4sVrATvIyKWcddkd9STgu0ImEOHob3g7L
	 pYnW65x0wm5h/3dclN0+6pGk4CHlsrtjH4qMtuvqbjKQ1QJvln/jKC/ykykfxuFkitZaJ
	 3mWBmc6nPISW5LKBL/V4wItyb9QU7VvAEshLx2a8WgqFnRAi+cKyUxtXJBDZLllAvkdKn
	 PUvCEU6ChuYT3y7FJqrx2UsWo1+ReZsG6hI4u7V4AD5ybqkdJLPxN39PT7Z7/GYdRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8656F606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8656F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so9864429b3a.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262299; x=1796867099; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=PlZc9YQSwNPZIQDstGYRW4Sejb44GfF78cCkbIdbDq0F/H66ZUiEGvFU+8RxaQE9vD
         3NkO/D+kQCxjHjvBhsiA1CVg1pb46CK/ciYhNSTHadPZvTrPYb5k8OaO3nclb7D7udkM
         uNjXStIDGquKvIAFzWExC9WGXJadQhR4CQ2SDO/nScwGj7RJ2SQjmhH3xvJkyvv8HIQn
         G/0eK2JPwO6rYhBF591fFL/Q5nS6+mzpTdk/+okDiqd90CEIL+oYtA/lmHzYg2dH7dNs
         nJg+yatwThHfjdXf0cCXjDe828FwWtj44Zk7Ot6sLZQEoJ4HsVYSEBcMGscQPLbVj+md
         1PkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262299; x=1796867099;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=pFIBa2TuL/JHPTwP0amd5RO1mNHj2EuGHMoXr8PnPf2gbKkOUR8n0ho4eAwUoBBaVA
         a61DySQh64C09dl0mukYFeS1wWZGAPN4A1hntTw0NLHtTrrFTCWHuzo/fn6/OpfMpP0m
         +qkR+NC62h21na4d+hyscU30m6hxyMFriIu3AZrBuiY3kYyeH661a2OccI3I7DwGNP16
         C5jfe6oRy6om1ikBZK4Fbx/bOFlfBcyWFfwvQj4C7AbSIgPp4j4k3Xa7x7jRXscWG3KG
         Y2WJzW03+jUfRCUxHckikMvw0qF4vig1+ZTN7k2QnRs8NjLMmmvSR48tjOFbWnAl/zV5
         9N7g==
X-Forwarded-Encrypted: i=1; AL+hErFUVavLcPx0Nc/OcHpUb78godhjNA6jinhzjxeRVU3L1B07PdIdMRKzxgiX18LmFgi4WME=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ErzgQS3oN5nQuPSNomSwQVMs9np8pihRk4fsarIMnkpbdtHg
	SNhXmZMkdVSMS8N2Lg8ypHwewYUvrnC8jMM5eIZ3ooUXO1mjSKzBYbG8
X-Gm-Gg: AZFdTZdP/q95KsLvM89XCwbpmXriRGCwPAFB5kzVJhK+LQxqpNsAW6DnNQVsi9V6lRM
	aWwlU0Q6UmNmqyVcZPF5jz8MRzp28FRSAp/g0JeKIrVtQbd+UArhE7l3oBvqalkTtiM8kKFft3Y
	p+wYR+nlHJJr0xw/5o7ORP+OQjiJlspzFdUghXBES66w+qGBwBSh4YQnnHFuOcskyc7/FGijU9G
	7BZ2xGO35TjlO5vgA6vRQ5iTRUf3j3m3X65dPaFXmr7XPChi7ziCWKF2aHvV+n4ZJWDxtyG9Ffm
	Ja1J9CYDx/6kDSm8gYpEomPN5L4uQ08tz2MXtv/6wO6Wa/bxXala5NY5Q/aZtjdvqmropp2NJ67
	wmJh7/hNwHFkz5RAeahSuRe1sjVLC3Brue01+Rwdmy166Kqqxxi/P5JIDZPhoq8EdYIig3f5JIl
	Ryqi9hc6+OBjq1MAyNRpXaMGnMkcv3P1MNsaBCru9dLEnfU3vXfEQ/xvyp6ix648ieFPImR6177
	uSpDMzFybcUcGQZZf0xR7Y0BZq9Sv3kfe0JUPEbCyBqfbfGKShB8alJw5v2uitMkB7Aj5cxsAEc
	dcuRE0y7/n7e0Qvj2B3qJEG1TTZ4bk7L4nlENHf8IjbxYMHITYiZXU0qfBWE/IsUEIrm/kglpV3
	6kDcNR3JPi1WmvlbN4YnkYYk+afCezOu2f5BjyEkNm2URvVURpURU0OU=
X-Received: by 2002:a05:6a00:1485:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8c87d32ae7cmr43699446b3a.51.1796262298466;
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm23127980b3a.37.2026.12.02.17.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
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
Date: Thu, 03 Dec 2026 01:44:57 +0000
Message-Id: <DNAPUBI5JFNS.I5B7K2RNSXA7@gmail.com>
Cc: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "JP Kobryn"
 <jp.kobryn@linux.dev>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com>
 <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
 <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
In-Reply-To: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>

On Wed Dec 2, 2026 at 5:29 PM UTC, Andrii Nakryiko wrote:
>
> Took a bit longer with holidays and travel to finalize and polish, but
> I've switched this to the bitset-based approach, see
> https://github.com/anakryiko/wprof/pull/170/ if you are curious.
>
> The was one bit of interesting "regression" in terms of verification
> complexity (from [1]):
>
>   slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
>   if (slot < 0)
>     return NULL;
>
>   hdr =3D bpf_map_lookup_elem(map, &slot);
>
> If I change "zero" above to actual "0", it causes 3x more verification
> instructions (which for the task switch handler gets me over 1mln),
> because verifier starts tracking zero const value as special branch
> everywhere, with eliding NULL check after map lookup, etc. zero global
> var mitigates that.
>
> If you get a chance, ask your AI to check if there are still holes in
> that logic, thanks!

Ohh. Interesting. Thanks for headsup. I was sure that all 'zero'
workarounds were addressed.
Will check.

