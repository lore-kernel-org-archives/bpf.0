Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029921;
	b=ng5zqrFOB1fpPaA8MrZO5rHIFqh6JdEWmOpn4K6cIr3JJqWCLkliMfSHomQY1BZ1+gM1
	 CppvhXioUBYLS2fhgCbdl/eeyZ0x1y9C6oghSu1u27mi1jG/nU+22ccsEeXExnnNMLTEw
	 ly5VM/Ti59OZNQupxYdI0dWkllCZBjnl9W+lyOtxScPa8/0CptnACd2Tu4thoskALPqsx
	 foAcKxmLcllXUfpzxPJKirvomfMV7ezczIYBL7/BAYGLSh+jNWqz7XXdNK3pqWHcuh8n/
	 gETq2YunbicOTk3yBf1w6uz1b6GBeyjkiy9drrsLVY3X3njjBAYEdaE69NdvxSKciow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GDyFAZWzl1HQq3CPzqZfLXs8t5uyE+5TshHCy0O8eA4=;
	b=Vjg47oVrNHUH5Q5MxkkhrkukIM5GDrPiCr0nH6uQ27ANT4OIa8UvS/sVYBVZyQbnRWL+
	 vxocy7urY6uflFQfioVvdWF2ljEHF5fDTTKd30BW4U0h98t8/0Np0uXVrBTiIaI6fYYK4
	 k1AvDLdKUsdMwE77MZ1st8xlc6TIqLSUQV2uYzfrxdBLq2jWdGbmkPRGz5Oc9ejxPPBPn
	 EIqFXqf60SmZUdQI/CaV/uS0UYDThA0ZbdsYmeywaYT/nZsysbG9KKogh86wXRskYxnv0
	 j7aujljo6pWmITax+bjf03qSBXSKGN5sAwgSdtO7LwNVhCU/sWVDIPZjs9xAU9SIVAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=evMb6PtY;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042AD606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 22:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=evMb6PtY
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so16403755e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797029919; x=1797634719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDyFAZWzl1HQq3CPzqZfLXs8t5uyE+5TshHCy0O8eA4=;
        b=evMb6PtYkdJ5v92JXLrzDx3KUrIDOyj7dp4iyzhAkLXCxk1T8TVO4CkjK7SUFYv/gX
         0kcjCODpyBgxuMMEs2z3PcKZABMceubiaGtFbim8x/xc4GgLStSSPH2pu2+W/mWWkk9u
         Esio0AcbP/Fhz006vKm+wcVAE028t24hWAPhHtVAtgrFqTu53yMLWesYtCNiPSF/IpFM
         youovIaZGI/lk7CXvNpxsVDu4+BTXvWF1s2Pvw/U80JCN3NCl19zqg4GDVALR+TBs8vM
         c4GRINtAoNgKre3m7e2yOJceAiewkQwtPnISZglOtyyvEcbpN2FG6TmbOr8BKGLH1MHH
         TbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029919; x=1797634719;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDyFAZWzl1HQq3CPzqZfLXs8t5uyE+5TshHCy0O8eA4=;
        b=M/K+ugFGPVKur00f4LhLiTV5dlR6V8jLEZYy8F8fwdQv1Ysn6rm1aAgr5PKnB+0C3z
         mDeZ+yJ/1Dta9CmHzjDTi5tlBFdd43ycBM4WsMwFYiIsfptfv1L1rcmV2GVBwuORLAgS
         CCeUTY7D52Uo/DRgPUj6p6hTaX8Pysm9FNzWUlbdLMVcZb8hQNNFiZ0fSbtxuxDAfjks
         YQm7Usc3kPhJoxqVQYIFhU8v66+NeManoqEQlWDV8zMwyLFE/cnPZDIfjeX4TM8AsYcg
         5TWozorPWHYAWLzn45IPXNasCtaVJ1CELagzU2LUgmSJ8VgpaOfJSectryFJzBKRrpP1
         J+Dg==
X-Forwarded-Encrypted: i=1; AL+hErG9ozcQ9weTtYLp8s7qFZRJNAS7P/CHCBPbhrkVjhfap0UfIwFFLjySTj6mFQS5nZfJS2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FsPHmPc5mZQ//VQZhUjuCZu75tBul2EOMkDqnYtUn0vYqgYfU
	45UbIJuefawI9x3MUsomi8MTB2aGY08rmXbmz1b5+FIG3LkGrTfMtHDvVMcksbRh7Yc=
