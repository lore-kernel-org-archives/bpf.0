Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534815;
	b=aeZMl2bYZfQ5P+7MkSvgAIJatptlN+xJpF4nBsMHcTOawHy8EmmnDNYk0mRvqJaSbMPm
	 72w8+i06f8idZCcicZniy24F9is/fi7k+lchPbLWAnuMJhKwhl1HEg1dH7mqh9BWMh22w
	 HrxFz8cenZL5nod6hISa5utofzYWbYST3pEXRbvQ4RSf+dwbOzsz49/mNn4Eq+w8Ul841
	 /XsRWk/tBIyqaQAdFuk0/nlELcgGct5GAPLD2OLivdTmwU9iSzP1c/jhxHbuL4tUDkWEW
	 sZHzqzIBIXB7jP0e0y1Dm1RcGMs2VbAwUFfyv5T6Q0oT/UyQhY7j7MBDOGG0W5dzy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
	b=N2HE3Ipv/B1xWLvJkbiWWqdCwYZXNJrTRSuSOv+ypmJvLouzlEF6Gln4fbXD4Qi9BZvt
	 e/X34w+YaB1Ubvo5UMyxFid5Mxi8hQuuUIRfP41rT8hbsVENPk3ZuhyptyaZdebTEdZcL
	 ul2C2G11K/+WP6ayYao/Es9uuguUqQEo7aNV9dkq9gefSy1MgZhp2MbAbbYRS/3moxNba
	 nPT2KyX/AsZmcuIumYlDI9/wJw56mymzapvS+9aiZaiXG6IdSFk3MKNbP2O2hg0fh+UT0
	 aKtMbjuoYp7vIIqWAwPlksPmbZWpTQijVSKDnQJmRDjLeZWLxDyHFAV8gRpDYFS4rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=WFSlJE44;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134F7606A337
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134F7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=WFSlJE44
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2efe591a1f6so4249045ad.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797534814; x=1798139614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
        b=WFSlJE44m1RY5PjPyFanK4R0kdZFd4huPMQr7p+V6l7PSS8MZhy+r/lxE1vU+rJdit
         ABo1Jt40r0E0gv2yrqmdVUOKlrUZ0tDet5C/ql2XiqDGboKAizHNYIYjvZ5iKDItkHT0
         eYyzgsago0/bYsZ3Mw50Rebg82FS4V1d2O4V5lvw02i6DSa7yTMfnW7RRHilQqzGGc4M
         ZUGaQBvR2Pobbs3tVXSVlTDGpnoRy3TYNGkStxXl8sFjtiBd+1gmrKVioUwjfoJcuBO4
         IlM8gnMmGxq5pUEfBtmIhDMyxaI1sAsfE3RbWlrEUsbrZescyJaQFt1dq9lKr1Qrfv4z
         x9Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534814; x=1798139614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
        b=DLDjv9RcLTLn12mUI7dWvczpB29CKZcQek9/3+N7lzYgWtrPZ0hetz2h8Qkg9VR4zN
         Vqyp/Q/s84TEAOmO/zULmgzz2cEaHQxsmcAZ/iqGbURTRzc+HVj67RGOjqFRtcS2AOdS
         E8xe662M5q6NPLL6hTx01s18n3oOp0Y4auGLwra/2a4DJkE9jXorNdHe16dAiPBtKTVh
         tx885gPQHWTMphEXtH/f2kK9FVyeEXYDJFg2wgHbxbTZS7eVEYsn54D13SGS+RfmpOwO
         riy5m7aAxnwUyLKP/dJIxcUYmq28Wbfzk7PQz3fpQpzRNrzLMHYR4BcTXPUw43gCkagm
         erng==
X-Gm-Message-State: AB4q+uEDeMIpfYvCE0uiCLgn3NvB3yrCpKGuqVawzSpk0POvf2aPEFq2
	p6sKuuMpD3gfPaNBqjSsp32XzkLGd0mAkGX6cfxR/TB0k5Dq70cJViX8LW6j59gjmOs=
