Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492986;
	b=a8kjDEv52N4mh96XU0GtwVgMuPCs30Fzps5zqXt9FaPGn1ahzylXQ+DV8hlEayh7unBI
	 WpO57AbpplAqB5M7q4yyTOpB9dDOqA+Wqm8AltBWbdcADP/Z6jwixSmsH+aaN5mH8Dh0m
	 NlD6v2aGO4+rdm59J56yERo+sDYS7bKiLulfrJobE631jiavFwhqwrlGY48FH1UlO+Vx7
	 90DxdSnh7wYdFUf0gbwfV50iOyTPtZFFJCn9/wN9/Dz/xOvZKb89rOqMCS1OcLCbQOWrh
	 xFa9zRHcWKRztI/O0ZIJ09D7meKKvJOC6iojjuzmdC5BkjeeGUqWGVWrmsq9MDaqD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
	b=4eUq39oeijjdMPq/IfqRR04K/0Jmv4FrSHjn0+2k1YIrIp/lZiWOLeqp0O3FceTBbBT3
	 o+Q2G8eFih9+lsaCmlWlSrNcQOc0PTbvFTVAi9fP9Ig/C3eJVLFuJ1VuDgJdQoXZG8LJB
	 PesiGk9wx9c8q318nOtOK+ng5In/lmnM1o0YBpNGlFLeHmbp4tBRpStrB73seLtssEV3h
	 lwTWGFZallHtRStDC6XDauf39Y5Oe5LgUDcRG1sSHUNLlXvj7ovcy3iHbtfGSFPL/Ogej
	 b3c5eLIGTiGkL5USVBTD2A26bYHloB5FGDQIFbQrXcikO8XVCeXgcPlxTmRPEfqRSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6n+fwp;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8260606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 21:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8260606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6n+fwp
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2469209f8f.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 13:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492984; x=1799097784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=Jn6n+fwpNWUGwDv7Uc4owPOl9g5a/KseB9HXSranUVOhgz3GIp/5aiFwlxTka0hv19
         J4XxcUKsMxIhVzRFAMkkPJdv1xgIclKLHdaB7SS+NtDZ95qOEvkpTzYttL+pLll+LT3P
         TEmfSXJjrPipCPSBrgnwl/HvrCjo4JSGnvvSRRNKe7mTE7m5Fog96IriHEsBKqw0d9XI
         eiUqRHEtbf50j94UnUWdfC8I4ekxHlgAQeaA4PoXfLJEfmLR29XCH86qsz1rPXJVmB0Z
         L2Fefuf6TRqh9noTzO3zx+QmqDaytRDZ8GhPce85qqfMsZFujlCS5xv/2s1h0D12SAfv
         yXjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492984; x=1799097784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=huDYzpvnLyu+v3y/xf0k/fSExakuWAM5ZZ6Y6gCnmDHt0r9aF9dF2Lijc0R7B6B5Nt
         lCy0984Vslt8j/PVvxV0n7Fuoea2fRUj5ZtEA67oFu6cO1k8XPPfkMka4ioVpsk0HMz2
         wIOvekPROXIUHyu3fYD1btP0NCDvug0mxtF16he/hL7tTI/2Ecb8FDe3qfBX/qpxRnD0
         Zg0jFdve5cVQj2qQbXtudNLssKOa4gxcf2luJz4x/tRWmaJYbYM31xfTmlB1q1gNZ4ne
         j3hPex4jK5vwd0p+eNCZqUdHiwlJBc/UsJrmvX2a8eO6ZCH69SfXy7JwcZPDK/oaziHX
         qGww==
X-Forwarded-Encrypted: i=1; AL+hErH7W+QmOVUD442MB+qsCPUK5S7yhRm9lRFHqbR3rxAg85VqR7EzcpfCVa0NNwfpl4zz/o0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNNejk03rQZpjaG93ufW90ihLNrdDh84CpPD7fom/bAI4kk1E
	MakKSfW5WzxJOTGcyU6JPzRB9YRbtoXB3KFF4WbBSwgBynNxYZ8sbFFf
X-Gm-Gg: AZFdTZd0A62ChRR0KUcSStF3YTl+DTU2Szg2ICXq3RNNtYZcwIC0f885IkiuIcwXCL/
	n8lVAxMDsce+u0O4ackKlkwdHViIHus4NTXc1Nonz4h0F253YHuqdjpb9X2l2vktket8K9b/0KT
	zwJLW16TXdQJdtiX+b3GtLo2Ngf/RlL41zEWeLH2InZ4BFuOiNhN7UTuoz8/gQ8au1etIYzp8Sl
	FibINsRciQ7Kw02QxppIsZ+Wr9UEls+niYJjIoYR5wklcpXIsLs+4t5qgPAIBxtWd62ZbEdp1Nq
	zYefx/0xvkRxq5ouxRjABDBIo19TPnKwMre9435RJ19AZpot2RMrYmyYMnJDv884CrXR3lery6V
	eI07+JuMxS0C5vG01hylG2Cf4Ham/ABgda6/SUqnjdo4trTlzelr+Esq/k3rYaqHdaenzVK5hoU
	1GocHIY949o4bfOCjc6Ocwp/wdY+jPXaROHrGQxHqZzOyGCOXlcujc7HLiGBfeof8LLXHmlqAjV
	DYBCZfVLFjNlfGFALaZFy1foVZ4KVGloo/UmymwdEujyRtSPo/CizM/Ic3TAZS29jDyOgIAt2QO
	iidThC4yxOKLrgQKNAe7/qKsAerL/jhPG8ddJRugd+7PHdwRJUn2di+w8+t5FrxR2YbkzA7nq7k
	Ko/MKRJI=
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr30579621f8f.41.1798492983969;
        Mon, 28 Dec 2026 13:23:03 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm38856755f8f.52.2026.12.28.13.23.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:23:02 -0800 (PST)
Message-ID: <433a123c-5a60-4dbd-af2f-112eb67a1ff2@gmail.com>
Date: Tue, 29 Dec 2026 00:22:59 +0300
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
Subject: Re: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
To: Mohsin Bashir <mohsin.bashr@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228141159.295215-1-omermetekaya0@gmail.com>
 <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 23:14, Mohsin Bashir wrote:
> 
> 
> On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
>> receive_small_xdp() passes the full buffer length as frame_sz, but
>> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
>> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
>> the packet into the skb_shared_info area and build_skb() then panics in
>> skb_over_panic().
>>
>> Subtract the offset from frame_sz.
>>
>> Found by Sashiko. Reproduced in QEMU with a program
>> that grows the tail: the guest panics without this patch and passes
>> traffic with it.
>>
>> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>   drivers/net/virtio_net.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c315963..2b58b7e4f059 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct
>> net_device *dev,
>>           page = xdp_page;
>>       }
>>   -    xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
>> +    xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
>> +              &rq->xdp_rxq);
>>       xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>>                xdp_headroom, len, true);
>>   
> The bug looks real and the change should fix the issue.
> 
> I was wondering if instead of subtracting the offset from buflen, can we
> update hard_start in xdp_prepare_buff() just like we are doing in the
> merge path virtnet_build_xdp_buff_mrg()?
> Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

Makes sense, thanks for suggestion.

Cheers,
Mete

