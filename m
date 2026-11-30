Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064870;
	b=h2v287rjbnvsdeqCsTsRlr8EfWcbwa3zqHPr3VZbgzhkWP3GIf+vT9x4geL+y2hTZ9uU
	 Mdc9oILX6hsxCQwnEGHnyEXNgTBbcqstE3hsggq+ox3VMmrlGg+XXQAl8Ym2cpPiatQOu
	 2Q1NPGUoxlJOmVtEMsYURDA3ZiFrHTPg8puznEfebXuscmKa8BeaLmJrDFEY1kHpFox+U
	 2HP4uIpyDGSBKv65ydZwMmaV/81HCteNqHQ3t9pCuGdge/EJZYpbhi2/EZ2N1aecuOHtN
	 VXERj3HO8SkEPG4r1WwfxNwSPKZZUbfStgkE3ZboipkLmdNAnEaRAEq/pMXlaFJ2kwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
	b=Qjanm5H5zrwLw0e6KHwQhjlQbUz6A2CruFPZxzyDXBCJHhK8zi2UeKhpBAVKF7HAhjuE
	 ZrkGoQybIo9HXGFONPo17eVks5w7FccyxioOVekkswBwsYpDBML+9gFG73+bscZkoAdlI
	 9ukbI/unKypYyVycOk/8UrwsT4r/qiu/1DhDkFHmT3wO1+HMmYCjfLikG3gKrh085eJYh
	 U/SOazIRCaYqNX3GaAKS+sDKovprIjmetWFMJVdN+wxvsBDfyT9SZ/xpMo4Xg1cqmOqSy
	 awCAI4HPfJvFjLuFQuf26sCTDnIuAo5/xrrQcEG5Ync+VsrUcE4kkVujvNCAnlt0VvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cizPEORj;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B52606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 18:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B52606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cizPEORj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so94167035e9.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 10:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796064868; x=1796669668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
        b=cizPEORjqejISB9crSJSkbc+j86zZti2uceiJFmB1JuY+ab71hf6I0cbGGtAkzT+n0
         4VMrPR0w8Q7x4Biw/KvdbcYqdmrNClGiaNQwTFC552wZVy5MxEGR9eui24guksR4B5nS
         jNHZlUsCIW36X+ZzLuU8heJo16EK1/gcAGREC/OBZsxodpOGxwQEVyjpNMlo2dm/vF9Q
         oOsJlJlu06+9mvj3To4OEKvV2KYXbC0u/Z/RFwFx/NLTPe9acwb8Xa3+T8q8KiPqrs13
         AleMP2t3BwFjlaT6WNupgDd3PQZS7z6idTokfRk1iJTMU9UTp/NaydYfHBU+a/47kNZH
         oXTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064868; x=1796669668;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
        b=nVFwvKEz8jdwEhSPTOK5g3rzaDqWIiYTU5/1UD5Feia9ZnoGMflH0X9tcojoT8TqBA
         /NCUpCtvzvukn6G0KKL59aN5zVlSz/q9a4OA5lKAnoKS8vOq2jxAgpf8O+YdlPT63yP+
         FJmF8IoiirExkv7mVBDS9eaa3XjvBWRDO79+rPpfXpT1JM1m8rxvmCjSwyEkUtnyYrIh
         tNZps8nAl6jkEfJR0TgTWCYLyVyq6uouy9saplRVu0BJP6bvXBjW/u6sm6Zo0kzeOIbq
         I7SBzCDD0na96uYN2hkKy+b8FtCPM2VxQPbEC7Rf1eb6y4jsku/OtPE9LHM3U6d9krOr
         LHTg==
X-Forwarded-Encrypted: i=1; AL+hErFRL8kUXHrZAc+D4LkoUkmzR49Cw06iUzkLGq+B3IeYTIY0aoN+KaI2o+TnBTU3UMGmkfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9727/2orCYGkJDNvyHsF2f3hab+32jy2Aeb/ypJQl7tS1n/ig
	WYJXCjK8rmsy1WsViGOHwsLpZmCjSmffBq30voXmeYWTE+y86dpaEq09YUhkQW+0wK8=
X-Gm-Gg: AZFdTZc6giyvijmNDMNunXviqnrlak69zrBc+yUwGH3MWp5QIpp5/XtKgxBPc/68g0f
	8NrFmntksjXKq0pxfPa1F8TofcufZpesTOM1STeiO8VbP7RNcIq5l+8JvcOvUmmyLTM5lFmQvcz
	AESAhH/B7MOg9g8INBItpHliJt1yvRwWJJ9u1QaAlM2dj2M3eGatdlB0nFQJ256xYzAahlLf0Wn
	IG6XknVr8oGOR6Zq2k7UABLk6Cg4RVrWW/7mPATGriKQbJ/c3SpIOLlv+i35Mt3KIkQRaQ6Cbq6
	Cqgl8X+U4B8JKxg+p7GKZqfTPchFNZ2KhvQgqwhc/jff+sgtJIRe2xO+CdcNT3k2XIR5WjVaWpl
	B6gBHklBOAZMyLb1PgU44Rnuz7jgO2fSnUtnMteSo7bWs5zYywRdsES/yLR7j50MSrNRjJ84+gi
	AVnM95AhXB+8y4Dkibm5esMvwZrxRp8PvEITC5PRllyNm+CLZHcFBUE+UK7WW4vmS5sY5BYmKE6
	fldH05OHWduFCe+faq5k+AlFFKhwk1vqjqstCZFF2if0SUqiqoXhYcHtd/3HRllt/dx+n2qc+vo
	7HOq3gE1PhHSsrDAYdI0WIwO8ivBNyQ3RW3QqR+Lu1V7hEHP0+XnGRxBkHU=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr716391355e9.31.1796064868133;
        Mon, 30 Nov 2026 10:54:28 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm238372415e9.13.2026.11.30.10.54.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:54:27 -0800 (PST)
Message-ID: <3ec7a0b7-a10e-44e2-b862-13bce06e0264@blackwall.org>
Date: Mon, 30 Nov 2026 20:54:27 +0200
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
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261130182424.2879469-1-razor@blackwall.org>
 <sashiko-outbox-241865@kernel.org>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-241865@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 20:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] netfilter: nf_queue: use-after-free of syncookie reqsk listener
>    in __nf_queue() [1]

this is a pre-existing different problem that will be fixed in a different way
(already discussed in a separate thread)

Cheers,
  Nik

