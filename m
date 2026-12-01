Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135125;
	b=t+ljAvBAFFRZuxC+0XK0nem6y5vLDneOUMluox5dc72XWodePIP+o4pGeWwoqp8VO4SR
	 mhc2y73+3kBaH01dcW5eW+lZ3N03TfljrmdkdggtkPKfazu+sQvJ8RRmNznQL5FIpYyXE
	 jYa+Tw4C6wj6TC0vcjS4akGDGOCMO/WeVwANrgtJ6yC0wfsPJ3KjMo9e2oL3YZ6crOC2Q
	 Go1rNF+OHxOKHF0r2xmzdK9oN067ryK7L++COVd0zVaCANS+sPRnZEcuPMBdL+81d8wjP
	 PXYwcVnDQvIVAFq8oHh3ISRSnkWshjMOvBLH0L1o/3CctqUTghZO4M964LoUQhCizwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135125;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=JZXl6TOVzTpIoY5ko4nO33dHku/gSF9hZdTc1dhLdKpuTTiPIonADxHTMUAXjsDJa2ua
	 e04NlF5Qy4pGKuawJsk3Sws7m6obSsTq/Ur3B519XP1YeJitkaplE2gepAsBfhOrIOzME
	 0Cnd+6svJcXnbdVtxM2QzEcDoMYQXSwcitp0OOLpKs2415MHIUAWwlwOX+84E23NzzCgs
	 r43uF8/UuFdqZ8bIwnPfhLYnKX8xirWA563KozBoHXChDwlPqQ5Sq5VGWIe+If8UC0EPg
	 sfSmEJinnqAkYjD+P7zTrXvcIJx+66p0r5mYZwSnJb0OHLA0JlQds5ITIBgMSxqOo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="OwQ3q+J/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67755606A336
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67755606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OwQ3q+J/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796135123;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=OwQ3q+J/8t4Wc5BCq3RuQxqY+2Y96H8UJ2X2lzGL69l4ieug9vjD7fi8qGwRL0jIuIve+l
	6I6axFGWSfLKRvDhxqXejOlzwlPPme1dZgiZdFcBxCgEgw5+kYW0sv+Pj1tDI5beEV815H
	tSiTOFkbaqqC6iX6Y7vZSBle3CsuarQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-VpA9nwEaMC-pIAnk5H3EXQ-1; Tue, 1 Dec 2026 14:25:20 +0000
X-MC-Unique: VpA9nwEaMC-pIAnk5H3EXQ-1
X-Mimecast-MFC-AGG-ID: VpA9nwEaMC-pIAnk5H3EXQ_1796135119
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so35356555e9.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 06:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796135119; x=1796739919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=tYpDOROtuMetYovSmPRCSodif92gRuCXa/2mkcVpSYZszxU49rV5Fs+JR6o4GTH46i
         39OVuWGJoZiIKwRQLYnnbiUWH3HYQGijWwS+w3T6j+vRaqDUYnd3ZtG0nk2GrlYuCeh/
         PT0Y9qYsMHpiDG2dssFWPqepNcal2GsDHgEIQa5zbFY1GG8d9tucqEejq1APaKMzKSSD
         j/5MoKulrb33ECZ2elZti1ywA1xVTxXfZsEz3rkYGeYsvT6ppWN7ZgGTGxu/UUyKy32c
         NzWIGM6FwznenSh8LGYunT30cnw5xtRtnp7+OHNNeeuUCC9RxFFRpPwP9mKNSJCIEMiu
         qzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135119; x=1796739919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=Ky/4+Hq0YpUuuXq/GgJ/PG5ajmorDq8F2gukVk9M5KDkhoWHjsSFIleq+qEjnMMKXQ
         ZIpJJ/Htv/DPOMr0uSFVz2pC6Jy/GjC+KOKt/9/+HcvNpz3lMEw6SkpIs585F+dCqWBM
         uu4+eDsww+q5KfbtHDNRZxBz2w+UN0ZFJ/PlxJHRzpygOuRR7UBDG8+nj+rRSfbia7KB
         vyyZeHXANHnvTPlf2ZndCSu3fYJrlvutHL7NOoIe7o4sueuZ7Th6yrk9f+2Kb4Xek4CE
         HHana4XiZbaqpy47gTxGFXUk3MHakqXs98sP/4lFgLQn+TTGXElxwzWcGQvtXexkjgWE
         Zb1w==
