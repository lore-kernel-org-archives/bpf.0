Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464676;
	b=fBbD3Q+bFLOmNTrS05RPLbdiedugDsKkSIbbBaaZZiUE+OOQ7EGCQ2psNE3lyAI6gbHN
	 kvw1zhLQ/675RU1oFIEc+RAWVRWTOL7ex3S9knRjMKl+4XghA+o4tsGLOHoH0oz5xK15f
	 fxQ+SY9Z0KvKQb4LSkdRJoDDUh527MgdhhS6bwjedUpOyhh+7wWWZD2611xSxlM5oZ3N2
	 DZqxmZmn55GImr0j32Qy1JU/sAQYCRDZSVdBpDdPEgzSJE3blr+kFne7RYiyIofkp+8u2
	 fRZaGmvGV41QW5eVqKGRSwWWwpmrBrPmtcPZuAdekBmrps9oisoDlx+loeMVbwSGsSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
	b=OnR9OVdf3j1wwryeAcplVfxa9h5oBDRhmHD+K0OcdVuk1a0+DslaNHsibYZ8Umqr3KLl
	 OmuxZ1CyME9lLvJ3QEFhmiiq1hTTKk1cHmew7DIm48Vsbc6pgoRHKSfaPX87ReFTrycDW
	 CN4P3s2F3SwNitHzGi6nbpEM+HnZp+ZcIYX3FCWs8yUGTPmqqmEWi0XMLwp9uMHRyMbdT
	 cFhGa49yUPA7g1rHEcVNcw7H2u0ameTUaGiYFQgFdTBx0R6aPztjTkeMXES3qJPqpApU9
	 njP2n2VZGcO9PGOJ7C4NzMnASk4FLaTUTORgbNLyKMVmeLjfiPDveRDS8MVu31yt3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=R0ZJm34I;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4044B606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4044B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=R0ZJm34I
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so105355b3a.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797464676; x=1798069476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
        b=R0ZJm34IC0JNnI9z1AbNRGZCtJUDoUVooi+cnUoXtMEfgFZEsauoazwhrEfu+TOVpb
         jSHtrlJFJ3gX+ZaI7xBKdqcAFyCz7NhaCtRl9Dw3jG/oUv7AxsZn5KptGtbn0xLwOEs8
         401ckI7NsXhvIzJJnYj1R1vHrw4Ct1nfdXePxsaUHzH0QynGzSqXaCxCyJ1IcLFhXmef
         qtrK0/Nza4R+EENV9ToDBM6JH2iJuoz9gZN+Avbcx61O4iqTolreF9fIWdj0Tgmv8Uli
         RwYr8exltDt1oDH950cyd02x3rJQr6+G+V1zsMcexn4HUetlLChXnzydpZE7133dxoQR
         zFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464676; x=1798069476;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
        b=t7ZbwL8qdgbPUNcbj3Lw3ut2zfdtECtd2/G6/YGmFflmAdq8qTTnom/wm50l2VSl7A
         zfr5yqhy2jjexw+GaeuyHCrmae9rBPoZWhXXk0kkjsklLzIa5QwEoCctJPQjBgo41SwQ
         Id3+cC/zwsWOhclF0vYl9wdyykiWZ6my45Q5IBjgA1K2jBe8hvj1vl4Lw8Bj8VLDb2VK
         aqB9iknGIUm58LRBN29+BPEFP6z7+f6MfCGdixAaWQTvT0nimsR9b66fQsC+SnoQ2UXq
         LxeQPg/lU3gjdkXoAjUowa4jvymKVAX5NjTNulkvow0AwDsmDn6fuCjfuKh20tXtvfWw
         W9jQ==
X-Forwarded-Encrypted: i=1; AL+hErFRTOzthlzsg4sqbPicmjLqM3LvW8lp5JDJ4qHhthIpR4/5uOvXL7HLwbasjx+6rWArpSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPhU/lT1wjkG03qkqenOXP26vYIf9d5tpO+V/HKrllmKDKi+U9
	qk2wITQPx9dyxjjTLRtoxReunQo0/cyCu5lsbYbVKh/a7qBeGz7RVYFG2FIwLsITswZdb9jHh2Q
	H8a2oQrrA6Q==
