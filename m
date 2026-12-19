Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715376;
	b=B+Yu1lBjeAAaQxkGnf+LZviM90rlUFxpGHXsb6WnhiMTBn2xb9pjLSZGD1DU6/RfaUpW
	 sXFVWwuetqjHiIHyCpuOg3YgWrjUjkkXO6Q7J8d0GkdWwkby6FpJXaM3eppm0EF8zSrUR
	 Q3ws8YjWWEgrn43dQ30r3z+NAZWo9HwyzBEJNdybmC5t8kViKbqrrWEKyDgkVQYi3qeB4
	 Bp7xXVnR2YgWOPRPrXrI++N5qsOoqPDF9Qi6QwElRzxS6skWB/gOkedAo93GcuuO4YoEG
	 tzA1b4Tz1/+b1+byUJOTsHxc8Oob5pUsqxCzGLXU7BJaJeUxRR9wQwMjCXQ5hjd6zTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
	b=1Yk66bjUmeo1hvOa1Of9Tr3yDl1THBQzfT6ewVV7/oLP7bsXimH0FSrreSeP1ZMIwymb
	 Q46TIOUs6uWiHJCnMJBoRmCvg3gCpq2JvMVGRXN9oDGK+zLQDRbsl3msMVzVoyVL3W7aT
	 V4R2FvwnIURuN/4RAz5xLKcQp+DVmuOEzaOPlJD7zp55gkXTiGIhFuwfdIrz/OmcRtwNU
	 eXjLaP9eP2PK5ffk9bK1D5YHhk1hjcD8lAt5bSlcV6Hrw15m/GjNZe1v5+QJrSeghQEoN
	 Z7GoD2KUBezyiXnyidg1jhL2LFIHGet1yVywnaD3qKjWwIGIuvT68JzpT7MZUIhMjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="XndFE/Dv";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A078606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 21:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A078606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=XndFE/Dv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso3629505e9.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 13:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797715374; x=1798320174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
        b=XndFE/DviU3AzBAWPoGhAHefMLaNYbSB0b44d622mMcVTjDektcSXpO7XJZbzOyiKg
         n4JSzq0IXoctXGqp++3i/P27QONlcTvGSu8DzDdfc5zjm38luF1pdGmgX8e8fLg3PdxF
         mSZMVPkq4Pied0M5cYsrcehUrR77IBB+znj7kUj1BeRU2oNUMZ+ikn93lv57TlkpJ7v4
         SbMtLRvas8GQZAeZQzrZ+EHJEIITkU9nnMC177Sj5pPoQpirlDgWZvmH864C30SKsQEv
         sPKAUU02vrwu6b4lp/1vBfyIL33aKwFIjRAKZN6cNyrpAhEhRG+uPvB4Jy+G2LFGMK9W
         yO9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715374; x=1798320174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
        b=H2OVFffyVrcXdgqIRnNR6fQ8eVYhG50Jquyo56hTGO8y9UT65zi6sjDxEkFt9/d0wv
         4J8tABCoYMZFYFwy61nAbTApEUM8QrLu9KfBUVO4UfzJrJUU5SOWIl/AFgXZ0X6vQbhT
         4qknf/Frhi0LiVXGhsB1QhW+rIuHf4lGIP3oeGopFZ1KRcA/YkPZhNU538P5hewodTod
         l3qD+mjSXyWgq2x5VqBJE00VxJIrCYve7zMhybNAw4Ah9RJeuecWwnOdpbb7kpB6+kdY
         OrioHO0rGitqrrYt0/J8VOfIMtuVh+ynCuznO8xewd0HmkiSRHeXqp+kIYBV2tKMsVZd
         f/cA==
X-Forwarded-Encrypted: i=1; AL+hErF54PpFkdgnsrnZRRkmf27XuD63MGERg256epOmLwzEqJPxRy+RK1iL7l47RaKytilKwlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQOY2DiooSwvCYfi7m+aUHYPqL2QtJvTvY1pwtLdl9jmTAh+fG
	+cC3bQ7KKKFqTBle0Pps4qR9crwIhJz0IyC5JYJq7L/EWZJiu1PzOKtx6XQnkF3pRqU=