X-Forwarded-Encrypted: i=1; AL+hErHqFwd9Jz+hj5P/9D5XvDUVWwicPruLL25jTV+VEcSZwjhuHF2dBPqRzNe9JefKWK8yiM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rPrgISrXDoZz6SXfiIu1R/Yg1q+b66HyCUbKwfWzkI1CrrCE4
	PfOFl44oJtteZA0KteMwWEPJlKTS4sEYTNNCQd5mmxjGVegVUefJ1GDqSzmI7kHe1ad4tiX6rYI
	nlJi74J+YATCQyOsxUksjHX/DY9d7pYZ9sThcMaG+Cf8xgbfYrWK0fw==
X-Gm-Gg: AZFdTZdclhhqPvokrrhtA+OMiODnjAHOn0fPIaDGXYP7MFDUIUb+BO9f+2VubsxMQfM
	biKAsL1CN7OZS3uo8uYcdL3Ua6G5adFmcvytK9L6eH+48HfScuxhoq1vbQGQ1PiFCLExTzmQfDM
	BMRp6BVy+7e92FbI+ZzIaKARXvjvySSRQJyh0WyUoxb96tgx4no38X3uTy1FFVzdtIvQ02Q5eA1
	ivT1UIDwWtwjIM5i7T0B5QS+trf3U6izFPoqlpZplawRCqozLO9MGyUNWPUIIRqdSNQcvd9jVC7
	Z4KY2Zt3E6wqHCsll7tVUwAjBxtK7j808wc8B/SsuxK0E05NFggzPKYcgcDe0KASMOY6vXAIr9B
	wVkVzTLPE+h/MSetx98gOK3a4eFb2B9aQAzdSJYcwURsYOaaKVu+CpzuRlAKqviRPmnNTrQNVHT
	WiL4SoCRm3f+oeCjzm8a4c8iU/IUbdQvTrT4bDtIr2TW0=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751180165e9.3.1796135118673;
        Tue, 01 Dec 2026 06:25:18 -0800 (PST)
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751179475e9.3.1796135117995;
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm546775405e9.4.2026.12.01.06.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Message-ID: <3995193b-ad07-43ec-a760-4916856ec7fa@redhat.com>
Date: Tue, 1 Dec 2026 15:25:16 +0100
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
Subject: Re: [PATCH net] qede: Don't advertise XDP features on VFs without XDP
 support
To: Suyuan Wang <shyckless@gmail.com>, john.fastabend@gmail.com,
 davem@davemloft.net, daniel@iogearbox.net, andrew+netdev@lunn.ch,
 edumazet@kernel.org, hawk@kernel.org, ast@kernel.org, kuba@kernel.org
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, sdf@fomichev.me
References: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 05:28, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> A VF without XDP support gets qede_netdev_vf_ops, which has neither
> .ndo_bpf nor .ndo_xdp_xmit, but qede_init_ndev() still sets
> 
> 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
> 			     NETDEV_XDP_ACT_NDO_XMIT;
> 
> for every device. The devmap code only allocates dev->xdp_bulkq when
> the device has .ndo_xdp_xmit, but the XDP redirect paths use
> NETDEV_XDP_ACT_NDO_XMIT to decide whether they can call bq_enqueue(),
> which dereferences dev->xdp_bulkq. So an XDP program running on another
> device can redirect a frame to such a VF, through a devmap or
> bpf_redirect(), and bq_enqueue() then dereferences a NULL xdp_bulkq.
> 
> Only set the XDP features when the device uses ops with XDP support,
> that is on a PF or on a VF with xdp_supported.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 66c0e13ad236 ("drivers: net: turn on XDP features")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
We can't push to net, even less to stable driver code with no H/W testing,
even if reasonable. I'll apply this one to net.

/P
