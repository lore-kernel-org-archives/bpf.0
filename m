Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879913;
	b=OYvsDr4tIgQF85MQsIs4oSjKV1IqaCNBiFLaXRwG8WO/FQAr4dnjZEf27rm4afREd6GA
	 MGElU9xqj+JZlK+WCfn9T1icmp3YsB6By73lizjPELvFZNNlrWi6oWD2x0I18rGxVK60O
	 iutFIxa34dgJSzAhA9/9bXZ0P7SsiG3jVLrow35eWpYi00uK8HPiH+HRDPfv4lg4pj7Ub
	 Ar++xDaLbMi7K+yOKswYjjXmN0EnweuBcer3ggVLj95D/N+Xzwa5pObjhftiuiOiynpzl
	 rc6uESc27vJnPNijIF4OF+JAIMp2pLPCDZGcJsZhZ/VxgZ+0xO+7MfTZd9artgQYd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
	b=WoqccMI8+JwOyMV+ZefyMWRZPvl1xsojgsHxJln2kvbn8FWEgAFazWC7Mva01y7nj9Pw
	 M0ttOsOXQM8Dw35FPB40NFhVVsw66P2aL85ngYWdbiVbfqGhTNq4dXkzA4ZbtfjtZxTv2
	 xfuw9TZHC+ZV5ck1BpjlTJeGOMWvYr4h5kNboAE6+x21NyS8GusL7mYXL0DPIJ/xosZBp
	 0eWodaCiH8t/cK+LT5m/YdRuNbHIlf5BV+f9LdaHU5Mc4Dx7DxzIuNfbw4UzcUU19xvBK
	 IyIdHwj3fx3XdARzZHZca70dHs1EdHfPEMU635eM+WLVUgnbOhnjUeXjcpCcGsz4B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BwVV2Xpc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF4A6075ADB
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 19:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF4A6075ADB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BwVV2Xpc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso354855a91.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797879912; x=1798484712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=BwVV2XpcdyfN9g7b4Ui+KCtJQlYzVw0nNM+zN2GGpAO/nC2nccGzIDmGrxu+pQJTzO
         bZgJSIe/g3+j/HRZuny1cGc93BkR39V13SPKtIUoCrvoF7sZ5cyP6cRTKkNW3ztHo2R7
         eGVP8hYchXnCbEJyWQ7SwsVuntJ1TYE/OrOEM4eTJz24gRl30PRYQgR3l0qRvTDlnfAQ
         gNMIpZPvrcUCHKaOOuJlioQGECj32bc+apNahi9QZNzOvUhjEq6mR4nE+XeQuSMykKwF
         SnI+9hLXxRypQevZ4R5XdX2KdtA1/sufcT4al1/YY82s4iiKVZSAORz16rO1AtYIkCXr
         pc7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879912; x=1798484712;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=CFEOq/QRaHSeP+hJnWtiiADQqbRC456si1TgAUnAXSO8a3yEPezIy0Lu0ABPx0K68D
         lGxmxPquQTVPUjE9PHbEg7VOW72tGDXK6zDSJrt4oBUGGbztjxKBogxLi1iW68b+Fp1Y
         UOlrfFiK5nOaOdzgRraIflvWBu0EB3HF4EjNXI5V5gkUl3LCxO2XrlLwh/MsIpVNypOP
         nni0UNNShBq++pQCV7IooNNLBFPHrPa5bDHI4uP9KkPk+KwdZ3Ogse42yIJ7mOItee5Y
         0vFtKLwscJkdh7TjA6rWZZvkzFbJO/oTVAzcS/32kzEz4XHyfkrlMbRoDwHBL63TdibK
         ZhFQ==
X-Gm-Message-State: AB4q+uGut2KLji52GFPwPy4liWTPT+17Ey7Lt27pgzAXLWOQTH5rubYz
	vfPogJIurNMrw8WbT05GVyGmmCJ2P1OfezHyHu5i0ylYkeMfgwIhZNJtfa3xEXwWXA8=
X-Gm-Gg: AZFdTZe+zMX9Qr3VkKIxzKH4tDmyiwhi0tLgtlFLtYoBJj95eSBSv5zACxMQotPdbp7
	Cc56KADjkBbwSZ0WwoMFuVF0ECPwS/zTooEmO9/gjwYTwkMVcOyGApKFrqERSypIs8ec+qVCyDk
	qTtudGZqrml+LMyN6GAlBBWGJGejj8P0VV/ZFhVxuGdEXOJ3oMrfa57rBEMEh7dj4NPWAqKWvHG
	VzH8jG8MqMISl/6tZo5Ay16oZjPR844F4qomvzefEtrT0Bw8o5xF+5w8Mz6iQCaF7Wkw4+k+nNp
	uveS9CEW9k/jWJI0YKGs+P3SMXfTokHZnB2E41yrnZN1FWd6TB57OdjieT41hL5aqy6cic77R0s
	6HKV3odjwJRzg0XNzaj2gRYONaC7wFEjRAYdeYqp0/NoscoLYunQZnCi0douyeRXyYp0Ts3g7UB
	gbG9K6mhsT9+P5iV9rdNBs1s6z3yT3OPPZhfaLNHz7qQXDOzGtI2BNp2mubh2IEuBtEZFj/c05F
	k1AnbcBVW3GcxD6gfeJSHGkCffCn4Rob8G6bEQxKrJ9y7+S1YCUmc5Bm3DcZoaVSit8EvfK8xE2
	I/f5lsNWoTZ5k49uIpibXwA5fBHn/Ryt2XZkgh+oVNLz51hzH+kqmikuuC1S6hOflCbebSm6u4Q
	MTjC/ZRi7VOMA1BLi
X-Received: by 2002:a17:90b:5404:b0:3bb:72b1:2446 with SMTP id 98e67ed59e1d1-3bb72b124efmr4030092a91.51.1797879911995;
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm13414706a91.11.2026.12.21.11.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Message-ID: <544085b4-e743-4ac4-bf89-7b1ac2599ca5@t0.technology>
Date: Mon, 21 Dec 2026 12:03:45 -0700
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
Subject: Re: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
To: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 "Karlsson, Magnus" <magnus.karlsson@intel.com>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
 <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sergey,

On 2026-12-19 05:34, Temerkhanov, Sergey wrote:
> It might be worth checking whether these NULL stores can become visible
> later than the values for the same slot that ixgbe_xmit_xdp_ring() has
> republished. On some platforms the next_to_clean store (a plain store at
> the end of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused())
> may apparently become visible to another CPU before those NULL stores
> are.

Thanks for the review. v4 publishes next_to_clean with release 
semantics, and uses an acquire in ixgbe_xmit_xdp_ring():

https://lore.kernel.org/all/20261221183927.15351-20-gsmecher@t0.technology/

KCSAN reports nothing on these indexes on an X520 (x86). Still, we're 
retrofitting ordering onto code that was written partly without it, and 
the requirements aren't obvious to me.

I believe i40e and ice have similar issues. I care most about ice, and 
will tackle it in a follow-up series.

thanks,
Graeme
