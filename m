Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667683;
	b=YW9rK+agignHLdwaah+LrVyf52xaGNyX+C2rlzaHLMBEAwnqzNNnT9c5MYDm+AU1gYVR
	 2iubuMDoe3ymKYNCEUmy09QtdTFYEdX/3mz7k/xGiV3DACZeKL428lCrdN8jDolF5O3Mt
	 3ig7FvPxZ3wLH3I1E0sZ1MqlEFITXxRvVkiJQMrPXVByQT5ySkKBobWAQJRAuPdDdVdK0
	 kH2zEjBdAoFTNBIZhccTpSRW04vTGtF9ot2pt1HOCOjQESJEHX++RowKOAu39QIvLoA1m
	 L4q9INc4ShJJl4bPstEJGyXFUMLVJOXCOEGWiwN3Ji/T0EwU8L0R6JIUw7JHthCOYyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
	b=Rg50OgxQD8umoOciQi07FQ4Hs2lkltmpOGNKdC1LvRhQKak6O8+ay+8qHMPip3VuCLIU
	 fb4fm1HrtYVh3vSZqiU/6hxtHIdFTf/94KXVLvJUY6jeamPUsowAsr33ozQWQXrDvOkVo
	 Ea/oU4tHkRoOhZEqlTpfC4n8E8C5kNbZiG+ePBjcCVOk5961wJxEHtW3tB7+OsY/hCmSm
	 3buRuze1l7qRg2Om8RV7du40fau5RyLDjz4g//N459GaSzYxfIZQhBKgyRqu9Aujn1jJD
	 L4EAhnq0oGg5d50opQghfy7OyiPGUTYQkVvRyn6z6g9fhTf7DkPIq7wILK8wVr/iVjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hv00eg2F;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619D0606A331
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619D0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hv00eg2F
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so16000555e9.3
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 00:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797667682; x=1798272482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
        b=hv00eg2F7tKnw4FYJyljxX8SmzTOS022B6KQYD9enfbVq9QRG/ZnRJQF9qZ98F71E3
         Pu2Av+dCrV+1zHHnByxBo5KO1FFG/WsN/gcOMTzvsfxScV6meFGqDBwQKW9zm7O7H8HY
         J0WdBHlvkCwl1CG127BH8Ju0E+uI/mF/wbFkGCG9weKfT0f6GKwd+KHcIO3yPZnF9nxp
         a0vfOigq8b6s3mHmbxLhXZrLVIHrHr03Y6EHHOcEcNRUEu5RnH6DDI9kIOd/iXirollY
         aycMtaZ63dVaTtBV392+jTMCx7NnuKHBK5qw8BYoDafUtzdCy+nwLnhQE6mS+5Q5E7IG
         sJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667682; x=1798272482;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
        b=GE+3q8VoJj8gEeM7Mdo+8DMEJNKd2t2narYETNuAPWOkvHJwJ4rKHtlWSWkbmfddjC
         v8MO6dhFBcJaU4/2f/W/d1rAFykKlMGXh5Khxq/ZGSsJct/BB6jFh97bkUyGH1BwjX/o
         TwCsR1qXkpOxa7dKTZphobAAHu2BjQtpsIw/V4b//6DbZw+M8y4DVlxIaxbPuWiGLxdK
         adGnOGwIvbJZh9TvzQDHZOcEd8AxDudVKcVO0WW832N8h+XvbTHsvkPCr+5yX+Cd/Som
         90G0zAS4kJ3QkhvgT3MWXPxYzyLkSdessauRs1CF2V5LwqKoWpaqd5HcNPzb3xmukuGR
         jf0A==
X-Forwarded-Encrypted: i=1; AL+hErFskZlkGLw9yLrvIyzEjkdLR4w0IS+OngmV7qmkPNpkJiKdh5gERT5HC000Sboyb4H3N38=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKym/+wdhzO09lcDVJDVt5Iv4vPzmvVuI8cXrq8eUF0A8QmFs/
	/avaF/QavIo6x+UdzIN0o9p5RkfE13yaYTnLkriluJoZzMsCQHNSor4AkQz1nM6SkM8=
X-Gm-Gg: AZFdTZc6OQefU8Y5Al1+2Fmk5mdqc8vf2VqAy0pWH+7ApLPEkRCnKIoidBrPii9snqD
	8fHVyc910PgEF5SxG368Ll7fSPcS4xcJqqdtfpHK3kQDZlEgOZFgcBaaRVdTkGgvtsGKh5vLYWt
	afDbtFquK4TvpIK4eVzwGwiJ2IYTKQUehpHe7uDxvOFUjbgRjGmMFr702Npw680BL3Ppi6IwCrc
	kFL3IdaxYKMb6tqIq2XPu9HeGPSu9YBKXHLghUGljXPRxwbE1ziE6+XYZ+IeG1axTq8H817rXwu
	ALDvgOEsbF8iVmmk33ag+iTKlW5ul353u7ryywm5iJrz61QUIQf4CGZaqVjtfCW5EgGLYagK1kQ
	LqvgsQO66JI5jcJoYmCsS9gE8ihFqkmJKUIGMFqENxFdeijlOL8nVfxQyy9w1+qhz9M97QOyI/O
	Oekk0sRh5ccs1JgD+w7SajlW/242liblB6khFP/AgzmaMJFdzwnPNnBPa+gUPEZB4y5s3FUMvby
	kn6KmLaAiEQ2GMCAYPLJah/en8EiD/J/JtbkuTCIllapT6Z2L3BGUjOcgrSlgKcTFczGvIDwsiD
	HwCoELvTygxWPW4frzkM1G1EHqFSxKbewWZDMJQ97Lf6Y5NSMR615Sy3FTpMA/bnb9OUIrSkZHm
	9PVSTvPer1dm1rQaFUB+SfynpCA==
X-Received: by 2002:a05:600c:8716:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdb28d173fmr9788455e9.31.1797667681128;
        Sat, 19 Dec 2026 00:08:01 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45fa5sm2261060f8f.12.2026.12.19.00.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 00:08:00 -0800 (PST)
Message-ID: <b88ca22b-d534-4f49-98f8-5b4c8018b926@blackwall.org>
Date: Sat, 19 Dec 2026 10:07:59 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
 <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
In-Reply-To: <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 09:48, Nikolay Aleksandrov wrote:
> On 19/12/2026 09:15, Alexei Starovoitov wrote:
>> I cannot say that it's black and white,
>> but keeping XDP mprog consistent with tcx and netkit
>> does make sense.
>>
>> It forces each bpf prog to think of multi-prog setup.
>> At the same time XDP_PASS being 'pass to whoever is next
>> whether it's next prog or net stack, it's fine'.
>> Also makes sense.
>>
>> I'd like to hear more pros and cons here.
> 
> Well, there are a few more, but from my pov most important would be security -
> if XDP_PASS can mean either "deliver to the stack" or "run the next program", the program
> loses control over what happens to the packets it passes. Today XDP_PASS is final and
> guarantees that the packet reaches the stack. If it continued then any program attached
> after an ACL or DDoS filter can drop/redirect/modify the same packet. With explicit

err, here I meant the packets the filter would let through could be
dropped/redirected/modified unexpectedly, of course. A simple example - ACL that
only lets ssh pass could lock out people because of later programs

> next we don't have that ambiguity and the program decides which packets later programs
> may act on.
> 
> By the way the same ambiguity also breaks position independence - the same program
> would mean different things depending on what is attached after it and that changes
> every time programs are attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps
> its meaning in any position (i.e. every ret code means the same regardless of program's
> position in the chain).
> 
> Cheers,
>   Nik
> 
> 
> 

