Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198416;
	b=m6m+xvgSTKGpJRpLkUY+sHfWnbpgbTWrUGL8N6kw9qxot8NDeJ0nK2OHsaaIN0wrAfTZ
	 89d4vg312HL2GKHCMEYuuFuZ0UlAYulGwZS1rPi0ZGp+TYGvo/HlGD7vlgomZktWhv+hI
	 QYqQMVKqMNeVqcc/T4WHOua68ycso2YjQgrhk9pBA0airOyktmvnY3uy6yz2aFk3Di+R+
	 l5PYyOloh2NdRNlpHr1Q46Q4euLfxH3zkmjbcF0N4g/yzAXFx4I7XfNhHELbuZypdZvd7
	 HH50WoViJe4FpjdSQq9JkKlIf3C4uTfIpuL53SxvArhrxxc1nqwXZpFNHwAuROb2adQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
	b=cjAPlNc0VMMBTstnkTMqFoybLcY5lEH9JhsegguIQJlbNRP6shs014DAeSVbxroktfxx
	 e9I7E2uxbddbF8OoI/RUAd0UQA4qIuIIW0OYOzh33WEZ6d6sSw8d1E94OrjvMDmTxRQEL
	 SxYEAyfm/5pLciHumnsV6wzcBvoKL0WJDdnrywBqGfarjGJwFttIQyLiqrWT6TSvoNwN9
	 dFZu46cNKHxauDNynROMhCagqLmGTUpyR1FHKj/9gCgrA6+uEST43k5WyeUyzMwmE3exr
	 CUX+NmP2Q237ni0xLonLizodRS6DusdNW//5QAsn54wT49vMLUn7WSqY8PjMwnrGBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WcbZFzzs;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9021B606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9021B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WcbZFzzs
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1920056f8f.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797198415; x=1797803215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
        b=WcbZFzzsq3wyiKH/NUcDPSKzNyf9IK04UQyHdbtW0mDRzOEUDg9bXS5a/voC65dDxt
         MnWYMfpMOc3ZllQiN+C39HIOZXN1EzNKKbWomQWhzkp6cUwnoBeH3I6CbW6NHbZPsgtS
         S0u0BgXt9tIaNBPS2Qxwr/2dRiJatXI0A1zstQqkSHhaSg5fZ5vIP1KryCfecfp5vN0n
         eYU/Tpjveq2qalQvX17vUtJMaIzYgVCy0GrRy4e8Fcd/6AeyHhjg07l8NOlbIQ/nPgAP
         60mqgPlIMhZImwsUe3PvY6SILm+nmzPnTar8bGHZuhx567j/Abzs2aLwjQubWulq+qvT
         NyIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198415; x=1797803215;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
        b=Yu07IIG6lh+2bBv+e1ywOJCfAWs3S8VpkOLgRWYF7dzeG5RV2wQtB3meIzJPM2CsuO
         L9kHc4ZX6MOSKAeIQJcv6YbcOwbea4nvnv7o2dYntjGeu0n1on5RpMGGuTASfqIDqBb5
         fe3+VhOV1tRqC100nFEGb/lSvwBeRwAMRPpFDv+BgsRRNKy2Kl+IvxXwXchrJkmzDg7w
         29axfFIae0kvVTncBiIORHkhFCZvRZEzVoUFmMHN68Y8uyM5hm/yWlC8q2pY8kI4H2mQ
         g7oLR5G2UBYAlC86SR6IlIPXeSAvzNiUQufybUcM0x4MorDZuIQZullzaEZjMwJ95uul
         hZ7g==
X-Forwarded-Encrypted: i=1; AL+hErEBuTHT2rNgW5a69Ydzpx4iAhpUcFLhgLhRmNK1iSBuw9f3vnq44+HIRmztE2C03nSuvNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhgrRFSvv1kF+CHg6u0sDXqOoUkVgUMUOxF4VTj1T01BpsaZBo
	1Q5YOhUMyF7m2tyESudwpDfcg2jSXse4nhW0Yf40oN2OeibTMMjKVdy/0zLAhRMrwfw=
X-Gm-Gg: AZFdTZewDPfMRdM6WthmtSy32OM6PoM+ghn7qwgQbV7yYDyo249IwNJnQKsPKsLzamI
	Ym7mDAFdvmbjRRDB4SiZ1tFH0IZTqzdVZFtZbwBCpmjeam53E9beDHY0uFM4y+jvNvpzOhvKlOv
	DX67v+5e797V+uU/JDX8SulEMsnSWgLerwXElyb2X479yykDxMnR4h8i/o1U66LZ4u26Lcfl8Mg
	XBpynK3TJRBvxijQC4f65mjlvdv26ry/U+mrml/tgqprDUjgv+EpzTQYZBlti8KRihSwPS3hq6y
	w1DSc/Rrm96aHwnyKnIv/AMCF49s59sYW1J8/p5T/sH9dnSs3vfQ8RbTZZJQ4JmqOyjD2P5iOlV
	sLQrWhb8qquD6t1LkW6UcaiNEWSguPQ1vkimz5xfhTQfklqP3Mx00Q8bDdGB2D1Des/O6Wt89st
	dP4UmCu7Nqnz9lO+J0sTjwNb8tusDOtEPuyArfH9XQYMnDARopYeNREyvC8zKR6HFx5frsKrVG6
	SeNalF29d0UiJQbXZnOxzHv1xoEtAMtuDafc0jnmzH91vj1OZOnjgBSV6j2HqxM8HzVGHBgnxbT
	0hm2xwLo/GK09DLby0SxJdtsB4hB4hHO6PzfvGFzkKj7cGeZ429Bq1Ete1zxllYO7ndvOPvBFng
	oJkkQ
X-Received: by 2002:a05:6000:1885:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e4e5b465bbmr9675014f8f.26.1797198415042;
        Sun, 13 Dec 2026 13:46:55 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm6454135f8f.54.2026.12.13.13.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:46:54 -0800 (PST)
Message-ID: <022c9308-4859-48f1-9480-82f5061dba09@blackwall.org>
Date: Sun, 13 Dec 2026 23:46:54 +0200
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
Subject: Re: [PATCH bpf-next v2 11/12] selftests/bpf: test XDP multi
 attachments
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-12-razor@blackwall.org>
 <sashiko-outbox-267286@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-267286@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:27, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: xdp_redirect() redirects sync_rx() marker in
>    test_redirect()
> --
> 

I think this is fine as is unless I'm missing something. The marker
follows the same redirect as the test frame so it should still order
behind it. The check is meant to catch the wrapper passing a
redirected frame and in that case the marker would be passed too and
reach xdpm1's tc ingress after the test frame so the check should
still fail. With the redirect working, I don't think anything is left
queued at xdpm1's ingress to drain.

