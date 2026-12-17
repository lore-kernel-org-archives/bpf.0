Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488786;
	b=gzNKdEavqXaCtf4DMuq4aulbZlIksR9QJ4q1oq7VpVWZY4/Lt5cx//rScQG21/Lg69aX
	 HC/Sw3Ww92PiuNoGJ724uV9Y6V0L5Ozvlx+1ZNlyhSVN6fM/QpapaK2BD3+Cu3/JmPEGX
	 kTEYI7DPs1yPP8yAyjXBvCfcm1N8ezWb6yhPvOMwgUHgCwdxkDDDToqmYKQphxvOxXf+0
	 5XxGFAqGPPRrU+7XHZ0b1LQJzp4PmMwWTmwyiDtrxQU/qC8w6ZYI6ov9+/HeA6FUpH8E/
	 TfbjgINhcdewWhPS3r2RftY9xPeLuALkFsjLFJFCpiU6deQyoFEspcqcU20k6+D3B3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
	b=WI9ST46AkxhgAtHUYSSAkpL4lm0/+syivTgXjjgu59o+2EtXZyJ/oBRu6V9j6eMhk/xi
	 49vCFXC/jiMZLFubq1mguJf8QaJqBBfo1UG2wZ2nrCwOwJkGS1zgg0tnAHY55hBgykjf2
	 hCVZdC1eT43s0kjavc6vity0LNzToX4ykARZmJyekYk9HESp2+J6i+l7p2b1MrK0YMx3t
	 rSpmlPCDCE+BWtlLUmTJdz7QBuZMC0xiO7QIfdP73zIW1mE6F6L2HHORdQ6MGkbmzHlMs
	 eM/mumxRVymcUqfZ5cTLQHWhfLoQKY/6qHsK/FvO/MVayhrV7BP5H5yVDV0l9fqirdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FLuPya9J;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E427A606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E427A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FLuPya9J
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so2674675e9.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797488784; x=1798093584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
        b=FLuPya9JDJBPO/mfXmFpfZPSmGm42zIaw1IOTDcZNHDe6suOqPZxjINRc8YGv2Be4U
         rcojonZgWgAnkTxfKsVivcSnJpQI50sYZctGYI0JSOHdHfbPjsD3KnnD89gsBIMVAo7Y
         uc59UeCcMUtcmYu6J5L1DuuAdWyJDCketymfjjsqRwZYLAYBeDYhB30m2QyDkTWYyUzw
         uua56qAGcaOcQjzifuBoF8+Wu/r/QWW872EGM18vA70WLsd0u9659OYY7Y5faxpuNSHt
         nfuyXGi0r/A6RY3cubGv02W7yxYArNHPfA9HTiV3jRnwjqSdOtnQIZ6R2VZk1au8ycm9
         rxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488784; x=1798093584;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
        b=OXR/P+Uo0ATFxf9KnZadnXEjVmpFY4bqjqoWP9Ay0ZwiUfDYOHK7i9yRHVOWzDB6uX
         RCoevbv/atwXZ04X4RHbwkuhsCVPOsCjEEuGXe2SbGX31pQffuSU08Twk48rKJBqKq/7
         Q8CV8UuoB1aVyYiXa6D/+SBa9n1L9suHYzpdTrYa9HJrYhojYoEquwCuiah0d5GdPVw5
         VKJXeAMPWgFxAH+HNvN8uoO1VBfUzAySw4vcMy5VoXspuyVLvyoS8M97Li0pyz0t5t/D
         /Ia1gcqO5WuIvSsPgqRm1Eo2RAyW0tRaasf71pQOE8v7JkGWNgMmMn7LDwJOFZpwCzhH
         IGqg==
X-Forwarded-Encrypted: i=1; AL+hErHVSOkILscqiQ6Hc5NVP1SzN0yULyHKhOKfutgZ6N9EwNvnegxmZ59/SKd9KP2KaF/DOpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1yoa3z0FXIKQMCvOWtKjfVZbhMFGlwco0fw9LH9gJOY5HaWbr
	d2OjCLTd5CWXlcWxQWoo4cq0kbBAd1GW0LqqRQYmrI0jxuPbVRHdrZXz1KCZAhVTozM=
