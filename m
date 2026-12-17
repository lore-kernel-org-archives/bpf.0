Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519457;
	b=EukIDCeZryueokRNJrq8aE7mqOhEceNskIwEnAr+bH1Dmg8jiIkeWCeP/E1RgISj5jOr
	 +0LxnjCqjMrfD61IS4kMtkQ+BfTvVsk2kopcKX4U+QIewHKSFCdgKNfxw/jMviy/OBv/v
	 2/8eNeT2nR7WsOJ0viC7KIw/ER9J8KdQh+9s0Hod9y3+5MGju5dIaKKtt0BAE060lNb40
	 i8EY2u/uArnya3XUynDojpS5x4sVWBHEyeXqwBopgZHVl5Lj0tuJZ2JrzXjiIG0zIoVzm
	 q7xqbgdjb3rRDQJDaG7lZY7B5DS+1GCYQMPL2GisnGJejqwHcsJH10TDxV3kNgKsOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
	b=AOFyzIew0Ws5LyvM7oHkXBG5+Tc4EvquxQLa7CaKbMtRjwMnf53RR+ypIbOynGXkztzp
	 oTqCbAfSk1KTnrVzkTd128rrVkEcTHTlMg9SYcnOiH3g7XZh37CJjMZAtXvFH/UyGs0A2
	 ATkez9B+gw57OB9yr3BX19xWAHtmkgd7mw2njH0N9xdc0yayXOUvoFj8wz6+lJZ8pvdmv
	 0d4ns3ULLgsqi+JCS/d1M5kFTNgaKbxYC/CyQnvTyEjCyNQnOLe/AaWCbpa/fMTzHgLr9
	 pEPrUxQpfvEsBtEGq12wmplnu2ByZ17MmjzLO7PvuHnu1uOVL1rEJ70NZpiXzX5IOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=DNdX4ED+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11A2606A33C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=DNdX4ED+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7847825e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519455; x=1798124255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
        b=DNdX4ED+v9tmVLHt4S6CbXRzSKrPZFJbq+lpyoeIoS6PQwh0sxoWMtcrw8YWrFhuZC
         uYnbSZoK1PotSN0rh0j+OhtH2be3EQ+2FhswsG6ggbvtLpnj3zyVXfXW8AUgIGCL+3F3
         u4SIiJcMwdKh/9WS4jSI4oB9tQ8265I2mRrMfrauO+XD5aPnLd7li9ZLEDBjn1zq6izq
         8FetPgIS9lKVKmJ1rdEulXAO2B2tPcdippjWFNqJwBifVko3IW3B6vV1Az5Q1XZILxAx
         PinAUqi/PX4zKlwi2DKoQQAInPq7poLy8Q+nXRmy0Y3nSU5v99+OX/D+DsWLxNCBzwlE
         sPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519455; x=1798124255;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
        b=Kz+hbZbeEZW9+CgyDIodUlkrMT9E+PixalgTZUnVE18S0oLDvrwE0O+lRT2RLKIBNf
         KuHXjmnXK5psU0QL/gHNaKbAfwjyPtibje0LdgUIL1pjzlH/GPDHg/Up5/t/RCgEJsTd
         jtYoC9bbN6X1gPEBuH+4n0Dvo4JfAUYjqOT+P8jCxwqTFmyqfeY1YkBiOhKFiakmuV/d
         BryIboC832y/OvW5vddpJQKufofKkg+d/RVRIEHQAXdlz2kQ6tOaJAf0nVDKER0dNrpA
         hhOvL+wTCbdzcpf+ZaNFWOMd1FFJIqZDXyMLDVfB5dRIGb8u1gUJd0AhYo2B9uMyRJtM
         H0bg==
X-Forwarded-Encrypted: i=1; AL+hErFnXWZ0QIi/ENvhGGDwcA1WmxLMYnNsGU3BGn1o027TUvqzIBd0VWWmjU/PUptYkHNcOZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkYLJ/DL9/65ccxdTtozcBgnFo3fU8C1LJfNReTmvJ0+qe7RQu
	478G4wwS/1erR6T/kCnJJsNMWtiyfpYl5qU4qaqhCg7RLXMZT8Sdv2QYs3J44iq4+XE=
X-Gm-Gg: AZFdTZe4yIzR1xzQctv4png67nHHrS3j6OEs9mnM53CzjXnGHR+t6RmqpG2qOcozpV0
	2RRvkeBD0b6oDmRz+1n74zXG2IE7FfSseGDzUgmYSH8yAZS1MZrtGt9sccuGIROP+9+JWhmIjOH
	duFELSWEegGrARxDUn9JsyLON8IoF6xOx+aGCfyC51RFqRen8dFX93F9suUsBo/cXn3Keuml2h+
	FaNICHcu/LeACn2Zd8xfLTZjJYFwMk0aK1MFd3mT7d4Ga4217KL6vZUSkwP8RBsjBQdv9qKb1/e
	DNMcJ3ptJAfE2XRqeFRgZXtOOy2J4sVgufXpiH5NXk35xf+ryuq64biNLArstQcXNW3ldg2iLHD
	YYs09vCtSBiA7EcM8d2+DypiYF0fT3QJU+Ux6TXjYpLAUclRx7V94iMh0dGhcUP7cz8JphpYbL7
	zskQbnjiw5co6sYyqSGjM6Z5wLOcp5T7jBqAfcs+yixrU+KQrKaWath6gXgE9ONNhttEduOq87S
	Vrn9J0jftKnehZRhWF8/LYsTSkNa+DfDmt6n5WAJsruzOdW53nzMFrJh1AzsZ7CuGtKpkU7VF+T
	wHdef17iyjZXOTdDGsOypdQnNtue+OygF4b565Qv0gGNO5ZWGRHDlrzfvpEofPS7Olay2BSGcyY
	wrl2J
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr39171725e9.4.1797519455050;
        Thu, 17 Dec 2026 06:57:35 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm90516795e9.1.2026.12.17.06.57.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:34 -0800 (PST)
Message-ID: <992b5319-6ea9-4fed-af63-a4ab5ddfc536@blackwall.org>
Date: Thu, 17 Dec 2026 16:57:34 +0200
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
Subject: Re: [PATCH bpf-next v3 06/12] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-7-razor@blackwall.org>
 <sashiko-outbox-275502@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-275502@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: missing RCU sync when moving legacy XDP prog to multi
>    link
> - [Medium] net: unconditional synchronize_net() in xdp_mprog_free()
>    stalls RTNL
> - [Medium] net: overloaded bundle rcu_state in xdp_mprog_commit() stalls
>    RTNL
> - [Low] bpf: non-standard multi-line comment style in
>    xdp_mprog_validate()
> --
>

The double run needs the reader's chain->legacy load to finish before
the legacy change and its earlier fp->prog load after the link change.
Those are two syscalls under rtnl - far beyond any OoO window.
In the extremely unlikely (theoretical) case it happens - t worst one packet
runs the program twice with both refs held. A cookie check can follow if wanted.
synchronize_net in xdp_mprog_free runs only when the legacy program is still at
the tail, so packets in the old wrapper don't skip it. That costs one grace period
per chain teardown. Making it async belongs with the dispatcher batching follow-up.
The unconditional bpf_mprog_defer_sync is deliberate - one cookie covers peer reuse
and the legacy wait so a member replaced in place can't run twice as legacy. Attach
always swapped entries and recorded the state anyway and the extra wait is at most
one grace period right after another change.
