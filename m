Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383924;
	b=48lq4qDeLRPRyC1xF7oMFby/UYRtOk2JYPiTw7xwvp0+BCQQOlrrtWp/jmXS11Nqp17Y
	 HJCGdq07aQZVBCd0rjPVyh3rn4+xgfTxNGBHP0Lyavvpci7ajPxcFTK6XjAoVkzmN1lKN
	 TzMSIBU+uYOBM8saeihzyp8lPBnvs+C2WIxQq4rAkOjehSlFRWaxfPL3o+xtkvcp7BNQh
	 QIueKSBMSMd7pD7qqRohAEHBYMiYGftVlUjYXDj8o2vCnJ7likAl6onmvRM16R5d7fZj5
	 krR51qwRZYaRK8aHuADgZKCNyos0lq8aFGeqkwhQzy41TSCK8WQIKFyh7+RXH4+BDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383924;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=Uq5sH0t0PQrlz5WV36yde3TIpwhPVDLtKUcGFRvouAsZnh4tX1PwPHEqHk8NuPBRc7i7
	 c0kndaDRUGiDdtR+RwOc4BSJCbZ00EhLVv9sR8cmOBqsAw++WC75qpjqq6hPY8H3klrhI
	 N/+58RzG5RJnw6D/3VZyAC0O7dXC+tmFSOfu/Z31WaEMUTWWzkdyXMj+rk6Sw9f0VDDGu
	 qlPI/ccj92z//VBvs0nT64EMkmf1bOH4wv2hkkyD1MqKCfbIOucbOVIyjEwagarm82C5+
	 /9T/jANEdvjLOLFFZt+/eK1mza52g9ek9CYR28mDG2oUERfKsxQKBSncwSiO4pLkfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Xl/PXQvq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gY+ZoAKP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB113606D596
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 11:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB113606D596
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xl/PXQvq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gY+ZoAKP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=Xl/PXQvqwsWBofxfv3j0HMGAQEtjXYFb9XG13nLz5mlS+EzDa7HM+FjgH5UDuIfZdz5urR
	LwvEMbH1A3IW11R9T+9wb1SBj426wjXyti6ms40pcPxIN+Std90UIybT29G8lZd1BgTuQM
	PXhHsQ0VKElbHJ65VecXOUouqcRH13k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-340-giz_iLHjM6O35PtiACa3rQ-1; Fri, 4 Dec 2026 11:32:01 +0000
X-MC-Unique: giz_iLHjM6O35PtiACa3rQ-1
X-Mimecast-MFC-AGG-ID: giz_iLHjM6O35PtiACa3rQ_1796383920
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-499ca65ae87so497098f8f.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 03:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383920; x=1796988720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=gY+ZoAKPNjNCvMFmRPu/yjXwQD/Ro7uqesM5vlRGyl683DAz1RfsG94DVV9CQu3ZKE
         FFRTkNnTQ1BAtIC2xsLJXz1pat1oooQPPPhpYegp5d0bkO+3YtVp7udawxUAxmv5FGQu
         AiU96k4b8J5XL0nsYKu+tKmgr5gLloBoJetT5OWb+1slPzjP7EadQt5fz8jwfeXBY04r
         67MN6CM0WossxbtZzLwaNnHy9CxqdUpUSPTN5mpQ3qI/P08augRICPz6nBG4WcMjdW1f
         XMYVMHhONYb2wNEvKSneLTwvwuAPX//oUN2TYM34ffWWVIw3JN32r9CjsmxwSFt7uobH
         S4cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383920; x=1796988720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=wDPB5v4XXqhRAzV0II+K9MX5ZR6buA+2I7FB9AeQpZmr5jGEekJEpDoxN0CWS+q/QZ
         h4CqFnNaIdO3nxLh+1UXBkaLSFe0Y3+jX50UI20psWXp0BApanm/oKcgoPwG+HYPM1S5
         2SX2R85JAwE/hkxDKjvS48IQ4tAvpJ0axai7DjYOiUqvjZz3/sgIlTd21c2XmujpXpjf
         VRmYNo10dXdkUunH06ZNQkTq/s8D853RmhgZUaWy2rf6v9/SGjAMSMRsV+sqbbZvUGv3
         Ebdh0fmao4vT88Ch9spfbme6pi7Q7JGlUqCRl2tS2d4fm+hK4b+/eCJDpfWBwDTTWpEK
         bQCA==