X-Gm-Gg: AZFdTZewB9iZGSMnTmG6TT1dpZJxBolEQBqxrXO407//lw/E0t7nj2HMG5ONKjF7bBn
	GAzzQJn0AYbrH3QgA5Ha6dnn9rYIqsFO4w1yCmwpq8enDHzdUFPwu8RNyidpr2GHshgwcTMZIPV
	Wa76Z7xXlJN68SFywKGZECPWDFhHDkKfJ7xIg49XHFoohKCbGDKhf6Jeh8aGZUSS5tODYZ0iKNQ
	r1xRyqbSyZAjw2Nbv8rRA0UtSEtjrQWUdj3vnYbSwRzKrFG2O+l86rYfTgbMTkjMOZHNDdTlvtn
	6P0l6gawGLY67LVH797gLevYVBdjUOSJcuPNYqPigAt6h6MoE3jPcDxIL4bHmOVhuEEl6LkdRVR
	Mqy3DbDpcvmktF862NSXeojIcmY4x0bajB4ZJupapW7kQyYnb+XTmiHwTpe292U8RFfYkSTBfIM
	dvnd/EpYzCjJ4h+C2y6uqwuKLn4em+8e5hpqIr7xagy1ZgggfNdzyFZKjNdlgIbH3jisFleN+D8
	H+vqkmZe4xzihKKzMRBfdQjF9TMqoDXI9pAoRmGIj6wq+TPb4Wx0OwiCRXgqV/OSFC1+b/tIKFN
	/5MiHu0u83VbQLpf468P14+qVIcHmj0Q24RR9s3WXC+sr/HZOlbBGQ/KJ6pqEITxJQ19N+I0KwZ
	SndvMQQ==
X-Received: by 2002:a05:600c:4689:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd9e0b3dfbmr14309395e9.6.1797488784371;
        Wed, 16 Dec 2026 22:26:24 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm153105485e9.10.2026.12.16.22.26.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:26:23 -0800 (PST)
