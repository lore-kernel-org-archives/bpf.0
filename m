Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953996;
	b=28XndEuyFLgLrOqF1EJY84XfIq0RukmNdOUZuLfu01wMVUQQ36RRb7EQdYZT8hGt+a06
	 FC5Pa6qnIjgIKqpbdzHFQp0DlssAPn3JpjFODyySXwOehbPnxibnyUbc/se0MQeMZEBqz
	 enAqKb+RHXbWNZTy1pwcoicQZ2tIdzRL73V9istw79juEk/nL2XzLwL7lOYO4PgwplODq
	 Qfpn6S8OWRy1aZktcEZPpKDq0EsgFxn0NmcD45D+SAHUAzDU5yrIzUf5LQIc6AbdU9w7j
	 IvMcSC3UOQPZ+mJJjJw8Bm8GQAZeyvZ66MEwTFqTuDC311/uKDs8WsfgCFF9rCmuDng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
	b=vdgdvEod0qRGb98QorkTeLzKLW7t51j18C948f3NSu2xcv/wq46m05zIX/ZOdFu8BxL0
	 AwshPG8n78AirBfMNbvDRUckIyh8X+nXchZRoL9G/0VRNqxVR2B0BF2oABb4O96RzNrTv
	 vKS2OKdAeLO9GQB0x67Ra8brRoReVZxWqynkhl5nKGcv2Fbl0Cfov2+jdpTm27lASFLb+
	 zK9KS1Q6yGl7/FOODAGJsGGwyprGPNad8VxMucCHB8SlfapHNtmdgXKLbb6C9QWrNeq9N
	 ynv5GPwam2crqeQ4p3IuQhXvceD6CBWPC7qoN2Cs4w4sJZbwHXzD1AjrMXIBLqEqS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+1LONtj;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E94606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+1LONtj
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so502560eec.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953995; x=1797558795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
        b=C+1LONtjO8b1MJsTwjtFfDMeEeRlPwAuny3F3PClMY+T2AUKeSvCGgAnMnkoGsJ6ee
         3PrV2t3fQqm8qxnzk+CCm4klaHcurCuVBCYM/cJ1NPEuwAvfNnneMcxYZURA0P+fZhEM
         hQsrDnDWMClAVkphg0K2rEOchrBraDzQc3itspyh9HttIVXEJ9RVlwDGhDjv3Z/Wg0sY
         5qrFxTq5HQ8br4wWWM+Q3pOa2wnwtESZAJQELGlc2LOM1wiTRZ9/KFUDfll6v8fzMSsG
         oMqX3slX6miPiJP/qzIc62H7dPB0Bvtyu5ulnjoo7g8Ly27CMeUhnj6502QFkceamrVZ
         UEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953995; x=1797558795;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
        b=ptk/SWMjny/ajvtxA2PLb7SrU+Dnt+Nm6wvuR6eB/++VKkkD9QG63td/AHwQNES+mz
         U4taVAMOsEr4+EeP1ze7eAmXA003l22xd04iWxJBkIn7A4HNOiq/rWr4YFOnDwEtzyJz
         PqBXvgc6Z36MK507T5IRlqxTXPYzODCnfj/oZ5kIi8nUfi28/ajVsH92dKaHyS2cETok
         x45CpZLj7UEaH8u3okcri5zcgCXulNBuc2a5sj3LKG/c5CC7ROPIq1yqoHFIisl7ZzgG
         sjEQeP9ByB4qOlI6VG0NhrAz46w21uKaw/rJHA5/WjxEZ1vETaeEVYeZKHrQcryYfBlE
         FDDw==
X-Forwarded-Encrypted: i=1; AL+hErF9NvSoCHQihscWr/SgME0p+OTq1XZeUwpuP083aIL0dWd6M571yzMWxSaP0dmYss0YCMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUke60YCoDRGgFqvhNzbBHYTiCgpX9uZKTHqIkfgKzbrtOrXF1
	juXizrwru02S9P9eO472+W8ivGNxdeAwkTZ6xfTkcBQ/1Nj+SEDmKtCv