X-Forwarded-Encrypted: i=1; AL+hErFsv+KDXoxShiS77kWKLA1j+hMemEYH1tTWmi8mmGP4+cuSmL/2l1JBxuqcIBTn1k54PS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KEGkXZzLKiUNzprwOuJ5074AhSUIpbfg0pZ7RQygvKNWQNVCf
	TxwDCLd3UtTCWRUlwvMkT4txkaJAkp8aZkuHkULKskrw3gkBOp2yugI8AeAktUuYZI1UONioOtE
	NFx74v8O3I8u9EtHNaJvO/sP8bOl4h1chtfUA9JNtDwPPrC5TIONiSg==
X-Gm-Gg: AZFdTZeSkMV6kLbkhx7cyemlL1xRkO0UeRt8K+4HRzVF4qWaOsI/HzuxxteBSnFV+ab
	tWqKA2osX10w9qloLpMfTH6nXkOWKbwiHYEISz9Kl2984Z7EWbD2zfXJi0asE9bzlQqp+OLKfb8
	dz5Ol5qsOJF6bfzD4yFU2tdVOSMA9YD4hShR38oBTkGqj4cwYxg+p4vNpqVRmefnYr2dfJlOCdc
	E4w2JpUB4+y3HHxnF/HO5XycnbZcd6fO17HfvzBkPCo/QtNldYPRPkNZnBAg81azo/avebKlkfl
	Tr6BnOq9pmqGuZhSuU68XDIUSINyi5mMBz0hLNrR518z/u1N56FQ8+L6NVlIOgKNRWVr9cIMS/U
	DHZpUrUPd3B3ECSfhRotQoPLng5RhKsFAR/0DDZO0RxlEPU/FYeaqLL3yfs6Qt1E50PoGFMPnp1
	xCXEDl6zsaxBTFV6CuUs+Mbz6JjjKYKg7JCaqeep7P9z0=
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4030028f8f.15.1796383919666;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4029973f8f.15.1796383919243;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm4745646f8f.58.2026.12.04.03.31.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Message-ID: <b8d8c7ff-1847-4f8b-8219-5f7d34560f7e@redhat.com>
Date: Fri, 4 Dec 2026 12:31:57 +0100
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
Subject: Re: [PATCH net] bonding: check slave xdp_features in bond_xdp_xmit
To: Hangbin Liu <hangbin.liu@linux.dev>, Jay Vosburgh <jv@jvosburgh.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jussi Maki <joamaki@gmail.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 04:08, Hangbin Liu wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_xdp_xmit() may select a slave that bond_enslave() made visible
> before bond_xdp_set_features() republished the bond's xdp_features.
> Frames enqueued in that window pass __xdp_enqueue()'s bond-level
> checks, and the bulk-queue flush later calls bond_xdp_xmit() without
> rechecking anything. The selected slave may be unable to transmit
> XDP frames:
> 
>    - NETDEV_XDP_ACT_NDO_XMIT appears only once the driver's XDP TX
>      queues are up.
>    - a linear-only slave receives multi-buffer frames enqueued while
>      the bond still advertised NETDEV_XDP_ACT_NDO_XMIT_SG.
>    - with no bond->xdp_prog, bond_enslave() skips the capability
>      check: a slave without XDP joins while the bond still
>      advertises NETDEV_XDP_ACT_NDO_XMIT (built from the other
>      slaves; __xdp_enqueue() never looks at dev->xdp_prog) and
>      bond_xdp_set_features() drops the flag only afterwards.
> 
> Apply the __xdp_enqueue() contract to the selected slave at xmit
> time: require NETDEV_XDP_ACT_NDO_XMIT and, for fragmented frames,
> NETDEV_XDP_ACT_NDO_XMIT_SG, failing with -ENXIO otherwise (the
> caller frees the frames).
> 
> Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
> Cc: stable@vger.kernel.org # b9d460c92455 ("bpf: devmap: check XDP features in __xdp_enqueue routine")
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Given the 'broken from day-1' status, and the mostly theoretical
nature of the issue, I think this is net-next material.

/P
