Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410750;
	b=XKeTGsqK+0W8NBVkNdGs+mWqQXNaai/4wi1hFArZDEbETWAi1R6xJl9CEUX4cIq4tiiI
	 zDBt+MkbChFhRvmNLRkt4RGr2EBgoFD6+KvNpPIE/CN8h8k76EggrYHibNa5yoV+R9so8
	 ivDy9fNoiOI2gB8IyuCTe1fo7F1z9GfIGdNQyM96j1wlILrbfkUY8F2Td93bjqHONCLlO
	 jZI5JyPMYmxXNjn6jNgl2ckE0LL8m/6iKRXJIN42UG/XZgPymFHZ2L/qH2s9EomY02O+D
	 0S8qXCOdkinOlvaxkC7zgcThcnqHPKaX6/Kz+Gz7yZp+VIQ8Eu0D3xTvY1K+uKMmNKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
	b=LawGVjdlJGjudjbsdz2WEtqK5IHikxg6FwEG/VsGsNp+t+t0ReUawpoldrRPB886u6Oc
	 r0d2/vL6w2FuDg7FQ8to7Ts+qog8vRefX6kSPY91siR7Iib94DbxWagPtTswjkSGSEU45
	 o8E/A6px+3dLZMzlnvMgOR/8CDM19hkS8JQuCv1YNLWsgziT/JtZtPiXuL+xUEuAVKXwY
	 2r7gg1ZexaL5pqglFVGo/8uA8rYHZXbBBpqow7r/lF1+i48Qjv69u3cL1VNHRJtpNAx6Q
	 y9f6H283qvk/GPGr/W4bGbXOMgByO6AKHGvH12QGMM3lM4C+9tyR7xcrkT0XSDq3kwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7C4606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1086a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410748; cv=none;
        d=google.com; s=arc-20260327;
        b=ABn5rQRGHYVXhILS4gIw96w4muU7YMlD5ZtZlreXFLJaiIvNUMOP1JO1NzJ8pAFde/
         IWx+wiHSrB0P+sp/uXi/Oi6gpe3qIu70oi2tSmEKROhDCNMel+g010dHtOLzIuT7zw/l
         qJvzJrrpaRUx+1qIGzsCyfIgZjPl1xeKuqGS35GA7VI7iX4JIuZO/3+sfk8ztTlvzJIN
         GhU15fKudA1DuohlBQKK/kDGfDtdM85Juj6pk8BaU1cX9Smf+6hPZvlVMgXS+IZqKnl/
         vKmhCmDJ91js4bVoa/uvevHu4oMzVzBWb1F3NNcJcRsdOuYkkB/q0LDONQN/Dk1VQrah
         Y6oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        fh=0i+VKbUZjEyAdTXddoSaOCoJa6NayUyaC8vUlK0N2Bg=;
        b=l+wxJC/Ga6VEFNsVV0Aja2jZGCSPWPcihgEzHPFJn3zidlCb1xj4ybQpBHn+o4bYTd
         B1pLnpSAyGAhela+VkWbbd+DN67sJeSnD2i5w/N2YP8vL2EGblcnwROm91tUeoMMUjtN
         LC2B8eVCtdgD8KJEBBjDyUjxtNip7/U9jd0BFDbynV1FYq7i9aPBDUWfxCZ1FxIuCKbs
         TaZR6fw2WUE96u4I6lYXjnaBIkp7anNPyQ5vTHRCH+H4/KShlrDwhCRDUFl3Gk1bczlf
         dw0rvF0fEzjWjqCbMUueD3rp14Gp/PWG5UniFVAC5K4K5frYLcRtkiKRwaFavCGw0K9Y
         D0BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410748; x=1797015548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=T6lolf9feoVZJvuh72DUTihItwIDOQ78Sla13t9XYHHVhvH//aQsc7Z95UFcexweZd
         RY0Ru6Dun26tXokJUl+yclqAkwdL5H2UfEsbCcDBUCkYyaG/Tk/sqeA6crChyrH9nFyv
         LREoDy1H49R7hZPBVLwe0VCnyTpzhF03K2vfpqqQe6cUZMDLZfTovOlyZU3n6dLKVRCr
         TPmtdgBTukmC/7skFVAzbgfsYhAM3TT3UtXV7CZT93CriSdreYfrTU2tqdaFn9y/Wsae
         ZfGmjrwaVk2KpigXHlVUeRGnF9pwgJKWFclEZ6S489aGHLCyOAx9T/5ynODSINIEKIgC
         q9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410748; x=1797015548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=lg0X4MjwJ3x8Wm7NTLRBD5ZqFiORyjArvtunXM+js1dc5pObrnoRVAQ0VU/Gq6Wx7z
         I+VN7qpjyHK6d1GQydB4j/yggkygeXbMlr/eeTm2cTV9IGmLbxHlCP+1SIi4QHsmPsDL
         fn3fU8OlRCFYtdWkckcjIU2beHMR/G88gmFzG1RQ4oZgXACY9IVUIkhfspYu0niTYsdD
         sov3cz2U9dQJP6cToQFu0XvwLVUb2dhFeJweA/hPXS7UpVY6XC5PJCxwPA3bCtOYr8AP
         ZUAaDy4S3F2j2gnt0OTqCcbNe/NFB6odI3+0PC8nVxmserefiOmZq+5OkYxyY4zV8Jod
         asKA==
