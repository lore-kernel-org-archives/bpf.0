Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006172;
	b=zAO6P1N8YApcyp08mf9rZDtcVf6TuhTQr/ZYTW6UOjStMmBTQelL0LR9q1e8H9AMMk2U
	 a8nIr6Aua0/EYuorShTBZqHsZiGOwZ2AImfuNJMPl8Z3Lf5jgwqgqFX8yJ7tY7JTy+vct
	 LGJ4RneWt6286O1qiGKYlp/LbAa3+xw3i92THK79N/IpSVDeXkUP3RH31kR2kTPM6NuuP
	 IeeKFvs3sxfZ8H9v1d/l/azxHcXP+iwtMG+XjoH6bL8pcNc7bpxiZnqCwetbmR9ha1YlA
	 JeOVhtVDYEtow3boN4xeAsc6cxnA3a22ekIDNpcZsI7TA7ySaB5Niga/Cg+ocyyjZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
	b=hMVBzMJCOaPXr7poRBEcb+vPJ/jrMFxf3o0CL4LXCyJCCokoYPGvur/6RCO0nDpZB3mM
	 wLr8071sTqW76gPeJhhNnTAJPqImtRnivl9s5j1zkFlzSoAv1othnyu/17F6JfXEiDmC+
	 3slzR+EdZ3MM3sBLePgoxJQbl43dKEiB34hgyjF5MD2ingwNtxDpnWSwD89pUOWuJIzMg
	 OoSm7evniN6CI1bAnIJb6XUFPyvEUSCah4GVg/aUkIY/M+plq1smKj66o9jQI4CHz2r//
	 v2K4SS0Z0OLwC7fBNhB8zTOkhp/FgGPAPQ7hsxI7tOvdxJmPP0l0Nih/TCiXd3RPDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA468606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA468606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1185038a12.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797006170; x=1797610970; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=KNeNScbOXf7s51glcelGujHRFC+46TjX4WYePgREPRvsEz4LNAm0Kwq5pgi0ApkLra
         /bWgd/N/S4EgakvMT3IKfByEaaVDLcIheD9fr6/S0RlYYtcKRyMaUpxTVDsVoCy1zqZ/
         CHIiGjgF2G8UvMkP4bJqOqNRDucsvjBL/NrKKp/rLnArewNdwcvspgtfzVP7uBsEwZCp
         f9yrEsEXI38Shpz1oieOskOh4jw5kEmXOJW5krLx7ZNR3mHM2jev98yAbTPZkkBk0EyW
         Kf8gjenntCZlXeumLb7xl8DWlYEl3OsPHQUNz5E0GNTOFJxyaB/mxrcMS6DeoHnvrT2h
         3rCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006170; x=1797610970;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=r1DemeQJrc3fmTH3IJqXNcBdwmZqM9SvtFp4lIL0f+ogtpgVYV0eupCqWYhxdtSan3
         G3q1DLTZkuVECk5qLLVe+1ihrzz3gBFL1QHBYNAf9FkmojKPHWOA3nIzR1kUghNhinvq
         SQyF4Ge0aNzoPQZ0pr3fT0DV+lqhUEkZLc+vtRVnBO2AQxeC4ud82VyvxhLf4/zF17zu
         TDmatF6xR+gKVuucEobQdMeZbiTyux6VrDCYsrVKrpD0VusR/tgMaZcZFt9/MZ8CkFY0
         DBPnGa5LTrWfdzB049aItOpaRvGw2ME2riM8jqrYZqycx3qZ6OEFZAi0JFEJyCaXtaiw
         AbqA==
X-Forwarded-Encrypted: i=1; AL+hErGm8y143qb12Qc/Srs8CcnoVqwpxqwHaPR9NR+uD0lsbgmh9aLizJXQpQPKXC1OoxMYfrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe+cLvHuD2MfJQ5xSZC9nGXi9NnTIpJuEkSk474fsdeLVtdVHA
	QuMOmu86n+2YJqXGMM8BwXNJXmwj4GKaN0FlUtEXehIlfrIO3lssxGPUf1wwj6LqzwM=
