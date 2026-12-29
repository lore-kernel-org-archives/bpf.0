Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573883;
	b=CoXNiVo0p//mNbn/8W3WDt4gFXwOGSr4pzaHdugKBG0IWccxpMS2FRLutcaHi1hHbSQ5
	 VgguCLjW+/Ayqhjvyt9SCwag3BfDeJJQCJKT4yPFoL0vRNxi/BeXBr4vHf6IqloTQ8c7P
	 sNgPGkGUxoiBxv3oTTGeolCN/3QxtpSJT28nAo06Xxf6XnAjGDZM7HCBvJ6u2ECMj+r6C
	 GuR0Y1BBL49QeV+c09Y6JwBrLeKJAtx+cdTcM4LsFZjI+26HNoNipIbP+hJDpVU8r4h8a
	 C9poM7zArLT+4RCdPZSn4Nw7JjAFgDS/vg3O/iBG9P9+KsxioPBnGB1mBmHGjYHSgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
	b=2G6HQEBQGyQZex7jxKxDHPgVC6pQYwGX91KiVu05mWpJwCTfkoLVFFTA3j2+J6RuLC7W
	 zpqD13p/CnqhM/oNOZR0uJ40c+cCpIJR0zrvQUcEry8tQlAaBLDnDVt0IMtrp+DSbLOex
	 WND7xZkj3TocAXDHCyzqcdrsr1vzvEQrih3+akgQhQ7R3jI29WhBigeVd88hR2NourjMo
	 IhFUWZmHs76DQLS8aR9RU32uxATOIELx4no0kMFtXiICBNE1/CkGtxH0MWkpYEObDw9bP
	 mSQEXTgyI4HkVzS2ERGMxIcikFF/Zda+zjh7Ij2rT3YDl95PbeY71Em6v/9xd8Zp9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B31C606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B31C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so6343113eec.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573882; x=1799178682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=la2mz8W1uml7NZeMLmO6D3pZjf5MgJYkrNNnVnW0ZyzWdkr7s0K4XpfHuhOxOmSrPj
         FotZ1VZZHhJP+gk6n8EK6zv2gGeIEjLJ4jgQA7FsANJfUaEgFmMvT+K7edkkdIX0kgN0
         wUqWH9qYSt9QRMJ1kOuVcMDP3G5UrXpX5mflPWdvjUN4+p8xZ3cpdTYzRt+givEkNxfi
         FkWUq3iAZ18DiXiGKuAEfYHrlxYaejZ4MzzCXy73RGUo4oiTXSNovAckAp1gV3aUrDuH
         2HoKO2UKV4T6XHaODWQIuqpRQBp+g7DrFGiIOyJ1ZezKMzeWZQM4zfM/QzZZGWdOaIwH
         7zYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573882; x=1799178682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=w43Tq4NEWOZ/6crWtzPnDKHprYxKnMJyV6xKM2zldmhri7+tfuQFEPrZdBGjv0UWYO
         thw1p5jF3HTCldNle/yFZkzq4OnenXI+/q+JeOm77mdikj+UkK1sML7MpZm26C43BRAv
         SaIkYJdobQmk+t8AigLi9eER2L2qGzF064Txo5GJlWMHqApaLxdfBOqiqnziuXljwSui
         tLUh7PT5/yhkPECSP7whnzgQcRwjpWZc5CafImJDDB+8ktO0N8XfmMG7sn/ZTysK2IoB
         DnMztyID43FeqKIlzqsgxdW8n3J1x2MwhKyRViDFQtY0B/p5xNlks2gW456tyb9g+Snp
         WVJA==
X-Forwarded-Encrypted: i=1; AL+hErE8EY40tib4F5Cw+cbjzouJr3rV0Nvwh8pVbuXxBbdEY0WZXcjSkJSq6xR3BNpVZJpvHEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEXWk+d772ihAOj9chJjfo+aDm3mZxr02bghWBGrRHniBMlIKf
	+phwcqnLBtSrk7QfFIUcLTCkaE8a/Dmvnm7L1k9g6p5cyE4Y5IDp/WG5
X-Gm-Gg: AZFdTZf1aAB7Mr4wZXlOaF0521K53DzbBO00Nb4qa5qkM06KjX1jC0/WP9supRXeiJF
	zeHddhejKyjOxze6bcQjYZD8d9854aiToYEIyfkcLsMbGqvNo48wN56PM6BMmz/IniFhW7dLhmY
	ZPysditISd83cR+S+rNCzT/bkxapmaD0dovORbku7roaThJSx5UL0Hy7qoVIQKR9cXBF95dUbIp
	umBD3YjcVm8uS199NAGr854k9B2C7lYYdiGqp+FN+uIAagdLuKtoPy5o2jKftEUWXdgWuk0Ykzk
	m+NUBMUH5OKwBu2cFnzkfFrwS7uU/GABx6jABi/1zPHz+GONMBUHO5n2xM6GLmiQZzeaewVPVsL
	u9AhseYipmEwKzhI04FM/STfSGEwZ1e92Wq3oH0z1wm86VDtj/jgSSq3Y5zudMzaysjTJvaOwZT
	cJhnODi9VDa/K5v04YClRRIQS0AQk/0TENsKV4mWyjTwcjlAS+sMwvLNKeQpR3YxthgfmGW+vGC
	Me/3uugj/to9IxDZCMfRLIY/dV8INX8gyeiIJqTCGPX0oCUsIqHPCl8X5cgYV2jn+uhm/grtWTK
	7BJETvcTcnyZ15Nxt9dh3zULQ643PIKjn3A1SP+O/okGradLrTBqhRl7t+SQwsYgnP6OHnLDe/Z
	/WI/yNmM=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr27785457eec.4.1798573882298;
        Tue, 29 Dec 2026 11:51:22 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm95699754c88.5.2026.12.29.11.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:51:21 -0800 (PST)
Message-ID: <c7eee567-abf7-435a-96bc-f640751283d6@gmail.com>
Date: Tue, 29 Dec 2026 11:51:19 -0800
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
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
To: Valentin D'Emmanuele <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-4-valentin@devling.xyz>
 <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
 <20261229190618.1144434-1-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261229190618.1144434-1-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 11:06 AM, Valentin D'Emmanuele wrote:
> On Tue, 29 Dec 2026 09:27:13 -0800, Mohsin Bashir wrote:
>> I was wondering that the software cost (as you noted) may be too high
>> for certain use-cases which may work fine without this fix such as
>> XDP_PASS. Should this patch be sent as RFC?
> 
> Hi Mohsin,
> 
> True, a program that only returns XDP_PASS works today and just gets
> slower. But with XDP_TX or XDP_REDIRECT these packets are dropped, TCP
> doesn't even connect! And if the program removes an outer header before
> XDP_PASS, a wrong inner checksum can be accepted. veth can't know the
> verdict when the peer sends, so the patch does it for every program.
> 
> The other way is to complete the checksum in veth, just before the program
> runs. With XDP_PASS in a KVM guest, compared to net:
> 
>                            this patch    in veth
>    sendfile(), MTU 1500       -41%         -16%
>    sendfile(), MTU 9000       -32%         -13%
>    send(), MTU 1500            -3%         -11%
>    send(), MTU 9000           -16%         -18%
> 
> send() gets a bit slower, but the worst case is much better. I'm happy to
> switch to that one, or to resend as RFC if the maintainers prefer. What do
> you think?
> 
> Valentin

Hi Valentin,

Thanks for sharing the details, this is informative. But the original 
patch is more aligned with the current design where veth already turns 
off GSO on the peer. I'll wait for other reviewers/maintainers to chime in.