X-Gm-Gg: AZFdTZe9ythzEqfZ5VLktwd9UgVI8LTAW824U70z+wiuoZ/XDxN7pS19zHk7D0Fb+7c
	rqdEwca6pg0GbrFaVtJ6FD9g8OibKEZtcZ8TSrlojlohnefUMcrpwKp2E8aqMHiBvt0gVaE3eWl
	fAnNdUllMKzxQXftyZwuMxKUMzms17B8KeVaAC1/MQrNlBs4dh/P5u3v3lQ9GlCx0yjrqwElTvU
	mp7k52PhWhwoxXCET3+oJdvCFpiemA+F3g+tb01exEHPabghv6jg8O0u42JaJcn9VZUWxHBDvyk
	Y1v+wAI4UoBX95J1/e+XeI6FdFZTa+9NFv5otEc+q5rC6R4/P1TknzLM+w7cM1Zae1JvFkvhUDO
	a3IHUEYX9DSJz0VEioDXABT6gzvQFVEGMj+C++g3XL7c4Hlw93QJKQg4vTYNPqwdILVfXCV4YLL
	vhrU9iQhamTmP/whs/iPCL5ilbOgxikCcDn6CHOP0f8C4CTmUbuxiwsjqReFv6EwV4lDhrRUTRM
	gxPpkWiIKa6KRGO1wU6V07JJewJhbKKBeOwpt9qiQD8g8xR4mVvNUpIOeVu9GLTyjcgEfIPNcc6
	Gt34l53QLD6fRbGN+Q//5gUyyD4qbgr5J+Fo6c6nQgHVtYoCC0ZH3mDylK4U
X-Received: by 2002:a05:600c:310e:b0:4bc:2ae7:6d9f with SMTP id 5b1f17b1804b1-4bc2ae77037mr70089565e9.24.1797029918886;
        Fri, 11 Dec 2026 14:58:38 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee10csm7938770f8f.3.2026.12.11.14.58.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:58:38 -0800 (PST)
Message-ID: <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
Date: Sat, 12 Dec 2026 00:58:37 +0200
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
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:24, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> 7. A JIT-generated direct-call image, built in kernel/bpf/mprog.c.
>>     Calling every member indirectly costs a retpoline or an IBT/FineIBT
>>     check per program. The image calls the members directly and stops
> 
>>    programs   C loop   direct-call image
>>           1   17.7 ns             9.6 ns
>>           2   30.0 ns            13.4 ns
>>           4   65.2 ns            21.3 ns
>>           6   95.1 ns            30.3 ns
>>
>> A single legacy program without the wrapper costs 3.3 ns, unchanged by
> 
> multi-prog xdp prog is a neat way to implement mprog,
> but do we really need an image? can you benchmark diff below?
> It's a loop over progs, but it's simpler and maybe perf is similar?
> 
> XDP has the dispatcher for direct calls. The C loop uses it already:
> 
>    act = __bpf_prog_run(snapshot->progs[i], ctx, BPF_DISPATCHER_FUNC(xdp));
> 
> But nothing calls bpf_prog_change_xdp(NULL, member).
> So every member misses in the dispatcher and takes the retpoline.
> The cost of one prog, from your numbers:
> 
>    call                          ns per prog
>    ----------------------------  ------------------------
>    dispatcher miss (C loop)      (95.1 - 17.7) / 5 = 15.5
>    image                         (30.3 -  9.6) / 5 =  4.1
>    dispatcher hit (legacy prog)                       3.3
> 
> Also every device takes two dispatcher slots: the wrapper and the image.
> BPF_DISPATCHER_MAX is 48, so one prog on 24 veths fills the dispatcher.
> Today that takes one slot. With the diff below it takes two.
> 
> Lets add the members to the dispatcher.
> Then the wrapper can walk bpf_mprog_entry like tcx_run() does.
> No need for patches 4 and 5 and the snapshots.
> 

You're right that the members miss the dispatcher so the cover
compared the image with the worst case. I measured your loop with the
members registered same setup (ns per packet, 1/2/4/6 programs):

   loop, members in dispatcher   9.0  13.4  22.1  31.1
   v1 image                     10.8  14.3  21.8  29.6
   image w/o redirect clear      9.0  10.9  15.2  19.0

(note that the gap grows with the number of programs)
  
So against v1 the loop matches but v1's image paid a call to
xdp_clear_redirect() per member. Without it the image costs ~2ns
per extra program against ~4.4 for the loop (the loop goes through
the dispatcher function, its static call and compare tree for every
member and it depends on free dispatcher slots, once those run out
it costs 15.6/26.1/47.4/69.1)
  
I think v2 should keep the image and take the rest - the query reports
only the links with no mode, BPF_XDP_LEGACY_PROG, the query helper patch and
the CAP_NET_ADMIN check are gone, xdp_clear_redirect is dropped,
XDP_NEXT is accepted as the bpf_redirect_map fallback and the
chain is freed when removing the wrapper fails. If you'd still rather
start without the image, I can drop patches 4,5 and the snapshots and
bring it back together with tcx/netkit.

Cheers,
  Nik