X-Gm-Gg: AZFdTZcr071v1W4PJuhLMSaZP+qRaV/wVpckC86v2VKKVVu57U2wwednZBeYH3idaIc
	qnxvc4touY/oX712ZsvY8o4DOA7wserybf0NKIHNMusWEYrUI0PTSU8meOpaY7uBffB2izARrja
	kH1UFPqg6y8Wynwdz8kNA36nGbwN2a4YZL3tDmNoBpBLGTeDyo5RWgwp2xzyIctZDnNDqL0yMDM
	aROn0mxFYrh+lMpSNVKcDFhLg8MEBLfZxYQAX0SljbJS2QxMkNBs4PM1hT7hRB1KL7wxjCXRAXC
	wslt3qtmHWssvHLuneaPk0e6Awd7saurpyPMGZsfpGXGh0C5T2Ya/7cPvnnG3N+k0IPxDV+A4Y9
	2Senqdt07FsAIdyn7+rdH3+3Mkpjc2TnRqg89Tlbn/8kxMLjXu/cxoQscBOQhQ5lnc4065LC5v7
	upvyZV3tBIMSV8fCiDCH7SPkdDyw6mFyPxjcccOJe2yeoCG5e+qDU35dWcHovGaWppHpLsw/ls9
	Jm8BGJn95GpquwHAQkElJPPlqXhdzG2QubnIj+2PmViYybrzEuN0UDC4aXJMMVdINSWuN1bYLwl
	NzFP5qkCt55FhNe0LJ5U
X-Received: by 2002:a05:6402:a50e:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6c16b16dd36mr1542981a12.7.1797006170233;
        Fri, 11 Dec 2026 08:22:50 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2432::39b:6d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16094371bsm856712a12.23.2026.12.11.08.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:22:48 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Jiayuan Chen" <jiayuan.chen@linux.dev>,  <bpf@vger.kernel.org>,  "David
 S. Miller" <davem@davemloft.net>,  "Eric Dumazet" <edumazet@kernel.org>,
  "Jakub Kicinski" <kuba@kernel.org>,  "Paolo Abeni" <pabeni@redhat.com>,
  "Willem de Bruijn" <willemb@google.com>,  "Simon Horman"
 <horms@kernel.org>,  "Daniel Borkmann" <daniel@iogearbox.net>,  "Andrii
 Nakryiko" <andrii@kernel.org>,  "Eduard Zingerman" <eddyz87@gmail.com>,
  "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,  "Martin KaFai Lau"
 <martin.lau@linux.dev>,  "Song Liu" <song@kernel.org>,  "Yonghong Song"
 <yonghong.song@linux.dev>,  "Jiri Olsa" <jolsa@kernel.org>,  "Emil
 Tsalapatis" <emil@etsalapatis.com>,  "Ihor Solodrai"
 <ihor.solodrai@linux.dev>,  "Shuah Khan" <shuah@kernel.org>,  "Sechang
 Lim" <rhkrqnwk98@gmail.com>,  "Michal Luczaj" <mhal@rbox.co>,  "Mattia
 Meleleo" <mattia.meleleo@coralogix.com>,  "Kuniyuki Iwashima"
 <kuniyu@google.com>,  <linux-kernel@vger.kernel.org>,
  <netdev@vger.kernel.org>,  <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> (Alexei Starovoitov's
	message of "Thu, 10 Dec 2026 12:37:11 -0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
	<DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Fri, 11 Dec 2026 17:22:47 +0100
Message-ID: <87fqw3vlbc.fsf@cloudflare.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10, 2026 at 12:37 PM -08, Alexei Starovoitov wrote:
> I think the maps have to stay. sk_lookup progs have no other way to pick
> a socket for bpf_sk_assign().

sk_lookup users also have the option of reuseport_sockarray, but there
are a couple feature gaps:

1. reuseport_sockarray doesn't allow single socket to be linked to more
than one sockarray at a time,
2. there's not hashmap variant.
