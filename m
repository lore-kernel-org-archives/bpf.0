Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576672;
	b=SR1HrFD/sOd66hhmo5tej3wODahpYNhTTz9ZCBIzFrxwWQIgfIfmhdgZ4+BfsYWxHZj6
	 n0Bg70Vjer9uber5hkq0CWaiwwaBvpJciFNsI/JBJh4UHfXkcO6o8Tt5xi7F+2L/Y56pp
	 yqWFMxFF55VsHid8nT1VRcK6uU4PcVr0/Tay3Yqb5s01lZdFhf16yFTpId7qhpmxHiCgC
	 0SL3ADszSCtBpnoB6M/7gR6wZXU7OvB6HczItp3Sch9CP0BY1ARn2sgBSR9WT5g06hXX4
	 8doN3UWBB+K/8bsPozSu1o6/x7pFPD9ge0K+czUAwHB9FCQjvZrwFD/CyqQEsiMtctw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
	b=NAnat7wFUxmlLklwEvWuGFwQaGfgDypkVBbPP3oiYOx/q4BqFBDMTZke3S2eRsUgeeq2
	 0eDKvue+LWU+K6YKGHE6XdNrKm2LjY3nAxInGfR5C5JKiYrvSE62fWTmyXKI5ZzILJKoi
	 RQK6EPBM3f2PfopfI83h2lzP02vLfJuesBszr/3Kdz9mem/55t1JYAFr2bSES4mjs6Sln
	 QY+GWNpYmJYbmwvujW9TTNUbbKN7PvkTvdPEzWyrxlmjYBSt4LVWAmb1vkhMo3qPIHVR4
	 6SkJc8oOPeWZY/h80lmbEpHSdjINKgWD9s7mv0x/tlRUeYIyGtmEANjnJU3O5q/bxvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5C2606A332
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 06:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923e1902276so12124576d6.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576670; cv=none;
        d=google.com; s=arc-20260327;
        b=JqcJDMMoW/Ht2B/fqJhzcE0XKw+z/oRgIeMr7tcSAtAfrcT0YGMVJyYiWI/3GRuxvd
         VDea12PrXOMCNdqotojl007tuUS0xfABRwy94opyjxWKneYYn5jXqdyexpGOhMRRLlUP
         hF2+KHbnP3wkXn8eAX+d2PlygnQ+prLQbGtp14hgs9vZdtIM+qb6AQvKM+GW1A7UuzAu
         r6V/kWs/zXTCiJHjULoKJ2xmq+oLsBqpegebqYGNJcIfZ+Ze/QDcrvrPrC7OHk8ut4Wq
         U4wGSSTwV0AaSS6fvfCEQwpvJ4b3GxEbE1jYcs7YrblWTnDQgtcy/v9l0kFj0XxQa9tU
         CeVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        fh=9x5dz7ydcEaB7K6YUfpTtDl3oQbhzSS/EstK3sW6Qfw=;
        b=BSCauTm+/0QitmEseRX0cdgggOCxwiRsZXHCv80QwYtIkhFxQ0z1IusscGnncS2wAk
         USbl9eTtxJKCvKTMAbhRE2mqV7eU4xUK0e5ZU+tS+bJz/RdCQyudWT+IGWd5g0GYfy6a
         C8h5rQa0lt4orSuyYOV7eyooW4TxAScUBbNaYsmwHjiO7fuk33TxGagJGZppBFOKRLWn
         rztuNdbXDtEcYrF+xWqYJEVDmlg3yJV2oiwYY4eLasLBcputJW+ikx6/injn7IEw6N/y
         ICvvoXEY4kRAtznPzE7qTJeCtj0gCoVZIOkKf5u3vX7tO6RiEOhb1VORAYl7Drwlci4r
         2crQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797576670; x=1798181470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=BPMhysl6gyxLyIlMbT/hTE/HoYEGCgOoboO/4MCKIAap/uj/PmvPtqdx44l1TscVyA
         jRdyNuFhGbv2LfYzXMXC5zamgZA3zUyC8WPRnU8+0SeZpEIILsqjJqi6dLzeBo141CYI
         xj0Tjux231v14YmjkQVg1/atfEPTbB2LCBXoXfK2nTpc2tfKmZpXKcWGSzur9F/oy44U
         0p0pl5o07pPLHXdUN0pG7QcTQh2G+kIXpluIUzbbO0r4DasnfnHqTqTvjlWroywlDj/4
         n4qn2CRagUsjIYzXhMRPKtN8tpf+UM/2NCZOUoE/ZDGnJN2r6Bc5ErSkwheP9aQiK9cG
         UwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576670; x=1798181470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=Lk8kFb3EVQfUSFN6fJtNxkL+zROVHTzges919MJ4ofOMf1yLHBMDQ+S82SVPO9ZfIY
         a8CPF90VlTck0EdnSQj89r64If8umkKqLU+ENhH+GMhoZG9TeHX0PO2CbbClyzlFurdx
         pR0SgKTXyYuhKKCMs3v8PaLIk9uDZc8Xcu5M9fN1Lj4tPt2RHMkJ0hVeYpKlvIf/DNxv
         8m61IUBVDwa/ij3UWKkp0F5tbwmvksAxuddSw8J9uo3KsVHoTuAoni0ZF4WrFjfL5/g9
         CtgyfWzsFPXZIlbYNlGdTcdxA6NfLXD5XUuwfEZADLcPpp8dBYWpVVWUL1Fw6SlBC8vY
         iF6g==
