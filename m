Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212300;
	b=B3OrUzC0FCty4Tu1rReYydVhtkjwuKjN9ds8CNG1UYKdymrsegE2G7OJAoGGPB1+KEZR
	 rELNmrDQo2NEW1b6ck2CyWiieopfovy5TDRSi2u9s/rLSmTW3ILVZI7vIUXNz30XJcMSw
	 OZgzOg/5z+90ix1mGS+ABMKfLpjPGm02RFRKTABtX2c9tEulFDZx+OKphJyzfGpgz0KCT
	 TajNysRZgf5ooBpxOd88L+Ipd1pgxstewSUpF+0nwdn0Q9xcS97m7HyWSVLegMhRKA5i0
	 GHFjBFWqdbG379rxowebKOkeNm0oTM2lPCQIRvdnd8HryLKq32CccUTlwHMQdgH7d8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212300;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Subjckqnk5Vh2Ohok+1+il6FfHG6yuNKhvco+kcRnBw=;
	b=lYAKcaNGFxQ6Be1xFgrD0c6CF7ukBmis81GfQHQ8kitxbU84gL7KZ8eniq/pIjQEBCTb
	 +z19Nq1s0iCGjJeKMNUHVre9XHXUKCTojjCq12W0l6OUv3mYCxKQOYGGVyRUVu1brI1d7
	 FyUdP9qZrGJa5r5ocMDZr/E6N5Ob9FZg6X3SGQF8/XIBgS11TjINrcBwd4qEKJNPmYyMu
	 ZE4ikYRTEtmYbxy1j3JVkG5r7hZ+hfedpiCDCwCbo+MO3xxF0wv8lUfW+cuLUu5/s65ZR
	 kJ2lFhTzQxzYFRXpwoRstqTBaJaWGe3h6Ib9eZQuPWk4D4jtDSLblTS9Qh6QM1l5cUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TMS8NwtP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A+r1Apbu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D5E606A6A2
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 11:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D5E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TMS8NwtP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A+r1Apbu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796212297;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Subjckqnk5Vh2Ohok+1+il6FfHG6yuNKhvco+kcRnBw=;
	b=TMS8NwtPTno7nIckIV0GkOY/QrJbut2c8BMN4ad2bXYpKj9vlXGyDh01nnF+pThp+SP3dE
	ZLQxRCfTs7JIA5oHY6K7R7fGzCjH8mn2B1SxH7oPrC3pWw9y05tY5y2SG8apswAfaozcri
	xBLk9QQHsUZPxziWPEvT1dElgHF4JcU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-4RqIrckAN0K9x_ovSGOALA-1; Wed, 2 Dec 2026 11:51:34 +0000
X-MC-Unique: 4RqIrckAN0K9x_ovSGOALA-1
X-Mimecast-MFC-AGG-ID: 4RqIrckAN0K9x_ovSGOALA_1796212293
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso108865995e9.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 03:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796212293; x=1796817093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Subjckqnk5Vh2Ohok+1+il6FfHG6yuNKhvco+kcRnBw=;
        b=A+r1ApbuTue6GMMUrrBguxFM0KSdHOIvHOiORCB1BAZ94+LrVpfeGf53zblmIOpi1I
         EicO7Xcw5rrAsJCrmQQWEdLq4XvhAttwo64QPslSZtNS7oFOpW4p//umkfb85FXUh7bn
         E15x+6DSPldzTgXie0CscuuekTRYV5UXZDoYqmsUBN5BjxImb949wvluTdvRDIEI1YA6
         qpP0YnhRA74Nw3Piwml4LmnvN9XMinli21WP69LQaNzNDol3bWaWl46KwOtnCVKsvGdo
         bL+JnsxUgJ9t4541R1/5eMN/p6vYkEIx4JGTxnk9FE1nywavgsSXn0TGDslN4G3dYDqp
         ykHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212293; x=1796817093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Subjckqnk5Vh2Ohok+1+il6FfHG6yuNKhvco+kcRnBw=;
        b=DoMsbiUh+G5F4c9tuPxO3k9PX+eZzh0qH+dthk4nmFjuqBCwmEbfZWYsyzNzuW+WDW
         7oXHSq2Y5Z5uvs8wn+OpzecU39+US/yaZnv8Dh3BBuLjAAwFb+2vyaklbfZYJOAIHbz1
         ew+ApP8vjrjOHu4f5sqFLQ0CFujbdBv0oa1sxRNHlXcpdS58zZorIr9xKU2FLvCyV0Co
         V9TXNkia+sr3j6TmLi0ulwuwa/PqRnfoZYhVURSB8B6FFp8Xl0Wgmcb1FmBnCJsCj7tW
         heBnriRf8jokL2jcurY8wRUXTS8ubrzv3VKUcBqlizne4EpxQWu9eWYLGHO0EydtGjx9
         PyIw==