X-Gm-Gg: AZFdTZdMcrz22iRkRqZPVJdktGUcqCUKJj6fJdIBfZ4Sh3DWrK8AYgSFxL6htLz4IYt
	mK14u2DBfCav+i7zUBqE2MADDrCYrnJlL/v8xlih00Lcw9sYGWG/WNX52SVCG24yqzwVLyfXj86
	JWhztb5VGpQYl6ljnhu5k3JM1YIBnxjnfP1sQdfUv1kpOcEM5axh+vc5FHpEYUvGqdnXfwmFMNx
	PzyGw9/KGssxd3OpXl5EaGhuYOWLu7IIwDBUzXMWTh6mZV+yXztlljwY/m4XD68Bx4+RHIc965A
	Bxkz+nvFy+RHVBzJ4j0NxzYAK8HCAvOLL1LeVAhSweyIq549lpY4SUzecwZ5DNb4v+1Q9YwwiGN
	cWdbLN3XfUmcH6Q5vGfS1Kibj+PHaj29qh4b7Jziy2uCsBpeKWqU6O+5l5lQwaYE4FeITsENhWL
	Le8K9XFLAP0Gzv42NU2+pn3KFyA0LdGO0OLJNjEPbvnQItra9fgYADbsFSMJIWwOhBbhZIUFlyC
	d+3XhpWksJp3vFVdvVrhvx37dW4JITY+UoUuvAjLMxSc2hVaCKB4YkxM6zt+qxYH2bQ4Qxvgfao
	CuUh+faqOghVwWr0ndU2pePQUW6/jYuDh//CB8vDtZVvtoUIpATqubZV3/wHmouAWPU2b3wZryz
	rggoaAGZJ
X-Received: by 2002:a05:7301:5f0a:b0:387:217d:98d with SMTP id 5a478bee46e88-389e3642b72mr1238890eec.32.1796953994933;
        Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38? ([2620:10d:c090:500::4:183f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm531944eec.5.2026.12.10.17.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Message-ID: <48a27e5a-829a-4a25-ad9c-9da165bbaaeb@gmail.com>
Date: Thu, 10 Dec 2026 17:53:13 -0800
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
Subject: Re: [PATCH net-next v5 5/6] e1000e: add XDP support
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 Matteo Croce <technoboy85@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
 <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 3:34 AM, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Matteo Croce <technoboy85@gmail.com>
>> Sent: Monday, December 7, 2026 10:50 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
>> David S. Miller <davem@davemloft.net>; Eric Dumazet
>> <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
>> <pabeni@redhat.com>; Alexei Starovoitov <ast@kernel.org>; Daniel
>> Borkmann <daniel@iogearbox.net>; Jesper Dangaard Brouer
>> <hawk@kernel.org>; John Fastabend <john.fastabend@gmail.com>; Mohsin
>> Bashir <mohsin.bashr@gmail.com>; Nemo D'ACREMONT
>> <nemo.dacremont@dacremont.xyz>
>> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; intel-wired-
>> lan@lists.osuosl.org; linux-kernel@vger.kernel.org
>> Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
>>
>> Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
>> XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
>> buffers.
>>
>> The XDP program runs on the xdp_buff built by the Rx routine. When an
>> XDP program is attached or detached, the interface is reset, so that the
>> Rx buffers are reallocated with the headroom needed by XDP and mapped
>> bidirectionally.
>>
>> As the hardware is always programmed for 2 KB buffers, with jumbo frames
>> enabled a frame can span multiple buffers, so XDP programs without frags
>> support are only allowed with an MTU up to 1500.
>>
>> The device has a single Tx queue, which is shared with the regular
>> transmit path: XDP_TX frames are placed on it with the Tx queue lock
>> held, and the tail is updated once at the end of the NAPI poll. The
>> buffers are already mapped by the page_pool, and are returned to it on
>> Tx completion, which is skipped for XDP frames when polling with a zero
>> budget, as page_pool APIs can't be used from netpoll.
>>
>> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
>>   2 files changed, 319 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
>> b/drivers/net/ethernet/intel/e1000e/e1000.h
>> index 41c96edf1a9c..b11b0bb38d5e 100644
>> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
>> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
>> @@ -126,18 +126,26 @@ enum e1000_boards {
>>   	board_pch_ptp
>>   };
>>
> 
> ...
> 
>>   static const struct net_device_ops e1000e_netdev_ops = {
>>   	.ndo_open		= e1000e_open,
>>   	.ndo_stop		= e1000e_close,
>> @@ -6593,6 +6893,7 @@ static const struct net_device_ops
>> e1000e_netdev_ops = {
>>   	.ndo_poll_controller	= e1000_netpoll,
>>   #endif
>>   	.ndo_set_features	= e1000_set_features,
>> +	.ndo_bpf		= e1000_xdp,
>>   	.ndo_fix_features	= e1000_fix_features,
>>   	.ndo_features_check	= passthru_features_check,
>>   	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
>> @@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev,
>> const struct pci_device_id *ent)
>>   	netdev->features |= NETIF_F_HIGHDMA;
>>   	netdev->vlan_features |= NETIF_F_HIGHDMA;
>>
>> +	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
>> +			      NETDEV_XDP_ACT_REDIRECT |
>> +			      NETDEV_XDP_ACT_RX_SG);
>> +
> Is NETDEV_XDP_ACT_TX is missing?

I believe NETDEV_XDP_ACT_BASIC already covers XDP_TX.

>>   	/* MTU range: 68 - max_hw_frame_size */
>>   	netdev->min_mtu = ETH_MIN_MTU;
>>   	netdev->max_mtu = adapter->max_hw_frame_size -
>> --
>> 2.56.1
> 

