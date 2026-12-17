Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508449;
	b=4ce/CZNQfM2uOljIH/JoFfqvwGWH1IBeqs8az8KUusSvrxFMGaSHbwbGgnZgBw+nLiyu
	 iaG8KzVZ8txBiXtOWqjQMjPeWboQ4bsydHS8bx4cXNXn3QCTxlcWScIlJzIwN4q4AKb6D
	 PJhJNBY5z/9vXNZrBaostRK0KVnJTiVcvMXCdeT0Q5YOEV0XcLfJkRWGlbMnGx40F/KXr
	 13O+kspgIXNQcOBS+StJj0Wr6hJ2SEp3WTt2t+zudqCSniLDq6kAfwxT76EsNv7QcnQFb
	 ++5ZAmKb7GZtPwOFDRTufp3L+PSgFqUjbgoHfXEfWvJ9fcTTyqQfKgndSurOWFliazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
	b=H0vw5XojsZ/s6Arhd/YueujIaJjDMWZ6843Y8hnfefY99Rh7H2cJx3PTIiAHpCb3tDaY
	 XDGlw17PP8toJCz6QVUu8nslkJBQ1GUxuyCUcF1+1DR/A+Qi4ZXZAdjvHMotXQ/w+o5CK
	 AIfAhkKHgbP8I5itJ5g7evnT2Qnsevj6noMMgFQsjJ16IsT0J2WS+E7eD/v5Ojn4DEfmq
	 R5Jr/KTUXSjjP53S4+UzAdyStt63QHPukTSJ94OcJE4UxMCHNHYwHBRW0sEnFTN25/wHO
	 8ZbKXF99IouLtYRQ1HoZYBOuq+ieiO0Jl4dXA2mz67EKgo9cmKTgS0DfcdnQB3M15EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ol8DEGc2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF94606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ol8DEGc2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8555455e9.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797508447; x=1798113247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
        b=Ol8DEGc20f5n+UATNtwPZCL+/HHPi/oGabCGSlMMhqNSEqbP73w/mwtwkX39zxAaXt
         ounCODyvfplSuwDUOkisa6wg4pIMpQc9gB1AzNSu93afNcSIlma0QIC4dg9NT4sj5jeK
         W8j9h4ULgE9HHtF5OenWAh61fo7yUysOdfNzp8jmZY9IXME61TYZSWe4ZcG/V0rexYAe
         tkeBHs+tX43iQCQOCtIjE0WQzRC/BSijX0dBW6wV2W8DlJKdooyjlg++9mBrfgf5qbig
         yFXvQiilcMcfsC39MwLkCuHmnktIgedxuOvHr4kNZiNRp0Kgk5rhwEg+8hnZE7Xa8pag
         KIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508447; x=1798113247;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
        b=Z9PuveInzaI050iwoBdG7i99UWUYKRMn3AEzer1EThQbt4tN1fQQhM2hp8Qn2numbZ
         JpaSVHDfFJkNnoud0d2NcIIR45V4B6jB7jCWwYkhKNS+L+00MuxweJbt8F4iR+Ylp7Mi
         8bHgP/yIpYs8QIzNtXU7eE6nGIzvwxrTkXTBwk2QyJaLxBEk93jE6YBn1QH//fC3dk3f
         WTCfT5C+RzioF8wfvMdNZxo8F1Zr1QcgApq2G+5yXMBKw9xOgaEJaVPLn78QtpxcwVtO
         fNdmJme8E2+tQ8hA9vagNzzjmnRLAinouRFW4iZ7+j9p/DUsXoRAu5Oa0MbYEOQhEl84
         ThLA==
X-Gm-Message-State: AB4q+uHF+y1dKi1GTdPouzmf1LC9Y1FivLQmrAakkgGFcC1zFVheFtA6
	D/GmahX3HrQ+UkMfV6uqNcRgZUYQU9zJZBREwKVXww+k8EGPDrpIKPSCKt1LTPMK2m6x+SE6FIQ
	dDfQb
X-Gm-Gg: AZFdTZckhPu9EUAqqCWUH6SbOEEaVvb1+z3yZ+k/R/Z3d/il9yiRbOwx+40rBVJo2hx
	AOks8v/R6W5mMTgZjqu3HqNJCCSG70F4Be8BPcwC/NiSJkBC8KPhPUwoZbAzGx7luT7TC2YyhZw
	1DopHJpGIBiGPI2Bf7chEMnWXuAJ122KTkoG0OZyL/bQKJYt9T6/aVsxJAD8a2RCV34mKjMeUMX
	0UUBhU11O3t02y0dVDGqAzo4OmvJ6luAJbnucqGv9QGfIeE3mV1Ap4HRB4yG8S4q+MAbuBUFIpI
	MhMCj5XeA7c40fTnphL2l1JcF0qMgc7uNDbsE7OvLqWzEk5Jodl5MuibwtQiSwpI40Gb5GgJoAG
	76cNYp+1QhsqZdGN8/NCTS6iHBQuWz7W7TDnEhJwuNnavcrTCT3SFrgn+3wRcERzRfxGa6CyG/F
	DptPgdg3saWjMdC3C64bBysKqILDuQf9vUBGtS17GLAxEpqMh5e6jxeFy6LkF68X+bKm7Pya5Mp
	nXdhKHuMs6Uaqz00QfZD+PmCEthCAsy06FxCY1VmKMtuUNkty8Q79H4ZWnceEgFFsbY5RojMTad
	8ejYfqT/tHLAkqUvOpaVdI8Vx02oQhnupWl+LVwFYGE3rUay6OJFRooTs+Ln5ymIT9sIj9cZqlH
	h7X7J
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr30928125e9.4.1797508447424;
        Thu, 17 Dec 2026 03:54:07 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm171272705e9.9.2026.12.17.03.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:54:06 -0800 (PST)
Message-ID: <3e8a6971-dd7f-4e70-8e3c-28f14813ed59@blackwall.org>
Date: Thu, 17 Dec 2026 13:54:05 +0200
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
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217115001.918841-1-razor@blackwall.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261217115001.918841-1-razor@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 13:49, Nikolay Aleksandrov wrote:
> Hi,
> This series lets several BPF programs share the XDP hook of a network
> device. Each program is attached with its own bpf_link through the new
> BPF_XDP_INGRESS attach type, programs are ordered and queried with the
> bpf_mprog API that tcx and netkit already use and a program returns
> the new XDP_NEXT verdict to hand the packet to the next one. The
> existing netlink and BPF_XDP link interfaces keep managing a single
> program, which runs after the links.
> 
> As Alexei pointed out, the series also needs acks from netdev.
> I'd greatly appreciate it if someone could find the time to review it.
> 
[snip]

Please ignore, had a problem sending the set and only the cover letter made it.
I will send the full v3 series with the cover letter in a bit.

Thanks,
  Nik