X-Gm-Gg: AZFdTZcUfXEwNyPYVOmNWrYIp6VOdRH5aWh5EYW+GwiFVkYSEbBL0TCbwi+/8AF+Ud5
	N56VqxFRtrqNAz3/2tXWd/MWsGue3kl6YVy6hAAwmmmhvs2LYDUyJJSsDMRwPUdemFNyWh4tbkj
	HeWAoZ4vVy97M3GB0ZvRrX+zwdsct0DeXGi9Bjv+/o4C+HcT5nEy0/A2m6+G+pUvPF70VKy+m2i
	k9J70CwMQq0zyYiccdTx09pEnG8JVW3MrYFIj9PQwVXATRDI40P3s94Hms0VPbeqRws0P/DdwTu
	8GeMZITNUDLVUEV30St5Vl+2PHWKjAcivbRF1+Go/LfuH511wiLwlIAo+5ZNRtJIe4FgMMQOQJR
	9gYN3AL2+dO6ydf4CMuNml7BexSsstYnD29/nbj5ia5FEi1+lhuZy3IdcZ+XDBvTMLat2IMEbAS
	SdTDHvrGcGNvaea/heFbrLdOe324SP0Ri/QOByZepMZ+LQ7e81MdePTru367P7OF8v+5FsXI17C
	6orOOzQIhJnZTTuhzRWRYNg9pnsqP3RB+i4Hl33CR44+7tmCeskmGxLJ8MC5ThXX/+N9Gt8+TCE
	c0/71DUWIUBeqfBSEP/PH1a13Qukjjhu8d6+beTgPeefzBKN2bQUq2B+2QR7zr5nbzF0NygvNLs
	DXbhP6+M2t8qHGyuf
X-Received: by 2002:a17:902:f789:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f548ed46e1mr24817465ad.14.1797534814408;
        Thu, 17 Dec 2026 11:13:34 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm81772425ad.69.2026.12.17.11.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:13:33 -0800 (PST)
Message-ID: <eb70bad6-0545-418e-b634-d5817f94ec1a@t0.technology>
Date: Thu, 17 Dec 2026 12:12:08 -0700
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
Subject: Re: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
References: <20261217184937.29985-2-gsmecher@t0.technology>
 <sashiko-outbox-275979@kernel.org>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <sashiko-outbox-275979@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 12:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: uncapped XSK rx_buf_len overflows 7-bit rlan_ctx.dbuf on
>    large pages
> --
> 
> commit 14512a35c49b33dfd80e47afa28184860810eef9
> Author: Graeme Smecher <gsmecher@t0.technology>
> 
> ice: set the Rx buffer length of AF_XDP rings
> 
> This patch sets ring->rx_buf_len from xsk_pool_get_rx_frame_size() in
> ice_vsi_cfg_rxq() when an Rx ring is configured with an XSK buffer pool.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
>> index 3c44e112acf96..d4cf021e0fa20 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_base.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
>> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>>   		if (ring->xsk_pool) {
>>   			u32 frag_size =
>>   				xsk_pool_get_rx_frag_step(ring->xsk_pool);
>> +
>> +			ring->rx_buf_len =
>> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>>   			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>>   						 ring->q_index,
>>   						 ring->q_vector->napi.napi_id,
> 
> [Severity: Medium]
> Can this overflow the 7-bit rlan_ctx.dbuf field on kernels with 64KB pages?
> 
> xdp_umem_reg() allows chunk sizes up to PAGE_SIZE, so on 64KB-page kernels
> xsk_pool_get_rx_frame_size() can return 16384 or more (e.g. 32512 for a
> 32KB chunk).  ice_setup_rx_ctx() divides ring->rx_buf_len by 128 into u8
> rlan_ctx.dbuf, which ice_pack_rxq_ctx() packs into a 7-bit field (max 127).
> 
> Values of 16384 or larger trigger a WARN() in __pack() and truncate the
> programmed buffer size, and at 32768 the u8 rlan_ctx.dbuf silently wraps
> to 0 while rlan_ctx.rxmax stays 9728.
> 
> Clamping ring->rx_buf_len to LIBIE_MAX_RX_BUF_LEN, matching
> ice_rxq_pp_create(), avoids both the bitfield overflow and exceeding the
> hardware single-descriptor limit.

I will follow up with v2 (clamping to LIBIE_MAX_RX_BUF_LEN as suggested) 
tomorrow. Thanks all.

best,
Graeme
