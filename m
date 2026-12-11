Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994932;
	b=ed/NT3iPwoN3DlW9cJaG/QYu7nFEfRLPEwrGiDRh0g1veFuAgwAgKoUrWQhhwjB4Lk4j
	 NAeCs7QwwCpB/plprROpgAjJwBYQKkq5AwizVMU+KndvxPaHkbae7vzsn7QFRzb0F+KFw
	 MiuApLe4Cqs74uSjza358cZ1VSL/o35jHQM5p51T6g3SOEwEulTR480BUeqnZKUvPuBO3
	 +PEsDKqXR0M+Xe3CbW+bI92w+tXYX3hlYJkhXZoAOMNE1I/VLhnWPXVA1uDyka9PNl359
	 OfoAb66oUdjFu49OwuqQ5bLjru///SVil5/vtl8Zx4vrakWA3HpvRMhZpai7qiHEzfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
	b=GnEvvbMj+1NBJ4Vk59UZRiZ7pzPnqImAsqAZ+/xnF3OrLayOHpZqz14YdVGykepO22qk
	 tX02VPSbKgrFdWVPZmmfTe5heIqq485fw6xCfUl9G11f0+msBF7xgy0nrTfXiCzVeGdMy
	 F1CcUfQNA4xNOVrSUtdNXuqPBk0zGBqL8hvcbJoPb9yjHQp+iuJnP3XEIssGparlYEHL3
	 +bf35CazYV7FV1CMd+znwMHPSDCoOhmjyZbz0vrIMFO62eKsmVNIBNIFvvsQQT8BjYz6G
	 SrTQ5Qg2FvvDZj8A92UKuRB0RadTOBKJw8rwpBzg6d5Z+WAW36eleJ+aW1k/qVFwtKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LTV4bmNL;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385B5606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LTV4bmNL
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39f43238fso403131e87.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796994930; x=1797599730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
        b=LTV4bmNL4UQpJuTMdXZjA6+zC7BVWAHuwMNX7puAm58vJxT3/kXjwOILZF+mKjtkRp
         UzxYGeyo0ZWcKbdDgNI5Ayv3E2WeyNYggj7cV3noWMew1/wU4vCUsjGqnxYSH8HbMCG2
         hALGbBGdSDMMVzMYzcuCAi6CM7uA+4mvOyLtwclljIxJ5E6Okc0BasgRGIbB0vRkxqBI
         U8ffoK63NEkIuw2zGh5EqFf248xXIOm3wJXMQlDnuAfJV6tuLmFovUQfgGyBzIupp6jG
         BRMMbg3dCbcisREiCEWUMMFGx4vSrN/pWm4qbOWf0l0exCqMeYL+jxVB9wNibDfGPERo
         OdSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994930; x=1797599730;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
        b=CgoYteiKrRr+YJO15/tUhlFuRwIdq1+YfmUt2ifOE3E+TBvu1aMO9d0alB2XQ1Fkco
         FSGoZJ61ySLWPHzSdyt/ioURl0Z5NSH/BBjtaYvnhx21yPVZNgUqsCpy50k6lBzy83Wp
         9OgK/J7OX/cuH+dmo+S1RdfB4khuEvDLF07u59AQ/RZXg1UjQAYh3zNiX/S3TIL7ppwV
         lzfkk8t04u5Gk64/ADHqgIONKnp/g3D0IwxclQBFIMKVjvhhhll9TTxZzjmJpLIqFK96
         q2dz9y2n3q+aJgvl4CAvHBvwxuHxZAbFxPKGVx2ttm0dbrXOXveNdhIiK8Qk2deE2GJD
         dF7g==
X-Forwarded-Encrypted: i=1; AL+hErG89cfvqXWuCUxwN9XkLL06z5eGzYs997zrX9+WbBtBuEQ0+vB5pWbSQLf8nYmczxtDMe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgF3NJbrb1F5dPCDidPBEkjWEpkkrQp6sOnyQ29qv0kXZJ63Rh
	pXxjfaMvbtYbVUvMxyJR4/SmFBpzke2XrBRQS2egFICJmi7rBoa1U8/3heags3gnRBMMVSftshA
	BU0L9BvI=
X-Gm-Gg: AZFdTZc4L0/KPXmU7RWBTg/uZDkGPJMBhqRqFRhlNNWJpR77JyzR2T1RHjYx/h3o29V
	Ut5izmV5M0JBy4SBmqN26zukXlAGnw1jxXri4P+4AZq4txXY0Ne2HuSpm0Eh3piSRBIA7cbmY1w
	a3ZYPybwU+IMNxQ+79r2UX8Js2+CWQEtgLjNqAGSveXRpw7IB3Hbio2/uC3C7mjHrCjm2H+jtkr
	2exVRgli+A6UUNf6xzhbAcK3FVHpd3Qk+DpOeqr3phHV9Pd4h7fX5XnnTv32dwwQFETudWdpigt
	eH/KRWER5Xenkip9psl/g02EGV+4DpnHYnCo3o6jdhxRzAAtKxp3QijewoW/m91w4+cMIPK9bxC
	7fpg5RKFmQs/8B3r+xPWP6fGCFm7aRExwahi0cEMYcRwWo/EGerLH6GbVbJcSQlnvDP/2J5FC2I
	7wJcIQcoE9uWplaQjDJMEFQZ70qARAeP8wvGEZJ3vvwC7vpdoMj0oa1zZyA2u9IRB7a5B9qPXK8
	obVQFnrmG3c2jJ3L0aCEzoK+Tc2cvo8PlVkPE7ufmqSke6yCPC6nqpzO47WpZ/lUoitJtvzBHYo
	VDA1S/DpR+3S9t5pzBfwigDokQVQ++HqBF2AeJDxm4l3QigwssLY/Cs4c/g=
