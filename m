Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896879;
	b=A+VJOIZDb2jnthlA3YOxUlRlWG1HnVWR2j6pSIG3jyHrnV7yVcxryGUkWGP3I2K1/69J
	 t2iwykAGLIuxwjCPeps+UvMwaw2i1yq4jYBN8qnvE6zYFTk16D7AzUjp/Ba9dWq1rdkSU
	 11zw33cmkdRTV5Ib8nnMLkGiQY2C9m6M4JeA7oFlqTavJVw/Y11xB1Lmpmt82aevZCsZK
	 AoJbSw9JdCUcJ14/6H4ZerXJSuTxBC2tpkszhavsK6HD2ahiG5NnWTa2Fdjk6O+g4GE1J
	 o04SgrBnnJ9msXWiZVQbfGMcGE6fHvx6bvdNEkj5gPpvc9ra/oOxo99dlaZ59eH7GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
	b=d6/wC6i44zaZh5GuCYYtbA1Cg+CVvOtAKyZ35mrWwg16Bjdpwx9CTCc3q7Kg2xpRe+B7
	 opMRJNH/RQpDfWZg8rhol2R+14qaDNi7L4Xcs89eVjg85LkezkXIG3aqzxjTW1715UFns
	 aRTlf5vRA1VHHbt18OXRS0wAnOcMCupj8HenRaTVdngxksgHsJG5nKSIZjGu9d/oTbqT2
	 w/AqjZKALcazHeuoQI/DzceEjEfcaXOLZrioUA7m85hBHpN6it3MJQoiaerqsji17YurJ
	 j7WofgRxMYVt6gd5+kURl+UIHS4R95AeYYst3Jq3OzdBLlxlhGQFWORB4TcVX1jiKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGR2dgRx;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EA7606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EA7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGR2dgRx
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71cb9ffaa52so1379567eaf.1
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896878; x=1799501678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
        b=tGR2dgRxxJxCduI0gwI105Qn95ER77LUWKm49dlHI4vIj1pFkfEilDnX7nfiwpzqmA
         Vk0/1+/rmONfqZl2r5dgNWkHDRb48XHDzkHAZBJQNYQyCukluEQArNO2ieX1gbnXvjeC
         2/hJ9evDo43nJvjRMvbvIzJa3/O21ezHB8YZH7XC0CtOMN19HIuK1Sic8vwreDpGqcNx
         plAOCBxxIWsc4yId+MXJrRh1GDzJ31Dgr9NNqHwjex+jEdWZ0myER/hOYue4hGagides
         6bASbqgJgbHXg2O3Yfc12qGss8gZOps+nHrlUYzf5j9066KUcdK0Cld1Dk9mTGiGd70H
         NaDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896878; x=1799501678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
        b=AKVMPTLd5vwe2MBG585aOG2Oa9QsLCUnC9uANuOhJq/VU2wmyX+ikochgVcADjFjVP
         K8Du7AirryzaYFEZHaB+2U/AjkTxv7IB3IeAeJ81CJDYLmQ6EJ2BwJpW6H4KSQlWDRkh
         7t7Ex3dWnMUSqmuKALMVdClx0Ij97+QCvH46aOlT65oHhuOY8lqXLl/5IYTEpuwAL4A1
         hbTwMHTu4fClkQoJT1TiJY6ZobMtYFG6vlP2f+U4uvG9Jgv9ZK9BiUyrTsptAgDvKjFS
         QiZQWGvSsE41Bv+d+1ab0TQ8arRTlJfMDEqCvkI/q15sNS+NVyMpDdRVJRKmy1HTbNtv
         fhqQ==
X-Gm-Message-State: AB4q+uFrlq4mu9+W0ZcJPkJpChf/Ktk3+Rmel1jyP4AVu26eojcT4wi8
	9kDzh1YrX0F6mpjmJsliauqT1wluZ0wGrrkKuAZiRbAm0QPbI6MD5dYTibq96YjtSXs=
X-Gm-Gg: AZFdTZcr1xB+Rm9Z47D7TsUx739fI2M0LA8DrsQw6CikCcYTIl7iHCvryJl60x71gfB
	lK9M7JTnpuolffxFS5FmsQqmZmlfdCM0MaSs3co04f2y240VYynG5UyQAtjNx0jEX+YTeJ0VE/J
	fVnq0iUqoTi5jkyzy129k4aodaLSnMBo7kM6IhXJYc8EdFGgXOmDxTWh9Z0vyClx46ITaAwsexx
	zoY7+Yg5GV25losLR27c5HJUUWmBX3/iWMJWg8HACZx83FDKlO46pOmwt44aRI2QjZoaW0dMv+e
	yN3TXM89MkJKzgkFyFSw0dGwSa8cwNG6cK/IDXYn0wVH19xkA9dz/bZa3nH93E1NUoX30dwU24Y
	R5E5MRZsWYIakVRwtXG9KPi7E+LWkPBrCfRKDTTc4AbmRWMbPU+ZIsHLyn0JfSQWAgiXfz1jaus
	ge3W00Ojcjxwoa0GviMd8B2SoSi5WUro3+guWEexsTszJgxmGUYbSdSfOw5qiLKelsIhf91tGHy
	wXcyIbbXwIAgGHNjBIkdkgeNXFAeal/fW/DeOMg8ZwfoQ+F+xFWJKoeciQ+KBkudD57gq+ur1dw
	F61jg0bzHQ4WXLKTYXcxE0sgE/VDC7ymJKmWjK9eDOb2oVtxI0OeTQCVPvSre8aoMez74wYzh4x
	jVozMy3VkqvJMRMzybV0GWpNWMEGibW9b0XcfrU7tt/BQuDmW6k2xrsycZrY=
X-Received: by 2002:a05:6820:1347:b0:71b:3f6d:610e with SMTP id 006d021491bc7-73ac61a8205mr26296229eaf.33.1798896877888;
        Sat, 02 Jan 2027 05:34:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm32546024eaf.12.2027.01.02.05.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:36 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 10/10] selftests/bpf: Add tests for the ring buffer record API
Date: Sat,  2 Jan 2027 14:34:34 +0100
Message-ID: <20270102133434.801732-27-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293051@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <044ec57dcd3ac281bbee35a4a9ae6c6731180e6d.1798645332.git.memxor@gmail.com> <sashiko-outbox-293051@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:15 PM CET, sashiko-bot wrote:
> [...]
> Should test_ringbuf_rec() skip on 32-bit userspace builds?

Yes, it should, thanks for catching it. v4 skips the test on a 32-bit
build.

> [...]
