Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113262;
	b=Q+40xjViqto7fbUEweJIKXZpvVMLHzBzrwe1FAQpnQT4TcgSNsmGsKxlQ4FJu2YI2opS
	 WjCOtZCOpfPaIJeOc/444Myn4aj9r2rd7nSU92gK/nSm4ZnWIwL5nHy73meSMyEEtP7pq
	 Vcv7zL5UB+iE8pyPzeeFza+BgEMtXjNeZkxiYHB8r8UB6q/5hPCE3By6+LyKJ+HPn1RXe
	 mjJGfas7+oOTEt4GQwvB/szAu+jND6SVeaQSJupSESLavQEy7FnnDRHflgXcIaIwsX9dH
	 wFFDdROO2c5zD1jvw80UwkE0nWHC8i0AZdjM8HzTr9sKufSWQyTVDGWG4ldgpzlTI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
	b=viQSoouopxNFPMRg+9WwIxk8KWMHuiW2Bhqt72rViT/wUI0uzT2FrKNTusyLSHYK92l5
	 JiqOCwc5xRcSdiL7yEP9NUfJox+ghVKtp9JpID32ks8/0eMzC0dHKxmUPpIisRly7lwUS
	 99WgrKUK9Ry5x8nnKbrJJwtD79kxdMY5/egaEpqVEm/Bsk2NkseI9RQXtzm0OuSeTdTgJ
	 uDT1bGX8gKnMKRtqm+8cXZvmUi3FaKN48vLs/ehIidOJEEyxQ5syQPhjLJlXnLbzwnvNj
	 lrB2LB38UcbrcBrw4HsgXYCtDGyx5zyXqq6jJ0zCiLbOOaq5bmXWU8+WFSpoTV0jnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=clAwGzMn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5691606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5691606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=clAwGzMn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so120271885e9.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796113259; x=1796718059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
        b=clAwGzMnqPn9y+wdjQqn+PS/uPkjJRDDaAPIcmc3fUkaB0anFMOi/Pd9LmGRo/6PMM
         +dVYhE88gP98Lb6J7rPYkH5W4Ch8uHcnDQCGelnN2I9P+ih4SUCqR06VUpBbVkvy2gzI
         p7TuQhSgUqBK+VXhEt5LuqGLEFFBQdCdf3/43XIl8Vq7rXYg5gSHAqlrNcYElHbT6Br2
         yAWti9VM//Y/HBX9Ju1FoTmN1nomOqZnWgLi4eD+PTaScnCt6FV6WP8FOOA+2Vnvpg2d
         067QE/9wYKaFSgkWdOzmmhrFfHcRAgAz+JA8JycIGZAArSJM/LOwFdyhpbQOFqHIM7Ck
         3ajQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113259; x=1796718059;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
        b=VlwZqMKT6FpgKIh3ITPBu/rxqRyPEVY612WGJQIY59eOY9p3w3VLl4jSNIPwfFXacd
         7N17wMMHqRAvCrO0CAI9KEzlrTjT7Jdol6YVdlk3g0gVsDaKLynXdMPa/psgFwsfHJmK
         TK8ncAHsYiADEqdh2YauJ1cjL6QeYF9mFWPGiiFTKbsLD5v7ufv9WrGZ8ooHGRGSXTiQ
         QZbn0YW9dislq3ASuDZn3HlieUpg5Gj/k2Fxsg9+LAjScynsapknr3I2WdwOmn09sAIn
         FBQzdjF1kqh80GhX7sSwEwvxKzLGqf9BMSafQc24aJpndNSbmoeznyH40m8RJQ208eoN
         ZuTA==
X-Forwarded-Encrypted: i=1; AL+hErGr3YXJdQx8A0bii4Lg6nf64tOjESStmdfJxBxYLNZuSqK0QBqEMw0D2aLGE5ldM5pkdIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pk+ayl7FUCTKwdPhYHZFLwcCwSbNKpXrOAFLK3RTECBkfR5K+
	/fdbFv203ZXBUkEtPiJvvnbmau60chLcIS5uZM6jcUcpTElwGHVAJGQntaV19xA74nM=
X-Gm-Gg: AZFdTZdA3sw/MjHCtQaUbzYwQAE3aihhNK0Ow31yXTjmJuIqxYec1FGIR8jyWSim9wx
	XE3QnTgGKdKXIoErfXfUB/Sr5RmDcFktuPOnHoMFbEFox0awmH2D+X/iUO+CwhDTUogcJZdTwuI
	qh+lMZnmFcepJSOjBbFRa3jLx267lvmpVuvHG6cd54lgiGhBLCD1K+WaLDWJPs0jO0Tih5w4IC4
	cMNGy0Js2qjrUY1OvAiP14He33OzAPrCVgTstYopRJlFsXdI3Qy0Ab6XwilJoC4Qd0Xw0Uhrp1I
	6GRnTjR5PKqEoASwv8yVJlINfcQ75cVgrg88vu58Yanfg39s3KmHoVnGCUFfdCP6/U3dtB9QIHH
	Mv+lkLsiQzk0GzOnLGrmrO+yV+Nt6PtcfY0zpbzORM3QxVEIUXYtmdclBxvX6QSvik6HmM29CuA
	6j6sqW5wi7C0g+6XorkXlF4le9pUAXfbWTv8/4FqGJiMpLbL7isMSEi69gxRZjw7G9buFIpTlWW
	Qk9+/jJVpqz5a4SLM+YbjcxEYPGtONJlyweuuXdFwWKvB4GObYifFe44VfZItlJes8PuKy0o7Nb
	/LmWZoegE7TlRlb2HSXGf07TkOvpHzXrZunb8rg5MWDjo5TtgT7FQ5lNEXbfPAOfSG164v7F4cU
	ld00=
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr156511685e9.12.1796113258749;
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm606143455e9.0.2026.12.01.00.20.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Message-ID: <37e53378-23ea-4366-99dc-bf1cdd79bcda@blackwall.org>
Date: Tue, 1 Dec 2026 10:20:57 +0200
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
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Martin KaFai Lau <kafai@fb.com>, Daniel Borkmann <daniel@iogearbox.net>,
 Joe Stringer <joe@wand.net.nz>, Kuniyuki Iwashima <kuniyu@google.com>,
 netdev@vger.kernel.org
References: <20261130182424.2879469-1-razor@blackwall.org>
 <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 05:15, Alexei Starovoitov wrote:
> On Mon, Nov 30, 2026 at 10:24 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> +	sk = skb->sk;
>> +	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
>> +	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
>> +	    !sk_is_refcounted(sk))
>> +		skb_orphan(skb);
> 
> Can we orphan every prefetched socket instead?
> tcf_bpf_act() does that for every verdict but TC_ACT_OK.
> 
> diff --git a/net/core/filter.c b/net/core/filter.c
> index ea20fd2..1f4641e 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
>   	ri->flags = 0;
>   	if (unlikely(!dev))
>   		goto out_drop;
> +	/* sk_assign is for local delivery, same as in tcf_bpf_act() */
> +	if (skb_sk_is_prefetched(skb))
> +		skb_orphan(skb);

This is exactly what Daniel had initially, I will just send his patch instead.

>   	if (flags & BPF_F_PEER) {
>   		dev = skb_get_peer_dev(dev);
>   		if (unlikely(!dev ||
> 
> Also imo bpf-next is fine for this bug.
> 

Fair enough, I'll send it for next.

> pw-bot: cr

Thanks,
  Nik