X-Gm-Gg: AZFdTZdO3BeQic+kJa18liFo//DcivO6ZucnipHjD8eJjobnfLS4fZ7W01ms8ANj9Mi
	46ggkS+BnSoNH2ZFYRGIJC6ySUtrT4kwu/+3eumrhB/vjHO/6BtK6BMERAu9l65HR+LOezJv2me
	+JWG69eJbQeXe9GHEswJgwBeBKxcouAgU7OrWezswPq60/lyEKmC/65VUk/Z1PnrCygjCz0DAOu
	7xHsb96skVHk4JWRNvXjyfldHZjn+LODFPVkCPUyLKBlBGRETuANoxv3UbJzDa/uTFVIbgoC19h
	FqNz2gdvcfUXM2YDDQeh0RqjDpsjHwFAqVyWfZVxdB0vVmVXT49bM2bfD+1cI7DDNFvf8qIO6Hc
	EM9aJ+4xsGkHBioGc2mi+jHk4T3kVZb9DyQ7JqQqZTGriQjL9LG04o6+n0L5nShU2CJUnyHua67
	zkJJTKCvLeJfSfVYCqjuENou6Z/3C9BOuI+lCGHdeeNqr7yf4e06g5ks4esO2hFV1/tmR6ck5F3
	yW95+H4TuDHLkPD5w8v435s5WYkzE1cxXgfiFtRdPAtk4fwU2k/Hyp+SvqmbskbBWyX0t0u3tfH
	eJ4XqcWmS8HVropDoJvVxTUIafSok9X1HHVSgtX6iO9y0sr6Iq0KnQp4AtV4j7XxSPER2Hafodv
	s1qYqE/h1SQ6aN5Tn
X-Received: by 2002:a05:6a00:6c94:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8f0a322f53bmr3688049b3a.12.1797464675578;
        Wed, 16 Dec 2026 15:44:35 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm6500460b3a.54.2026.12.16.15.44.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:44:35 -0800 (PST)
Message-ID: <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
Date: Wed, 16 Dec 2026 16:43:09 -0700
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
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks, Alexei.

On 2026-12-16 12:28, Alexei Starovoitov wrote:
> On Wed, Dec 16, 2026 at 10:56 AM Graeme Smecher <gsmecher@t0.technology> wrote:
>> xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
>> The copy drops any frags, truncating multi-buffer packets (patch 9), and
>> is leaked if it can't be queued (patches 1, 2 and 4-8).
> 
> xdp and driver fixes go via net tree.
> Maciej already posted a fix for the redirect leak of patch 1 there:
> https://lore.kernel.org/all/20261204193929.1168874-3-maciej.fijalkowski@intel.com/
> 
>> The i40e patches (2 and 3) should not land after patch 9. i40e is the only
>> one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
>> XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
>> handle (patch 3). The other driver patches are independent. Any of them
>> can go through other trees if preferred.
> 
> A redirect sends such frames to ixgbe too. See my reply to patch 3.
> 
> Patch 9 also has to wait for the fix of the redirect leak.
> Once the copy has frags, __xdp_enqueue() starts to fail here:
> 
>    if (unlikely(!(dev->xdp_features & NETDEV_XDP_ACT_NDO_XMIT_SG) &&
>                 xdp_frame_has_frags(xdpf)))
>            return -EOPNOTSUPP;
> 
> Without that fix every such packet leaks all its pages.
> 
>> icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
>> XDP_TX also looks broken: emac_xmit_xdp_frame() calls
>> page_pool_get_dma_addr() on the copy, which is not a page_pool page.
> 
> It is broken. David Carlier's patch fixes the DMA address, not the leak:
> https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/
> 
> Pls drop patch 1.
> Pls resend patches 2-8 plus the ixgbe and ice fixes as [PATCH net v2].
> The ice fix is in my reply to patch 9.
> Pls resend patch 9 alone for net after these and Maciej's patch land.
> Cc xsk and driver maintainers.

I don't see your replies to patches 3 or 9 - can you resend them? We 
identified some bugs on ixgbe and ice, so in case these are the same 
issues as yours, I will post a v2 tomorrow regardless.

Since icssg's DMA issues are fixed elsewhere, it seems reasonable to 
plug the buffer leak here as well. I'll include that in v2. Since I 
don't have hardware, it will be only compile-tested (like several others 
in the series).

best,
Graeme