X-Gm-Gg: AZFdTZfshr6+WRbXiqlEgHJlnboFyY8twMgamDK+ggkWCZnS+tr2Sx86YcAmXjeieoM
	8RPWvpIQL9HK4YLGHRLBgVlaMmS15cXdaq1lYISsV+yqvBlCxqHCpjUeAAMSgqcPhWBrLpuMZ4a
	KZgm3T4fb71lOsvqnRWvD4mRuXtLB0p3XImG/fq6ETzUfrlzDpaPmFw1f0uDzVG4AzD2FI77RAq
	C9EgpTS5m2n2y37TSxWEe/enmJhlzxz0umPadfwuq6YNx7f6+C83XFs/qDLpyIBnSdvyaUGO/rr
	b2O4dFUTmPk7djmmybJWG9bGtVf/n28OnmO1xJyYe5IWir5g0pnKGC00x4GRWXstuzYEPSz5BnQ
	KyVLHDlvaZbJB4nC5tIpdf2DcQlcbjgxrBofiWEFIXVi1elHLQ+mFxohIIp81D1G7j2c8DydP+A
	DZyXQOlqBlGU3rDQIFN0X3vuCNNppjhDDkXB317zPv0TkNoTxoLDqlQJfNt0AmvukZZMaT6wPq6
	SIcpj+jOfaMjaWpQHBazcbCbaLRlJTsNXSoz83YPoyK3pob87nbqn7sSRaogEFflx+Ax5x3x2Dv
	apelk59Ufij+QJrG4vEFcx7loIK0C1pQGFQTs/vvqsgMJ/qY4Ga4g9DCK6s6pwVKZXp74OgsyOA
	lU0sP
X-Received: by 2002:a05:600c:4ecb:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdb4f148afmr36515645e9.16.1797715373774;
        Sat, 19 Dec 2026 13:22:53 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm28900585e9.5.2026.12.19.13.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 13:22:53 -0800 (PST)
Message-ID: <2ad2c355-06a4-4fbf-8868-166d98dcbd30@blackwall.org>
Date: Sat, 19 Dec 2026 23:22:52 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com> <87pkuxb26a.fsf@toke.dk>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <87pkuxb26a.fsf@toke.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:39, Toke Høiland-Jørgensen wrote:
> "Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> 
>> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>>> Since both modes clearly have value in different deployments, how about
>>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>>> select between them, and dispatcher code can chain or abort based on the
>>> return code and the flag;
>>
>> I like it. You meant something like:
>>
>>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>>            continue;
>>    return act;
> 
> Yup, exactly!
> 
>>> We can introduce the same flag for TCX attachments[0] to
>>> make the API consistent and be able to reuse the same multiprog
>>> dispatcher later on.
>>
>> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
>> No need to add uapi just for symmetry.
> 
> Alright, fine with me.
> 
>>> This also has the added benefit that XDP programs attached via the
>>> existing APIs (whether netlink or bpf_link) become just another program
>>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>>> mprog-aware applications can attach before or after them however they
>>> like.
>>
>> I'd rather keep the legacy prog last and its verdict final.
>> Those apps didn't opt in and have no way to ask for a position,
>> so the order would depend on who attached first.
> 
> Yeah, it would, but the system administrator can control that through
> service startup order. And any app in the "XDP_PASS means I'm done"
> category would not have any opinion about the order anyway, so in most
> cases they'd end up with global append (or prepend) anyway?
> 
> If an app doesn't care about what happens to packets it's not interested
> in, why should it change to the mprog API in the first place? The only
> incentive then is to be a good citizen to interoperate with other
> applications.
> 
> Whereas if another program can just attach itself after, you don't have
> to wait until (for example) your IDS updates to the mprog API to attach
> your own application after it.
> 
> -Toke

I've given my opinion already - a legacy program that hasn't opted in should stay
last with a final verdict. But also I don't think either way can be proven right,
keeping it final seems like the conservative choice. If deployments need it we can
always later add a way for the admin to make the legacy program a chain member.
With an opt-in nothing changes for anyone who doesn't ask for it. With an opt-out
everyone gets the new behaviour until they notice.

That said I don't want to drag this out.
Alexei, since you also suggested keeping the legacy prog last and its
verdict final, I'll defer to you on this one. I'll do whichever you prefer in v4.
I don't think this should be a blocker.

Cheers,
   Nik
