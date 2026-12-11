Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026594;
	b=Ru2sO67IGhOTOBTkhrIt0GLlEyfX59u19puewbfXfbgK33rP6bHunDEadXJlToUdC6PI
	 +BXOxQ8e4KDTMJT5IKGV1WZ1091f2feMT9o4TlrzS83avS7EsroGjSjDby0NFP1sq8+8Y
	 wLBO2M8Ry8pY1MQH/QKJOYsmw67LNwksaEZ6DEc8GWgsMky0jfDTQe7DGQf6xr/UmXgJj
	 CqWgquN6HSKevlbagJmIIZKGq6sry0zdO8qq2+SjOdkZiiV6w0ulKwTcfejk0GmEdT8o+
	 kWwwifzlQEE4WzE5eMcW4XTi/doYzUjMW1C3vqkboIIfbEvVYXHMZgBP0ir22FIkZbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
	b=KGnkaB842XbjqvXkle5sB6aL+LDvGjkoal/UpauuiHTKETJapXbuyNC2rUNVaaHOOFKk
	 igq1G93l8zjQJ84uotS0+8OhGGjr8Qw84wmN7njA8JkpVoY3gkQa1ToQ3JWU0I8N6o8g/
	 EsBH/j0qmHC7hOswvxYFu5WdiUWmpxKh8fK0l/t2gWJIeq2BOD2NKcUfv/ElGk8Z5Pb/j
	 lrIz1CuULU/8tOKPLRwqT/QUm8mrC836bCYMVLleFHatZF/8+3dN3w7r4tPoGQfdnIyQn
	 MOmOmqdZfrCJRCkWtLKrmS7VbhT5oKV7n9O/Zymuk+x2zFyCPSy8ZrgijjLaCzKwj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GXI1VKOg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C31606A6A9
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 22:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C31606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GXI1VKOg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso4204785e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026593; x=1797631393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
        b=GXI1VKOgXYa/cPncogYMlmehgL7pBbGIREFmE9r9RbotaMLBHmz0WG+/g7KHq9P9ux
         OTmLcu9lDOOsvJemZapsoXHEb1hBv2cIHIbYIr/Y6aSeCiG6aj1Xj+ttgeJOrwWdeQVl
         fASLU4QrC0KHkqwnK1pyvrWN1vXLq38v645pLtoEt58IhlALgiwJ5VnF7y6K9c/hNmK2
         GkQfgM/ZAE8+USxyjLQq/zsrhbnKqOQsUlY0a3F2vULQH4yG1n1YCrJI6FZPDQ7rKcg9
         HgoaF0s0EuniaXwmaMaU5dCrWg/n7Zrz3RSRtx/R27PA3jOyL/e2EOVvQ8oLRmHqEgkp
         PGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026593; x=1797631393;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
        b=kDMZeCBs3G+dAPkkMWtCYskMEOCJ80qMKLhlaaGPPB3Rx9jngJ6dcq9vkc/ueRSkUA
         ggcgWvC6f0brYEMqgyDdbyw1twMSIxOHMc1CbCAzWwvafJa4GR/ydY2SQrGY8ilNjngu
         9+fr+DO13Bif4kGDiNx9qthruRNmfx6UcPMrRWgvJWhCslU7zeOE7m4cl7pDngXKqgmL
         KG4KmIbqEb3GIvUG8R6aMeCDCpVgueQOxDdFU/2/aPidJ3OSPPbbXIfULzDaI7WuKi98
         EAbUKnukXVAWMwnv/hIYJJOfqdyzYs8AogA/m84HD6ln9MfgB/8EBEPTnxhBjQaVy+Ay
         SarQ==
X-Forwarded-Encrypted: i=1; AL+hErFEpwmBwSiJTUDN8GyJ6g9XxfLusZi29DBNZh5TlY8nCD0aQ17jSgKPYenCRr1kVD57ORA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XpxMFmXVwuc6zv+MX/ONUH9zkc/5hz3awFZ2ASoAD2l2i+jCt
	vxLGafMdAUmeS9IkoiZRa5nySbQWdVOZcLlrcs3BqwEqAAhrtnaxpReiGjVylm4aXog=
X-Gm-Gg: AZFdTZd2I9GbJkjoM54xOvFE2Axmanv/lfSBIpILp+Lb5uJK7x9L1TQHDkRIhwSqsHy
	Rd1TsmRcmLbONt1sS27SKryX0R9GkwSkO8U64L7GvhXbL1gmjLO+ED3HGYfRMBRUgOwtXUKlTv/
	oYxogT/PfV82xhBkfl8xwGaM+sfqGGsSghKwmRPPDAlsnKGY0aiHZKTDAJU027nXxrXPeJJG7Ss
	RaSqkdryR1h+eTU3VQYBYx+sGNGLWMXhrH4co+DeNlnBP0eT6/0upGaW4e04Jwqe3S2XVKJSTpl
	C7kW+jJHGuRncLc89718nqi7dAu0355MpC4oh4jOVyW2Q0t/DDB+5s2ChB4xQneWLqVq2mkDXN8
	dfDoLZrOjtbRSQNzjKDVwuPOSXThPTIoDt7OHCpdAdV0BodY/CKWdfHcmUXirT+iIIzZ5xEGgs8
	LUmWH1Zh2N75K/0Vs0HJzMkBCY1ajVt05Gar5OsQjkAaec/nVErxdbN0agxzlTZ3QLdKI5cKur/
	YxD8AcMdqHFT336OlplU4k4Q4XXJ8HSSbcEhUlAUsAhBisJ13Q21/Hd39ShmiUlvJ2ueNd75Jm1
	OAyBnuS+YQO7JsQrbbSqb62wdsRL0SdGd2tVSoswWWEWbbOEDoW67VApA3x32pDoKiddh+GUQ2Z
	fmDvkpQ==
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id 5b1f17b1804b1-4bc279fdd3amr85076035e9.7.1797026592913;
        Fri, 11 Dec 2026 14:03:12 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm8138225f8f.9.2026.12.11.14.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:03:12 -0800 (PST)
Message-ID: <f50e410e-7baf-4c3c-a0fd-4928a4f2f776@blackwall.org>
Date: Sat, 12 Dec 2026 00:03:11 +0200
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
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-9-razor@blackwall.org>
 <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:17, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> -	empty = !bpf_mprog_total(entry);
>> +	legacy = dev_xdp_prog(dev, mode);
>> +	empty = !bpf_mprog_total(entry) && !legacy;
> 
> The cover says that a device with only a legacy prog has no wrapper.
> Not quite. Say another app attaches a link and exits.
> legacy != NULL makes empty == false, so the wrapper stays:
> 
>    legacy prog                       before the link  after it is gone
>    --------------------------------  ---------------  ----------------
>    cost per packet (your numbers)    3.3 ns           9.6 ns
>    prog_id in xdp tracepoints        its ID           0
>    native: replace xdp by xdp.frags  ok               EINVAL
>    generic xdp.frags: jumbo skb      page_pool copy   linearized
> 
> Only a detach of the legacy prog undoes that.
> Pls give the legacy prog back to the driver when the last link is gone.

Yep, earlier Sashiko flagged the same issue and it is already fixed for the next version.

Thanks,
  Nik