Message-ID: <1a7e53be-9f55-4748-9042-58da8ff8437a@blackwall.org>
Date: Thu, 17 Dec 2026 08:26:22 +0200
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
Subject: Re: [PATCH bpf-next v2 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <DNMQG27LWS1V.F8JKOY7810LN@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNMQG27LWS1V.F8JKOY7810LN@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 06:45, Alexei Starovoitov wrote:
> On Sun, Dec 13, 2026 at 01:13 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> 3. A wrapper program installed through XDP_SETUP_PROG.
>>     Drivers see one ordinary XDP program, so no driver changes are
>>     needed, stacked devices such as bonds propagate it unchanged, and
>>     driver reference counting stays the same. The chain state is
> 
> It's close, but I can't apply v2. It has a use after free in two places.
> Today a bond slave holds a reference to the prog that it runs.
> With the series it holds the wrapper, but not the progs in it.
> 
> In patch 6 xdp_mprog_reinstall() leaves chain->legacy set.
> With veth0 in bond1 and bond1 in bond0:
> 
>    attach legacy prog and a link to bond0  veth0 runs the wrapper
>    attach generic prog to veth0
>    ip link set bond1 nomaster
>      bond_xdp_set(bond1, NULL)             fails, veth0 keeps the wrapper
>    close(link_fd)
>      xdp_mprog_reinstall(bond0)            chain->legacy stays
>    ip link set bond0 xdp off               frees the legacy prog
>    xdp_mprog_run() on veth0                calls the freed prog
> 
> net-next refuses the 2nd step. There the bug needs a driver error,
> like -ENOMEM in mlx5e_xdp_set().
> 
> In patch 5 out_free leaves the prog in chain->entry:
> 
>    xdp_mprog_attach_link(bond0)
>      xdp_mprog_commit()                    chain->entry = { prog }
>      bond_xdp_set(bond0, wrapper)
>        mlx5e_xdp_set(eth0, wrapper)        ok
>        mlx5e_xdp_set(eth1, wrapper)        fails
>        mlx5e_xdp_set(eth0, NULL)           fails, eth0 keeps the wrapper
>      bpf_prog_put(wrapper)                 chain->entry stays
>    close(prog_fd)                          frees the prog
>    xdp_mprog_run() on eth0                 calls the freed prog
> 
> Lets clear both pointers in xdp_mprog_free() and call it on every path.
> 

Oops, nice catch!

>> 4. The legacy program keeps a dedicated slot and runs last.
> 
> Patch 6 also needs a barrier. Nothing orders these two stores:
> 
>    xdp_mprog_install()
>      RCU_INIT_POINTER(chain->legacy, legacy);
>      gve_set_xdp()
>        WRITE_ONCE(priv->xdp_prog, wrapper);
> 
> On arm64 rx can see the wrapper with chain->legacy == NULL.
> Then XDP_NEXT becomes XDP_PASS and the packet skips the legacy prog.
> 

ack

>> 7. Fragment support is fixed per native chain.
> 
> Say one app attaches SEC("xdp"). The next app gets EINVAL for
> SEC("xdp.frags"), even with MTU 1500.
> It doesn't block the series. It can be a follow up.
> 
>> The series applies to bpf-next and merges with net-next without
>> conflicts. It depends on 3f2be05c96ef ("bpf: Add syscall common attrs
> 
> Patches 1, 2 and 4-8 touch net/core. They still need netdev acks.

Yeah, I've CCed netdev@ and folks. I'll widen the list. Hopefully someone will have
time to review the set.

> 
> Pls fold the diff below into patches 5 and 6.
> 

I'll test it out and prepare v3. Thanks!

> 
> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> index 85c1779..1455f14 100644
> --- a/net/core/xdp_mprog.c
> +++ b/net/core/xdp_mprog.c
> @@ -128,12 +128,13 @@ static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
>   
>   	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
>   					    prog->aux->xdp_has_frags;
> -	RCU_INIT_POINTER(chain->legacy, legacy);
> +	xdp_mprog_set_tail(chain, legacy);
> +	/* Some drivers publish the wrapper with WRITE_ONCE(). */
> +	smp_wmb();
>   	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
>   			    flags, chain->wrapper);
>   	if (err)
>   		return err;
> -	bpf_prog_change_xdp(NULL, legacy);
>   	dev->xdp_state[mode].mprog = chain;
>   	return 0;
>   }
> @@ -145,6 +146,11 @@ static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
>   	const struct bpf_mprog_fp *fp;
>   	struct bpf_prog *prog;
>   
> +	if (rcu_access_pointer(chain->legacy)) {
> +		/* Packets in flight must not skip the legacy prog. */
> +		synchronize_net();
> +		xdp_mprog_set_tail(chain, NULL);
> +	}
>   	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);
>   	bpf_mprog_foreach_prog(entry, fp, prog)
>   		bpf_prog_change_xdp(prog, NULL);
> @@ -264,17 +270,17 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
>   	if (err)
>   		goto out_free;
>   	xdp_mprog_commit(chain, entry, entry_new);
> +	bpf_prog_change_xdp(NULL, prog);
>   	if (new_chain) {
>   		err = xdp_mprog_install(dev, mode, chain, prog, legacy, extack);
>   		if (err)
>   			goto out_free;
>   	}
> -	bpf_prog_change_xdp(NULL, prog);
>   	return 0;
>   
>   out_free:
>   	if (new_chain)
> -		bpf_prog_put(chain->wrapper);
> +		xdp_mprog_free(dev, mode, chain);
>   	return err;
>   }
>   
> @@ -290,7 +296,6 @@ static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode mode,
>   			    prog);
>   	if (err)
>   		return err;
> -	bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL);
>   	xdp_mprog_free(dev, mode, chain);
>   	return 0;
>   }
> 
> pw-bot: cr

