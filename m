Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026498;
	b=Lt07eOI4QY36Qn4eWh1KyNJ+0LHZ8eT5Je8QPOKKq5D4SFvTkfTzkPF+b02xB4HhaRni
	 yVVI/cr7KXpjS+0Z69Bk4yuoOcnzHFDpZtsJd4a9guxOr/2TBIBB7uaO5/9cLoNnQ7n/a
	 8goEngzd9WyXhL+UO0gtcwvclW3nH/Ha7VM/GwKfy2P+kH7tXLib4dia/QtZ4ULCspZ7G
	 4kYGohL7znS8uOOWzDIystp9fPzvVIjmXYNhLuoFRZio9P8iGYT6KByZwHzwV5eHEvWlE
	 Eg19N8foxeUAtkZQqD01yJeYYNCluKBx61XSBQoKZ8iFBEyD9YVdgFq5cu2JfeVrosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
	b=L0GysYB5KMnYSiTCm2NWb5v5xhSZWF1qa1YrR+9576NuAKSnhK4T4bGKiajF3BO1xHTC
	 fFlCMliP2Qn0CbevIA3/kC0hzsB92oomLrAopD7jDnJm6oc+oOxGRuu+bBTHctnUusVfG
	 PzeRKU9EhtAxQlMVcq8RM95VdeA8qhI/e1JtfFYYscGU6QGL+SgzhN6NIIYU4RVsJAUQw
	 Oub+KGYvYtgPqw0tWBeo+0NjlICY5pSzbnoaQXW8uCkFtbvQgHRGSej361tcIhiZ/tLmc
	 NJu8iDIVx6AloLuBynrEoF3IQqfKvqEtN54a7BxBVMdE4EaAxVrNkgrFZQ289LuiP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=jnRD9Vv2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DED4606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 22:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DED4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=jnRD9Vv2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so11357995e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026497; x=1797631297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
        b=jnRD9Vv287hm7hOOjl2W5wsdjZ0TIL/QUTTnNh+eyeMDNVu8SW/YZBCs4FVU+wXXwb
         pthLqF0PA7LyDwttO+gARxavbppNPz98pyb4bXLkGdR3vjdh0NOHe+XmBlxiGfroPHY8
         N1Hz3o7FXf4sHhmXVKDIvrAQwQYlgURYU0HBe0v5fk1t1aOCcjQu7rMWOthErVUGhDuh
         RJzx+tvhZY0LyBUzdfWsh5rnBebGx+jSiNVEQR4EjNxEo6n8iqHJr2lXQKSuBqR9Ayke
         Idizh5YgCNpoh4jDMb8G7PFpFGM/Lgaq3Y5reMmCr66gyEa4S4Z7GTcITSb+MpvcuZbZ
         e2ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026497; x=1797631297;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
        b=oOYW3S3qskj4H09dx6YItlqV7TjTPb+Z3mQf1OiGmIzwxoanRM584uwZWeNhWfiK/o
         KVHzQPvxuUXVHg7H6l0S839Nxb2/LwFJauLGZ0xNcfgjBAYJ3m8ibLvb88Dyn4IrSCrF
         eEtGHSLWH5Jcx8rsY39yBPY4SaNECIv7AwRkmtjvhqt1FNWyoe0vl5wOUQoMaoPTfhGm
         GSD8wPJUYK6lglvd6r+PhM2Bt5J9/DQ4bAeX/P+zDU6WT4HcKV/bGGm7rZLDauffHq3/
         Uet4+esUj4yHCoKgTEzp1CmpH4vQUHHrnjdfuIgTZurKD7BWMNXhJ6xnD9dIE+M0FTcu
         kh0g==
X-Forwarded-Encrypted: i=1; AL+hErEpAXwZQ2YnuIVFrbGSFIoiU/gPeh6NRpvyD1bsRje2d65nX4AZr5u7yeSXFXptrzokHgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jykf5lqJ2Xc41KolmDIpZT9R6mt24/37d3t8cMJ7prJpcJ+Na
	NyWU1f2AkXcmp82IHOWaBG9vCApdxIHhcIFu4wxJQEomH5DiB0KCRZWfPDLlNPD/4KE=
