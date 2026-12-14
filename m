Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287758;
	b=V+J/wyG7YY9wxeJZWspCZGMVHljc/062mHCc5MxYh0Ide+KFC/IvPU94YWyeTVX7ZZOC
	 J+W5ojBbTDXW+d4zOJvaHl/ud33IoXkgdLu9pyXflHCImOPp9Wo1ekcGkTgb2WIN3GOb4
	 HkUKFU3qSepVWhqpDsu1pZJWBxunbwDRYRBZQTKA49/dhhLEQEsouOGNjpAsyrGXdyrpQ
	 nBnqQ5Kdw5GZm2IhRiRF//fsJK9NK0DAV6EWbSusz6oiBcsVjBfN5SzMJkywEcMTX9i+E
	 7ZU6ClbE1dxi2rGad+KjbPdwtR3m6xjYGU4lwL6XHSPXFA96IrSZgBWDrt5or0h3+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287758;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 Received:MIME-Version:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	b=MZvohPUPLc1lBZ0lf95wfvVwPrFW0KFp09+PecKyGnh6yC+YDnS3sTPmXXFv8HhwVp+l
	 jk5hLGEuUEjHnIUVFE7jsA1KewGP0HCYs3TRe6hReZIBZeix14Fivi64xK/G9Z2xRjSY9
	 5svRBjIZpmUMh0bDjDKnP+27xZtt045fS1/BFJInm3PlPCRdgYv05HFtYzI0pqaRByxu0
	 OgT1rB2oT//nshm49L7iNFJ8uay5G6rQn5CTOit+CGpITQIzxDf0puD6/2PUrHjiEfA7+
	 9kJYXPyjr63hGrntIAOtUxti6iWq+sIXsWR4uyVHvzlAbmB7I9eXIljYswrI800/i5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9F1606A324
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE9A1F0156A
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287758;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	h=From:Date:Subject:To:Cc;
	b=dLj46659hL3Mu9EqkT9bdWJ5aGICkqNfwApkkpF6FOhPNLjM2kcJJqQXKqfLjz8z/
	 SR+EJJ51r5v0hahiXvTFBXCr8e7iRBTBdgpJrp/JtdU6GqELMQP5zXSGSQvIUCLPnM
	 +8zTcFFRPGCcFfyN67vgU1x58kxbEHrvQF3OJNZpAXX/d/3a0DoZT6sjLgkjPwi9Z1
	 u2GFJeQzh71PXlInJE8bU+PTgR3PUbf0+8/6c0RK+ZYqif+iF0Q58NVbpbWZulCBRC
	 YIisyWnQAtwl9NhJl2GGBSMv8WDNrD83LY6acVdr96u5fvZB7Du7hne6FwD+Gujfw1
	 SU1jLKvMuN4qw==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so1730921fa.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:35:58 -0800 (PST)
X-Gm-Message-State: AB4q+uFUzs7i/Qk2y9kxCSR+Y/L0UrSVKBG4c9KSav2Z84nE6NvZ6uBg
	7LG0PZU+cjaGCMEtbKm0OAar0c359Ze/mzRkl9c+MpE36j2n6/I9UHJqxZ3WV3XCNxWmp76TKOX
	DTjrj6vGCVVVlHNpD4ecH1ymyIkx9Puc=
X-Received: by 2002:a05:651c:a348:b0:3ae:25c8:dc6e with SMTP id
 38308e7fff4ca-3b875829253mr1451951fa.10.1797287756865; Mon, 14 Dec 2026
 14:35:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 22:35:56 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tamird@kernel.org
Date: Mon, 14 Dec 2026 22:35:56 +0000
X-Gmail-Original-Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
X-Gm-Features: Aa3M54ocCVh9b18x4CDsnBKdsEGJFGnZjwwhLuz-2gNNrWxOmdqPc5Yvd5ZVFpU
Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
Subject: [REGRESSION] 6.12.122: bpf_perf_event_read_value unavailable to
 tracing programs
To: stable@vger.kernel.org
Cc: bpf@vger.kernel.org, regressions@lists.linux.dev, 
	gregkh@linuxfoundation.org, sashal@kernel.org, yangfeng@kylinos.cn, 
	andrii@kernel.org
Content-Type: text/plain; charset="UTF-8"

Aya's integration tests started failing on 6.12.122 on both amd64
and arm64. They passed on 6.12.121.

Loading a uprobe program now fails with:

    7: (85) call bpf_perf_event_read_value#55
    program of this type cannot use helper bpf_perf_event_read_value#55

182d92b1cad2 ("bpf: Streamline allowed helpers between tracing and
base sets") removes BPF_FUNC_perf_event_read_value from
bpf_tracing_func_proto(). Upstream, ae0a457f5d33 ("bpf: Make
perf_event_read_output accessible in all program types.") had
already added it to bpf_base_func_proto(), but that commit is
missing from 6.12.y.

Could you please backport ae0a457f5d33 to 6.12.y?

#regzbot introduced: v6.12.121..v6.12.122
