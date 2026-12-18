Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628959;
	b=Lk1BIM9Map8/O3DmUJqqHSjJjhteB+HJWXe8yDYCjMN5FzHSogdpja1jNr5yi/FyqJdZ
	 bC6IJ1VqMWNYgBuOAVknM+0uklLCkGs3vDV9Ze4CiStEh0PlqHhTJkIuoiD5XogNzXkWU
	 O7h4nFlyzXqOakuNk4GVdmkDjnokkUAzteO+OXeR+hl6EgdV0wG159kK60kTjL9EKgkPD
	 lv/MD1r7+fxOmAQjVzJd49m0zUrjA1Lo9jzJeQtUz0//woUe+M6dTDzmqqtZJu1KnDJLn
	 rSmqTsH8UbhYCoVP8Np4pXy0bj/flmYC7AEAlEHwBnXpI77a4U4KZqgcDJ5u16NonpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
	b=D0nNYyf+4mgNbSWYmfNVoZFGmV8A+i3MES0uPFoN+d+7dWufJE3NEHbVDVs/cNeJ1o5O
	 LZ8XeC9dAz+f4JOieYgvCaUrIar/3xdi0AabY2tW9a7SCq+5sxxOTG6YAQJ2rPPJblLmq
	 2Hr3bDAlt6xSmq0GtWkA4a4gMEhxx9Ff+gaMae/ErU4ewaJKpTNHjSW/AD1YB2RFeqS/V
	 IDHW1iyTDX9/ovvDMhcyuKSLEQN+qw9zlEuceEeMZqOU4DjiDjQpJoyKTIDdLPo08ixmR
	 O1leacNZAARYw6ZqgYeNNpY/nzwc3oEACwhubFKxBiS/6lQUxh+L45f1JGXe3wTDFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DnG+ZgdN;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBD6606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DnG+ZgdN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f01f296937so20876735ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797628959; x=1798233759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=DnG+ZgdN7gkcdGKpLe2BSeeU8+DOyakmTCfLRwm0Y1kouffXMhS2iXUwO3CRXbdg96
         OfXU1r245fOVnJdrO4xXC1QLyD9PG6D159HFuuUaXwJukCaIPlJLXC/tqhDH0TqAmF6x
         DxyR2brJ5dRV3rOe/OQjJra/fbm6LP8/UoZpgx/sl/yLwjBpdv3fzCLhtcpSZfgvpr9u
         VDJ4b20SkSdmrjOfS1Mf9UFhJgLp/h8Gph2womFJ3X4tob9O//bXfHsZs4r2LdQQF7H6
         bxJFOQTPscb938DGM6WW/PaN26S7JxBiAFM3/uvnDVnOGukXJ+ooYJRN/00oQ7/bV/cb
         +IMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628959; x=1798233759;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=UJ+qS5o8Zc8eDNX5P+X5QYQkhDm/gOK/DEGx0N5rN9UJGXXXlurRMlmli7qfaI05bm
         XLPLQHKA8/qMYQvrXRfaHZp/LEyGmlFxBpz7hFAvAg0v8cP9sj8/BOnipm6F5J+NHdfM
         us3aNgbT0ZljA04sZtJQC7PyBSL/y+5O82BbtfW0GvMQXw8LoC6OF0CU+ewKn/f6Amsc
         bLv+47rTr0yyQjdUJTVIuRO3HQxLhiDiUSFA/jg+/kV+aaF1aboXY/2lvJpeTJdDvhsB
         EdxLk4zzH1O5HvapVNeYVILCGP2SOFaQbEhOUzF9q6Qv0i4vV7l/hxd1Yh622whi7D9a
         kIfQ==
X-Forwarded-Encrypted: i=1; AL+hErGjZD9raz+6vd3dfHsSAt2ZvyBOYOAs3Bm+QKqFOnH/cfw+uNjibC9wXr9aBhOFRawrktU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhWLpRrviOLveGkocxr3ev3sZFCDhF/JEmDuRPL9/AdkMojpIT
	WDAMruWQpUyWmkq89mc2PR7IylfIEsALspf+L42kXpfnpVzcjTo/RI3HeG2ZqujagXk=
X-Gm-Gg: AZFdTZfHWvydFQMJLUxH94XslChiKB7f3EASuTro4wD8NH2QNM0c+jIqhUrdr5tEuaE
	0RixIRdtc4AOIKzP+hvlAAQcOE8z2aCCZ0c975y0L/6qK4SNw0SZeaSVQD65iU7Ub2AP1W9ui8T
	FphA9QzZiS7duq+s87P7MneeHfNeIWMXNCxfgSx9RS48cATvs/7T8gSJPZvZ/gDK/MzsserAuXh
	qC2uVXJNheFY80L3lB0VB43RDWWnE5WbfbDJTlP8A7rDnhoauGMf6LjDcllh8k/lrz5G6wyuLXD
	OhjGDfz5kWPmKl43W82Eeav+najUo4F49mz98Uxy1a81WfnPVakbCRYECIwvo2DQqryG1u21G7O
	WJ5X4tkdmnq4Jsn/WQ9fpoAlKK+L4SORbneEGzhuMEoq/3lIVXl2ZFvGZf+OtrsbbZrgZsKm97V
	9IeGvg6Ktdqi3RbKz5FJCmwa3UhadgZmz7KG9nrKnNwjA/xhDZC/GqNgxMkLW6glH1utHTD6phc
	3rhlVEAtCvLb4eP3M1j5WLAwRG0hZrcP3f/afMaD7nwqSrO3yzzB7+cb87JIrMDhafGLOcfEKL5
	ESSN9Zp/HwOyLSM4EgN1lzgIumYTk13yPKF5hHQoGOmOy67KTQ6bAiSEvxMQN3Ix2yJZ+Q6fJDA
	8w1tjFpbvePLzzXha
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr28863545ad.43.1797628958760;
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm101932605ad.62.2026.12.18.13.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Message-ID: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
Date: Fri, 18 Dec 2026 14:21:10 -0700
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
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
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
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
 <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Joshua,

On 2026-12-18 13:40, Joshua Washington wrote:
> On Fri, Dec 18, 2026 at 12:30 PM Graeme Smecher <gsmecher@t0.technology> wrote:
>>
>> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
>> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
>> copy is leaked. Free it.
>>
>> Compile-tested only.
>>
>> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
>> ---
>>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> index b4dbfb1ba39b0..d40aa660325ea 100644
>> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>>          err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>>          spin_unlock(&tx->dqo_tx.xdp_lock);
>>
>> +       /* With zero-copy, xdpf is a copy: free it */
>> +       if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
> 
> I think using the mem type here is a bit fragile. It is mostly
> coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> its own problems, as pointed out by Sashiko in v1. I have some fixes
> prepared for those synchronization issues, but for the time being,
> perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> cleaner?

You're right. tsnep already does this, and both gve and icssg should do 
the same. I'll switch over in v4. Are your synchronization fixes coming 
soon (and should I wait for them?)

best,
Graeme