X-Gm-Gg: AZFdTZfI/dcq8aw7dCjrWhNbSTs12Vi5pal9aiK4Y8xmZDgqMhav4Y+xKGRFseovIVg
	8sh43sg1kx53JYKwSvZ9O/s5NDOhmEQ2jm5FZm8WxjE8NnLw7nXwlUMNhZCC0/yAgkwIg8+OYWu
	jRXUzoqShPg5SW5OhK2cMd34ei4gks78ZfrOJPLk53kYu+Y51iQ2T2tIPJTMZvXPp4Akzpv4H2w
	WajeEkweboHoh+P5WLpD3hrRJ08yAGFh5J3ioVeZrpAu7um0S7TWtqeCi9J3oIF5T9YvRAJO8V5
	IxCCJWVJTA84pkDBP0K8hWVq8DNfnx7M/yTNTsrKlHjIVGMkK5FtyIu+02ZfBM09QbIyFb8gMqy
	o4kmpczm7CJmlf3O+Z8WvTSYDdM8sin5ZCUSBnKQFnqoMtIGUgwMPtNt3jFcKH67npwQY2zzfJX
	1BQSBWCf0730KKUw9DtIPNfphIGP3CzbQs2j7aWcn8XQYNWIFIYoE/2knxUI7fw+cNYXKWXlDnN
	zIZKgNhI3F4eJYiDHZGoZtMfLU9iH0fo6gJKIcN4DWbtPiwWzfbZsYyuhkh9tQ/eWyEIC6yg3mL
	Cu3bsXXcIMjqcE97NThowub427wUexIyYxJxqjnwH3i9q2ghmMgf0sLjsXg=
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr78935765e9.26.1797026496577;
        Fri, 11 Dec 2026 14:01:36 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm75444135e9.8.2026.12.11.14.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:01:36 -0800 (PST)
Message-ID: <df2a0955-ff85-4e89-8b78-b3d98b983618@blackwall.org>
Date: Sat, 12 Dec 2026 00:01:34 +0200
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
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-8-razor@blackwall.org>
 <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:17, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> @@ -6771,6 +6782,7 @@ enum xdp_action {
>>   	XDP_PASS,
>>   	XDP_TX,
>>   	XDP_REDIRECT,
>> +	XDP_NEXT,
> 
> An AF_XDP prog that shares the device will do:
> 
>    return bpf_redirect_map(&xsks, ctx->rx_queue_index, XDP_NEXT);
> 
> That drops every packet. XDP_NEXT == 5 and action_mask == 3 in
> 
>    if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask)))
>            return XDP_ABORTED;
> 
> Bit 2 of the flags is free.
> Should __bpf_xdp_redirect_map() accept XDP_NEXT too?
> 

Yes v2 accepts XDP_NEXT as the fallback (XDP_REDIRECT stays rejected)

>> +void xdp_clear_redirect(void)
>> +{
>> +	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
> 
> This will crash when a driver runs XDP without bpf_net_context.
> 'ethtool -G' on cpsw with rx traffic:
> 
>    cpsw_set_ringparam()          current->bpf_net_context == NULL
>      cpdma_chan_stop()           drains completed rx descriptors
>        cpsw_rx_handler()
>          xdp_mprog_run()         a member returns XDP_NEXT
>            xdp_clear_redirect()  NULL deref
> 
> Same in nicvf_handle_qs_err() and in mana_poll() from netpoll.
> A prog that returns XDP_PASS doesn't crash there today.
> 
> bpf_redirect() and bpf_redirect_map() overwrite the old target anyway.
> Pls drop xdp_clear_redirect().
> 

Right, the redirect helpers check bpf_net_ctx_get and this doesn't.
Will be dropped for v2.

>> +	if (xdp_mprog_uninstall(dev, mode, NULL)) {
>> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
>> +		return;
>> +	}
> 
> An error doesn't mean that the driver still has the wrapper.
> ice drops the prog first and can fail after that:
> 
>    close(last link)
>      ice_destroy_xdp_rings()
>        ice_vsi_assign_bpf_prog(vsi, NULL)
>        ice_cfg_vsi_lan()         fails, xdp_state[mode].mprog stays set
>    BPF_LINK_CREATE
>      xdp_mprog_attach_link()     new_chain == false, no XDP_SETUP_PROG
> 
> The attach succeeds, but the prog never sees a packet.
> Pls clear the state on error too, like dev_xdp_detach_link() does.
> 

Ack, v2 clears it on error. A driver that still holds the wrapper passes every packet.