X-Forwarded-Encrypted: i=1; AL+hErHndcrG6+rXsIh7qA+9pRESEvyKbU9BJZJPSVqawMyOZWF19GqrZZ6iZWwyijeQth/YMsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyNbH1NAUnqePM2M0XWA8TmMWJcf8R8BJn8TE505J6kovsjp/F
	l/ON2xmHPsymnY/T9DJW0IM57CF5qPo21XP+NKXxypGnqac3Dl+VwikSIT/w+Rcu+EUswS5CAb+
	a+XwT7gyhyvGu2I3ossAW/WPgaXvv9yKchS1oe7Rqfw==
X-Gm-Gg: AZFdTZfBTEad/l0ZxyYpSSvS7u7woahdErdNJN/Ob3M9atr++WJ6WYtaX78xIDdJ6BY
	kiEVnjz2CBBaL6RZy/h8phOsce6jv0c5tQ0gY/BlMt4Q7rlE9Tc28h2w6r0C5pCrB5Z8SGw8gnb
	0cIt0RMHkSoC4vBEePAKJmGjlQBqFDhuX4IvmEAyCQtpzXuqZuqy5SV2bzP8k5tNV24Pdr3KrkQ
	2s7uVXacyiMiZLoSMHB7mgE7Xz/winQyIU/dhqJNJ4WZFP/gdI2wNNaaizKWSODoQGmNQsq7hQp
	svfDgGAgWX3JWOnxKtYDg8bgPiVjv0ovajOmj+UvaiAtI3Cavwup6aB35QcO5oqg4yATVWlooG3
	haKp7UBYAmWIItPXPfuLYj9R6XKN8ebQsJKFvPAMpoc6gqiRYSAnKjD+zVSXzhDiBK09dvxpUv/
	kgJxuUHWAIfcJdjM8jLg==
X-Received: by 2002:a05:6214:2685:b0:921:5fda:931c with SMTP id
 6a1803df08f44-924534e2eeemr87720756d6.33.1797576669889; Thu, 17 Dec 2026
 22:51:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com> <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
In-Reply-To: <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Fri, 18 Dec 2026 06:50:59 +0000
X-Gm-Features: Aa3M54rcGz9fzi3SipECEc2VKU4vt4tAHI8K__vv5TdWBJ8f6En_D3I6M1Q8eAA
Message-ID: <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>, 
	Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:39=E2=80=AFPM Jiayuan Chen <jiayuan.chen@linux.de=
v> wrote:
>
>
>
> On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
> > On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> =
wrote:
> >> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> >> them. How about disabling only strparser here, and fixing the bare FIN
> >> case with Eli's patch? The rest of the table is not strparser related,
> >> I can resend those fixes without the strparser parts.
> >
> > Can you disable most of the sockmap and keep sk_skb/sk_msg only?
>
>
> The map itself, as a container of sockets, is stable. What is not is
> the sk_skb/sk_msg progs on top of it. They run on several protocols,
> and TCP is the one I know is in use.
>
> So my idea is to disable the parser plus the corner cases below, and
> fix the rest:
>
> bug                                       this patch  how to solve
> ----------------------------------------  ----------  -------------------=
-------
> 1: copied_seq passes rcv_nxt              gone        -
> 1: recvmsg() moves copied_seq back        stays       fix (few lines)
> 3: empty sk_msg blocks recvmsg()          stays       disable empty redir=
ect
> 4: UAF of psock->cork with two senders    stays       fix (tx mutex)
> 5: old data after reconnect               stays       disable reconnect
> 6: redirect locks child before accept()   stays       disable redirect to=
 child

Can we try to make this case work without disabling the redirect? It looks
possible and is needed if we want to use the sockmap to bounce data
between local TCP sockets.

> 6: map free locks child before accept()   stays       fix (unlink without=
 lock)
> 7: apply_bytes after a partial redirect   stays       later, not a memory=
 bug
> EPIPE on a bare FIN                       stays       skip empty skb in b=
acklog
>
> Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
> accounting between read_sock and recvmsg() is gone, and so is
> strp_done() on a child.
>
> The parser patch stays a single patch for bpf. The rest of the table
> comes as one series after it.
>
> I'm fine with cutting more, but that needs more input on what is
> still in use. UDP and af_unix are the next ones to look at.
