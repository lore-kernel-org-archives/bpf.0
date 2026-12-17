Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519066;
	b=TIYYpIzaUtJ9/0UELyppp5dbIZnwaXKHfCJe8Ob950s7Qyl53PZBzqBmaXuHRt+LagGT
	 haywD14ycjqOAswPQzLRALq3Sg3kcJVnBkzhH2r/SnyDMOdIGZ41Rksf4BVr+jVAz4XCM
	 d2wmmCLGbtTn+pxm6MoeLUe9xL/lU7OqwsSIsp2v/oSLMYwCR7VQLPJc4qSR0zmOgSYuO
	 2WvECyQLUp3Y8gqZQ6YCsJJRX6jxqsQXoHyj+J60x/TmrkEbQ8ZSbU2JEn1ppa5sOpv7h
	 ByT0L8E2nrFYAYG1Py+7SYdI72zUwJbs02KyUcAzsmOahxRACilzE0fhq0q9zM0vvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
	b=TH0oOwEpHeIX16VSfvjzq/7Gl/oxN22eNQ2FrRD+ubsJiVvxaRhqmnMhqR/2cetqaLv9
	 xNzh38xLN9UD8fFF7SnCUtqYQoDJLwEkfgoYGCT56rwyknukMOwkVeTFK9Hgg3g0JwM4U
	 LECmvkChqkJoZ/lfB6mR8b9KB5d3A5Okz5j3rsDG319rG/QyAVXKIEg22RVwtTyP+wIBW
	 pL29tKUW9FAlkR6p8j/LSevtO/4g5EDiZ3h8SkCBQSUfVPhwJeXU3x2xt7mKUWhkLNXGw
	 geZHJui5642oRjwUCzP8koqoMGs5EUN9cWH6udx7TbSCNPOR8/tDTyxb/a1ewqkgy6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="Tl3n/mTw";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A628606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A628606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Tl3n/mTw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso7135385e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519064; x=1798123864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
        b=Tl3n/mTwfytHWDDAgy3wBhoOP0sIhYQ9sxxmewua//9Q+wzkeliJS5XV8do7Vqku9J
         p+uKrN0HYDyVgHd9FKmm5LA2HXBq8YC9BP53TgLdqlNqJKq8TWv/1Tr3zpH5qDmrW1fR
         /zLIV7iWx/B4ZL0w/Axm07rwairjsEuUU2vtGCUKx2uph6+MJ1tAIs93odWn26VtNC5Q
         1PJscGB1kWyILeSmqiWOf3F9ZiMAEtTSAZPL6fRdwZ4WhHFYKL+L25Nirq5P4WWKuUxS
         owKIy8GGfottMtZ/ZI0DHzxNh/doZaclKABigJaelUyDe3saDg+fre78D2buQTJQX0eB
         odxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519064; x=1798123864;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
        b=Zm737atIiN7kDSZhxJbmEbhWtIKpo+4AVn13mFm4i13rdJuJYWLbag3b6T93De4p0b
         a3RQ+9VzbVw7Vmey14Laqs+dCPAqkJPYmEBlh9Xvk58bZm9njT1tNYD4Ua8IhRfgGLNM
         3bgVYbJiPORah/iTnUp493zlKQO5Oevv4tzcHLJj/Vd6mHyqwL06Luqqcsv3ZzLRijo7
         5HeMxr+rFEtGPAwZ8UYizebdavUiEXCH6xCE3zZ8yvFeF0aRziErbilKqexmmVwT9xIR
         XHNy5Pa2XuTwHLZ2HzTX1fIJhwDwnCm6ZJBLNNB0LqsvTmZasSJPOlVy/FWK44JbGtlt
         pGxQ==
X-Forwarded-Encrypted: i=1; AL+hErGJETlfGl/Qe4zA25aS7S9nYLy2auuRzSImCnF+Nw7BUR6H7AGw9v9MgiR1It60bkxKIow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTRRhg9PmNingUajETIYnVr0wTNg5AnurBLO2cPtIdOWxoBE8z
	ShxECwAK2kM6+iW7FkiwXoYi4hl/DNXVmUA59O7g2l+bkewuLCRpDwlMTEXVT5JYWzY2fI1okJ5
	l0qhQ
X-Gm-Gg: AZFdTZc5obDCJW/xuqsGn5nZuEUAc4QTSfCNEObUoYzTDcCIilJyjmgOrCfkZmCoj8T
	9N5eNLLd0gOmZiwLCvW6PJAnanTLOhro8yA+vGvvT2+yL5OFNltOPb6h/timcdNAelLrc0R1Tmi
	t4Z6sIwy7+o2Pom0IwPr5rTiqdOo6+rYz14ouX5cHwAERuMLYHa1ElvaVsmTfDQUXciW2EL3JsK
	FXVryQ8VER3qUSrHhMf98TfleRf24TiFhHak+uHDInFDyV4d2TRhYEJFYQURfX2C2ORy6Czjec3
	MfiR5KAF5OnQTHNiRdC3lLS5fhGzDz/3LumP0MrJUZDbuwcunH7uvcMDMi4zCGKg7wcr3DPQIef
	IU8Up19wuzGsN1YNrKkj7E3Oal3d0d0I20KMcFXUlkMxVKPr+iWM/M9dj8lVBqSE07EbKlWXxzo
	p6Hz7ZdFSn/a8iTzMXChbTNjsTr2jPOz1DVIH4waSpAFcPxFNhLGWmw+d0t/oMrpSVwCxCUAOhV
	0IiSYDlj1zpaCCEfkawgLx/miAE1MU+KL+2ODFQZ1abYp5XoSYA67nYxjjk8UG/7lh6UDV7Bbw3
	fDccyzFwdNFnVINh0zsQJ3yOE6v0Y/k4TBupBR/t7F1iegYrezjbnkP/2dCZWrVkjAbxiE/Yzyi
	IZaEbIvEBGxbMRBYcrK9DXdDFzQ==
X-Received: by 2002:a05:600c:3e86:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd9deeb2aemr35529205e9.0.1797519064142;
        Thu, 17 Dec 2026 06:51:04 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm106550655e9.8.2026.12.17.06.51.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:51:03 -0800 (PST)
Message-ID: <f077c1fa-82ee-47bd-b5d4-e6f4d2a8a200@blackwall.org>
Date: Thu, 17 Dec 2026 16:51:03 +0200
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
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-6-razor@blackwall.org>
 <sashiko-outbox-275481@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-275481@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] net: bpf_xdp_link_update() rejects compatible
>    expected_attach_type updates
> - [Medium] bpf: BPF_XDP_INGRESS bypasses BPF token delegate_attachs
>    check
> - [Medium] net: shared xdp_mprog_anchor dispatcher starvation and
>    premature eviction
> --

None of the these need changes. delegate_attachs only filters
expected_attach_type at load time (bpf_prog_load) and BPF_LINK_CREATE
never checks the token for any attach type. tcx and netkit accept any
SCHED_CLS program the same way and a program loadable as BPF_XDP can
already take over the device through a BPF_XDP link. The
expected_attach_type check in bpf_xdp_link_update predates the series
(382778edc826) and applies to BPF_XDP links too and SEC("xdp")
programs are loaded with BPF_XDP, so in practice old and new programs
match. The dispatcher miscount is the existing accounting of bpf_dispatcher_add_prog
and bpf_dispatcher_remove_prog when the table is full which a legacy program
shared across devices already hits. It only causes a fallback to indirect
calls once more than 48 distinct xdp programs are loaded and it is better
fixed in the dispatcher itself.
