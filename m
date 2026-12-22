Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975028;
	b=YMR2nnrGbyVN86Z9PYzQNgtq+bknbKnFXEgfAbMmRJ7AwBUAqDGZihsAomIN/p8IzO2+
	 RLLL1zEmQqxFdCcrCGiZWZ+BCMyII+FL1El2ty2/aULqKU94n1cvzxqRzb9WNesxqXFSe
	 WKY3dORyvEea1MMtKUhj72w+RoQQ3pR7gJXJBxY6oFBjrh/4yYWkP988NV7xpBdfHiBi4
	 lRX5bBr+gCpI3sXtocTBRsUgjablpVIdYpyh2k55R98XObCj+/9n8/rgLp0k+Ni/bYUqY
	 xanBQFT9DuOlE6pfHpm9ED/Nl0gafXOolpS+ZHBFVM7ncG/OYKwR8mN00RY9Su2LH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
	b=Zt0ptpaQQzkK3BNSSYc2OUNqjuC9TQ8FZQAcIy2RzPR2PTRk7u0rsk9KIS3uCLumEZPc
	 ceseIpga7Y5+zt16oU9nBPFdtVAWX47I2QF8zyOYacJW3Grhyws1Eg1Iqw9NtuOTgQjy/
	 +hYnVAenbJcZ94pZ4NNmLSQxG2cJuDk8wT/qS4NCK2iWZAVcSWlNuHt4Iw+W1hiMier/J
	 CdNwl1fknQZtxzAdtAgjPfSvxnUDRuyxAuZ3HqcYdbvKvZ3bc8BF7ahlJmGP9vm/nXoM9
	 XO3yJPm9qzS5N4HWrSqCFseRmoKjCuW3GnG5lcus5jkvn8ldf/6f7O+IZyINtieQYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Vb5rdwe3;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812E4606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Vb5rdwe3
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f5a03b2257so8697575ad.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 13:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797975028; x=1798579828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
        b=Vb5rdwe3wKOHYZf+IAUOS8sZCbli7FgWqcnDbiLagZ4YYPZ6sT3nzMtM2t9ECGwF81
         iqDu/GY3s8lk53ucdgfpN14QPppjhmOgBF1bcB5wwAozOenTw6WLtro/Iq7UCEh/9Ck5
         /9H4ujURiQfvMRdjyUKjw5clMPHfutrCWbXyi+cmcqVb7xWU69UnfwPFMw2mqyJPBhPo
         Z/SKdQNo1+fd+iCA77abDkhcbcB/s1ewqVANIr/U0Y+LVC1azuOHFjmdk13vPD+tb9kO
         T5vRvpXd4NUhJpBQbcGJem1/7mz5f93L7KWJw0D4DJK+cyIYTFmc9hQTGhvW1NKHVSfu
         N9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975028; x=1798579828;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
        b=Pg2zVPgPyRvFHKjNxlFMETEwon7KDqPVD4R5LBHehIrBgx+sKFPfaHZ8L+dbgttQjU
         D3aprnd7np2bKXu/XhDzAXX3h7rZlPoCfpMPziyYuyF5U5U1k+CxX4kb1STPaKbYfqGs
         +RUk8SrO+jEcrSX1tcglIFWcYQyA2jjpu+SXoz0bH4topIBREIcYF1gAN4LPSIbKDN/c
         Bw7Eurd5KAvVsAGrknvxzF4CsC00O4r1eH3V/PxWylVL/b6IygjbPFBTEoiGUJKrs7zX
         tOVezVMSxdTw67mlVs0FvCablTef2biBY7T+Sm27dpK70fgttRYgfi3qEXaA7Eo+L7P9
         1ijQ==
X-Forwarded-Encrypted: i=1; AL+hErEGxVNmjs3hwF6579QYhDaiBrKbtCmCHAgoBYSEYoBoge2MbJjj57osZ7PYhyWf5VmT95c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc8dpwAheS769yHdwW8jDDeTjboRjrwm1gat2QxXyju/lSHwuR
	SRpIIffdZlB1GmZMKT2hYXyjxqCSV3Q3BTVD1SSmd3SY9mci6ZM4+WMdRBvh/QjqfYk=
X-Gm-Gg: AZFdTZe6VpQz4sk4xE7KuBXniHqmyIvI3VJfGq4IPr0Mu2QLOGe02ir66R4kuMyR56F
	h2GOjd0l4aAESgR+udiQilXNKC2GU1wOXwh/nltoTlG5MHT9WkcCTW3t5EpC3gGmuhUCSZm1q+s
	kVoSMxTDYQJaOv6b6/1zrD8TOGejrrli014CEwdb+QbK5bTdoWz6kud9S3/XkOjYYbKzFN8FBpH
	rRaa5nKhf559Ua9V6OHUfdYqTRANJ6wFrOaC/TwioDTp6qjt9cFmLDgCVy1sqjdKY2ej5EJD/3s
	sum1/1T2p1o2KMyAj2h27t/0h8qFB+dE39xmUjEPekdJfRaQ53sKQALAnk1BaMn2BiqjgfB4xN8
	cCrR5ag9SE3BG9XOJLc0djZf/G5O13oaOOZkKlVvWjFJ6F+gLzJGXBG4pwWDlmZZT4wdrgo9FyR
	uUTpIbwOMd6B1naHAmP+MhOALtjwKWL1LMFDFn/pM7/sqT5pLd/qDiBKotQPIE9X0FO08vXZdtm
	xfEeuq9YcvNQne5nRkoMN2oLZ3g3qrEIFxF6v0c6Yp6cL9YQIiisdWE5nHybLddKUYa3iiunmcb
	5recQN8TITzG9vmGJIJ2aDvj8cB0JrVmsZHQfmrh7LE/vOBEW9oZqx+P7cxvR3spgGhr0fssQsr
	oGPRH2zgXsb6f3ub6
X-Received: by 2002:a17:902:ce8b:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f7723893b7mr33270055ad.45.1797975027853;
        Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm22821415ad.18.2026.12.22.13.30.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Message-ID: <63a2527b-5b7f-44d2-a400-2e07268cb947@t0.technology>
Date: Tue, 22 Dec 2026 14:29:01 -0700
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
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
References: <20261218190250.53230-2-gsmecher@t0.technology>
 <ayrIr4DPByXTjzfl@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayrIr4DPByXTjzfl@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Maciej (Björn, Willem),

On 2026-12-22 11:59, Maciej Fijalkowski wrote:
> On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
>> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
>> and the NIC uses the value left by the page pool: 3712 bytes instead of
>> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
>> for the shared info, where xsk_buff_add_frag() can overwrite packet data.
> 
> I think this description is out of date now as we merged Bjorn's set where
> we move the skb_shared_info storage onto xdp_rxq_info.
> 
> https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/
> 
> Can you update the commit message accordingly and send v3?

v3 sent (to net, as Tony asked).

I noticed that Björn's set [1] doesn't seem to be in net. Patchwork 
lists it as accepted, and the bot reported it as applied (4c75f44bd87d), 
but it's not reachable in net/main or net-next. It may have been dropped 
along the way.

thanks again,
Graeme

1: https://patch.msgid.link/20261210075229.2611142-5-bjorn@kernel.org