X-Forwarded-Encrypted: i=1; AL+hErGsz/CEmXPzSsjuQviTyR4e3VHNsbG0n2hQaePQyhE9NY4LTEQiJqMlj5Yim32bRmqo7Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sq+0qOmqF1r01TcTUK9Hg/6Ieqp8jBRmqaGXG6sQGMu/FADVd
	95/FrJqSuGNlYr2UPBMVIVWx0WFMW2d4wQlKWynT1xQ/W50InQn6nopFa8ge/vEWNhTjdpSjkSb
	H2fovHSYYhiUd1+nACe9VyclDFW3+ZQYInPqVHAsa
X-Gm-Gg: AZFdTZcprHsZXmLhAbPgaxF5t4KQl8L7+hqyHp+eP4jpwZ0GwxtYxK0kIvGxv9Wg/kG
	yckPipNokk288qtCdXUPnrE3rZ1Zl8IhtzqQmIWifjtbeRwaljkz2q6Ryv4G62lxOLsAByFVqL+
	cxTmoCWxzGGH91E7/TTCPcYu2uoH61XQAfMvGraIPk1gM/t3aWWW6ZSR8yX4JsNFBvmiFwbSkRb
	NHNGUPlICUWWjDbd35X7CJ/BUcqeZIVZ+Krp5nlUHxXxUlgwN6jBRPdhqblfggqhiX5ECYmVHUU
	T0/ydKJCLm+8+Ik5NT1vXAbTcifKouRPCxaPmWVgzbQm1hARBWuwmRecpYv79gqlvJ1ClvWDWZ7
	BXdjRtWnoOGcWiS9zXinwhUwIiffcizEf0u90CVkEdAB2UYI5XK7eKGi9ecmDGBqVnlv2mBgdJ5
	Ex1p6fbdVIy3TBUL6YVYRvfqusnTBPDSDdFnrNraWIpqygd+A=
X-Received: by 2002:a05:6402:c745:b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6bcd92d2f32mr2295a12.5.1796410747673; Fri, 04 Dec 2026 10:59:07
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
In-Reply-To: <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:58:56 -0800
X-Gm-Features: Aa3M54oP9cjH_LUsQQufMTVSXRaKNkOhXSTwJRPM2-n3yFVLsNEDc7KnalxdkcE
Message-ID: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Scatterlist and sockmap/strparser consumers assume skb fragments are

Is there a realistic path to get unreadable skbs in these code paths?


--=20
Thanks,
Mina