X-Forwarded-Encrypted: i=1; AL+hErEPORNZhPiu8oKGKVijmyq8cL8gwwEfCJ6W/K9hYEPrOTAvc4rdt0gf4uPOX8vI5AWIIvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tKe9eeujdkn7wXbIZ2iLvIbKdhBNpwyikbyAcF3A5gD4rTgkn
	tNctxsww7yrvFTxmCEMNuy88C5gwV1Od+OEdxTzFpJthNw6vnMff4OIPeU4IDEOr4xzEgPWRvS+
	wQ6sy30asU94mMRr8r5pF3AGHWfnfu/TIm9rblSbjHQX9hhubyym4Zg==
X-Gm-Gg: AZFdTZcfyNwvZyIitlwpNSQFvopXM8lpqa9KARH3jwCB3y3SqoAGknv1HsNM/maaLZa
	qOkNDplIwAcAsqYjGQLVujglKfPSuYzkOE4C+nMbTRcYi+IlMGQJ0GinGTkZm54w+A81PH1f1pm
	xjjtyLW3ntQOsL9JH6xaz/dU780qIwGU5SERXW2/h8QU+wHhYevWs52zGlJwn9+ZjiwrCSA0SR4
	b0/QzX/7gUcFiShntT2+uTa8CxHqL8LLGK6CigU9padxEt7w+zCrerjAzPcP6GFL9O7nfTzsyUw
	6a2VvxjewmZnlkDUnDpwP9xkaRunmmyvvQfbJoifW7DFB6LJOoUSyPQ2kI7M1STrW6dJEELBZBy
	mQVevA4hF0WbmDkknaL8jv5eK6ygclBh+GpC+xLJBL7m91Y+bBbGUZdifN6uVoVhPLi8aApxxRw
	3nr5XNNHiwE5LmYNBNPvtrij8bTN84QkCMlVLtKhqz3xM=
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr962667835e9.15.1796212293106;
        Wed, 02 Dec 2026 03:51:33 -0800 (PST)
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr962667295e9.15.1796212292638;
        Wed, 02 Dec 2026 03:51:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1262498745e9.11.2026.12.02.03.51.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:51:32 -0800 (PST)
Message-ID: <1323c2e2-02ab-42b1-8bee-57a61d7a9e40@redhat.com>
Date: Wed, 2 Dec 2026 12:51:30 +0100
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
Subject: Re: [PATCH net v3] net: xdp: fix generic XDP on skbs without an
 Ethernet header
To: Jiayuan Chen <jiayuan.chen@linux.dev>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kennethbwlee@snu.ac.kr, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, kuniyu@google.com, wang.zhan@smartx.com,
 mkarsten@uwaterloo.ca, bpf@vger.kernel.org
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
 <179561685970.3135.9452194614168004635@kernel.org>
 <675a13e9-ed23-4a73-8d09-28517c377353@linux.dev>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <675a13e9-ed23-4a73-8d09-28517c377353@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/26/26 03:16, Jiayuan Chen wrote:
> 
> 
> On 11/25/26 10:27 PM, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 2 · Low: 1
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] dev_xdp_attach() (net/core/dev.c) now rejects every
>>    XDP_MODE_SKB attach with -EOPNOTSUPP when dev->type is neither…
>> - [Medium] The new early return in netif_receive_generic_xdp() (`if
>>    (skb->data - skb_mac_header(skb) != ETH_HLEN) return XDP_PASS;`) skips…
>> - [Low] Documentation/networking/af_xdp.rst (around line 86) says XDP_SKB
>>    mode, which is used when the driver has no XDP support or XDP_SKB is…
>>
>> --
>>
>> net: xdp: fix generic XDP on skbs without an Ethernet header
>>
>> The patch refuses to attach a generic XDP program to a device that is
>> neither ARPHRD_ETHER nor ARPHRD_LOOPBACK. It also skips the generic XDP
>> program at runtime for any skb whose mac header is not exactly ETH_HLEN
>> bytes. The goal is to fix a WARN in skb_vlan_push() that comes from the
>> Ethernet header fixup in bpf_prog_run_generic_xdp() on L3 devices such as
>> sit0.
>>
>> Closes: https://lore.kernel.org/bpf/20260812043643.808295-1-kennethbwlee@snu.ac.kr/
>>
>>> diff --git a/net/core/dev.c b/net/core/dev.c
>>> index cd0796a1dbfdf..a9ef193967bab 100644
>>> --- a/net/core/dev.c
>>> +++ b/net/core/dev.c
>>> @@ -5825,6 +5825,10 @@ static u32 netif_receive_generic_xdp(struct sk_buff **pskb,
>>>   	if (skb_is_redirected(skb))
>>>   		return XDP_PASS;
>>>   
>>> +	/* XDP is Ethernet only, skip skbs without an Ethernet header. */
>>> +	if (skb->data - skb_mac_header(skb) != ETH_HLEN)
>>> +		return XDP_PASS;
>>
>> [Severity: Medium]
>> Can this silently skip a program that was attached successfully to an
>> ARPHRD_ETHER device?
>>
>> Take a VLAN device with reorder_hdr off. Its type is ARPHRD_ETHER and it
>> has no ndo_bpf, so dev_xdp_attach() defaults to XDP_MODE_SKB and accepts
>> the program. On receive, vlan_do_receive() does this:
>>
>> net/8021q/vlan_core.c:vlan_do_receive() {
>>      ...
>> 	if (!(READ_ONCE(vlan_dev_priv(vlan_dev)->flags) & VLAN_FLAG_REORDER_HDR) &&
>> 	    ...
>> 		skb_push(skb, offset);
>> 		skb = *skbp = vlan_insert_inner_tag(skb, skb->vlan_proto,
>> 						    skb->vlan_tci, skb->mac_len);
>> 		...
>> 		skb_pull(skb, offset + VLAN_HLEN);
>> 		skb_reset_mac_len(skb);
>> 	}
>>      ...
>> }
>>
>> That leaves skb->data - skb_mac_header(skb) == 18. Then
>> __netif_receive_skb_core() jumps to another_round and calls
>> do_xdp_generic() with the VLAN device's program. The new check returns
>> XDP_PASS for every packet.
>>
>> Before this patch the program ran on the full Ethernet+VLAN frame, so
>> read-only filters and XDP_DROP filters worked. reorder_hdr can be toggled
>> at runtime, so a filter that is already attached could stop being
>> enforced. Nothing reports this: no warning, no extack and no tracepoint.
>>
>> The commit message justifies the runtime check only by dev->type changing
>> after attach. The VLAN effect appears only in the v2->v3 note below the
>> --- line, and that note won't be kept when the patch is applied.
>>
>> Would it make sense to warn once here, or to reject the attach, and to
>> describe this in the commit message?
>>
> 
> 
> 
> This is on purpose. The direction from the maintainers on v1 was that
> XDP is Ethernet only, so generic XDP only handles skbs with an ETH_HLEN
> mac header. v2 tried to let this VLAN case through, and the review on
> v2 asked to skip it too, because the fixup after the program is wrong
> for it.
> 
> v1: https://lore.kernel.org/netdev/20260813113229.381136-1-jiayuan.chen@linux.dev/
> 
>> A separate point: bpf_xdp_link_update() calls dev_xdp_install() directly:
>>
>> net/core/dev.c:bpf_xdp_link_update() {
>>      ...
>> 	mode = dev_xdp_mode(xdp_link->dev, xdp_link->flags);
>> 	bpf_op = dev_xdp_bpf_op(xdp_link->dev, mode);
>> 	err = dev_xdp_install(xdp_link->dev, mode, bpf_op, NULL,
>> 			      xdp_link->flags, new_prog);
>>      ...
>> }
>>
>> This path never reaches the new dev->type check in dev_xdp_attach(). The
>> device type can change after the link is created, for example through
>> bond/team port enslavement or TUNSETLINK. In that case the link update
>> still succeeds, and the new program never runs either.
>>
>> Is this inconsistency intended?
> 
> 
> Yes. dev->type can change after attach anyway, the run time check is
> what covers it.
> 
>>
>> [ ... ]
>>
>>> @@ -10775,6 +10779,12 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
>>>   			NL_SET_ERR_MSG(extack, "XDP program already attached");
>>>   			return -EBUSY;
>>>   		}
>>> +		/* lo is ARPHRD_LOOPBACK but uses Ethernet framing. */
>>> +		if (mode == XDP_MODE_SKB && dev->type != ARPHRD_ETHER &&
>>> +		    dev->type != ARPHRD_LOOPBACK) {
>>> +			NL_SET_ERR_MSG(extack, "Generic XDP only supports Ethernet devices");
>>> +			return -EOPNOTSUPP;
>>> +		}
>>
>> [Severity: Medium]
>> Does this break existing generic XDP users on L3 devices?
> 
> Yes, that is the direction from the maintainers on v1: XDP is Ethernet
> only, and BPF on L3 devices should be attached at TC instead.
Given the behavior change, I'm moving this patch to net-next. I know
Jakub suggested the exact opposite in v1, but nowadays we are try
to shrinking the amount of changes landing into 'net'.

/P