X-Received: by 2002:a05:6512:31c3:b0:5c3:a1b3:ccb with SMTP id 2adb3069b0e04-5c5055042demr689746e87.15.1796994930102;
        Fri, 11 Dec 2026 05:15:30 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b31361020asm3180051fa.9.2026.12.11.05.15.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:15:29 -0800 (PST)
Message-ID: <d7758815-f398-438b-a2df-9e7cdeb51b51@blackwall.org>
Date: Fri, 11 Dec 2026 15:15:28 +0200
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
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-8-razor@blackwall.org>
 <sashiko-outbox-263470@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263470@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: xdp_mprog_install() duplicates wrapper entries in XDP
>    BPF dispatcher
> - [Medium] net: xdp_mprog lifecycle runs multiple RCU waits and text
>    pokes under RTNL
> --
> 
> commit c59c5a8b8364348b07f56d44cb81c72df41578ef
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> net: support XDP multi links
> 
> This patch adds support for attaching multiple XDP programs to a device
> using BPF_XDP_INGRESS links.  Each device and mode runs the chain through
> a wrapper program installed via XDP_SETUP_PROG.
> 
>> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
>> new file mode 100644
>> index 0000000000000..bc59e6045b0b3
>> --- /dev/null
>> +++ b/net/core/xdp_mprog.c
> 
> [ ... ]
> 
>> +static void xdp_mprog_publish(struct xdp_mprog *chain,
>> +			      const struct xdp_mprog_snapshot *next)
>> +{
>> +	const struct xdp_mprog_snapshot *old;
>> +
>> +	old = rcu_replace_pointer_rtnl(chain->active, next);
>> +	if (old != &xdp_mprog_empty)
>> +		synchronize_net();
>> +	bpf_prog_change_xdp(old->image, next->image);
>> +	if (old->image)
>> +		bpf_mprog_image_free(old->image);
>> +}
> 
> [Severity: Medium]
> Can xdp_mprog_publish() cause O(N) rtnl_lock() stalls and cross-CPU IPI
> storms during batch device unregistration?
> 
> Because rtnl_lock() is held, synchronize_net() escalates to
> synchronize_rcu_expedited(), and bpf_prog_change_xdp() then runs a
> static_call text poke plus a full synchronize_rcu() in
> bpf_dispatcher_update().
> 
> During batch teardown (unregister_netdevice_many_notify() ->
> dev_xdp_uninstall() -> xdp_mprog_destroy()), each device runs up to three
> synchronous RCU waits and two text pokes under rtnl_lock(), stalling
> networking control-plane operations linearly with device count.
> 
> Every attach, update, and detach also pays both waits under rtnl_lock().
> Because bpf_mprog_image_free() defers freeing via call_rcu(), could
> snapshot slot reuse use polled RCU grace periods instead of calling
> synchronize_net() unconditionally?
> 

Attach and detach wait about as often as tcx and a legacy XDP attach.
Teardown is heavier - a dev with a chain pays up to three grace
periods where a legacy program shared by many devices pays almost
none. Deduplicating the wrapper entry removes one of them and I'll
look at batching the rest in teardown.

>> +
>> +static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
>> +			     struct xdp_mprog *chain,
>> +			     const struct xdp_mprog_snapshot *next,
>> +			     struct netlink_ext_ack *extack)
>> +{
>> +	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
>> +					   XDP_FLAGS_DRV_MODE;
>> +	int err;
>> +
>> +	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
>> +					    next->progs[0]->aux->xdp_has_frags;
>> +	/* RX can enter the wrapper before XDP_SETUP_PROG returns */
>> +	rcu_assign_pointer(chain->active, next);
>> +	err = dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
>> +			      flags, chain->wrapper);
>> +	if (err) {
>> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
>> +		return err;
>> +	}
>> +	bpf_prog_change_xdp(NULL, next->image);
>> +	dev->xdp_state[mode].mprog = chain;
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Does xdp_mprog_install() waste global XDP dispatcher slots by registering
> duplicate xdp_mprog_run entries for every device?
> 
> xdp_mprog_alloc() creates a distinct struct bpf_prog wrapper per device
> and mode, all sharing wrapper->bpf_func = xdp_mprog_run.
> xdp_mprog_install() registers both chain->wrapper (via dev_xdp_install())
> and next->image in the 48-slot XDP dispatcher.
> 
> bpf_dispatcher_find_prog() deduplicates only by struct bpf_prog pointer,
> and arch_prepare_bpf_dispatcher() emits identical function pointers
> without deduplication, so N devices consume 2*N slots.
> 
> At 24 interfaces, BPF_DISPATCHER_MAX is exhausted, demoting subsequent
> multi-link images and newly attached legacy XDP programs host-wide to a
> dispatcher miss and indirect call on every packet, while inflating branch
> depth and I-cache footprint even below that limit.
> 

Right, the wrapper entries are identical. The dispatcher is a cache
so a miss costs an indirect call but stays correct. Deduplicating
entries by bpf_func so all chains share one wrapper entry is a small
change which I'll include in the next revision.


