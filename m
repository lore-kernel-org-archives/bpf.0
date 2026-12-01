Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140658;
	b=sLYxqzw4mYR1RZF3zoahO/l8nBXoReMPrqiVlKdi3YBd2j5E9rnqsvp/z1nIoCumSwSj
	 JasLuYbKJCaEDN8bx3eX6+C21tsA55gTyKkMK2kWQAEt4Av8demS/j+La/m6tshyeV+8t
	 vV0W5h1bRDdftOZ9np7ET3zzP94HZWjL88qpVK+2KfnGPJEb2sNEq+gHj7GzfnCXaLKHE
	 hrcoSoyhBqbDwR0Rqar+YarKNElH7cfcvlPn853eEI4detrx9Jb+JsY0ZOugO3Bjq0RnL
	 YBxiBxL9clZViQq/juhtE7Qb7j+BLk4nig70slN+psBWdEvl5TDZa6mIKejTdH/KRrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Ej/qanPXJ2budkth0Pi+XtqNSmqJqEW/6y/+vg2vEQ=;
	b=ItOaj7vafZMMFNcK+RjMRwmnZel396+vf7Zg4TnB4vZ0Pzh9ZtoUXWwo1AxFol6H2yIn
	 /eN9gkrwJ0cfvAjWh43auNA7WzyECDRmrlMG6sp/Fln9eN8RNVEqPxb1JiA74h2FGsSCo
	 kJUesTA/lA0EvZs8rliNV94l2SI6TWDBFfZ52dpkHBwcA0OdmWeCRW8mhnPCjvu7k+C/0
	 Ie+3UWHwhaWOQReax6r/DKRERt9V2IE0lewcC8KFXnYZx6/oVRTjjNoeUSADZ2XP0Moo2
	 t8FjHaQGdXenV2nfFeSPE7AfdFDMDwl8SU/F3RWj6UH6FK/PMZSps3UX1pWuQvRENJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B61SP9Tl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDB8606A31A;
	Tue,  1 Dec 2026 15:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B61SP9Tl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E0D1F00897;
	Tue,  1 Dec 2026 15:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140658;
	bh=3Ej/qanPXJ2budkth0Pi+XtqNSmqJqEW/6y/+vg2vEQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B61SP9TlWdrHDDW655QutCOhNDhHtCgETF/XcFscUj+hRTRQ3dkctvKQB2FJQvfGS
	 5JM3mzsXCVA4GIUqSF5UzkpQbPEKmPzQ55uTaBEcOnGYKp0SJVaN+4XKOCII2h2z/C
	 DJrd0iFLpLtTBWXyV77lHRmUgLoKbpo1wRWzOTzJMQBbmNOkexWh7W8uilb9p3nl64
	 25htSu0ailpUMZi8pMzY+8jdB9WrTYGclcWrPSjFlK7TDGDK7d4CiIvEgbSlL7mQKi
	 rXE+1njv1efBuSgXFnMWZN+7Y+g/QAUT/J4QX70WQcre3GiikGd31fO7bMtv9rQaqi
	 gPPv/d/lDQX1w==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org, aleksander.lobakin@intel.com
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, horms@kernel.org, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, clecigne@google.com
Subject: Re: [PATCH net v2 1/4] libeth: xsk: Count each XDP_TX buffer on its
 own
In-Reply-To: <179612875384.3146.6108168327530476978@kernel.org>
References: <20261130123737.125432-2-bjorn@kernel.org>
 <179612875384.3146.6108168327530476978@kernel.org>
Date: Tue, 01 Dec 2026 16:57:35 +0100
Message-ID: <878q29ouxc.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> [Severity: High]
> Does the sign of this decrement match what idpf expects?

It doesn't, but that is older than this patch. libeth counts XDP_TX
completions down and idpf subtracts the result, so xdp_tx grows on both
send and completion, with or without this series. This patch only stops
libeth from reading the count from shared info that may change before
the bulk flush, and keeps the sign libeth already uses for XDP_TX and
XDP_XMIT.

Flipping the sign alone isn't safe either. For XDP_TX and XDP_XMIT the
completion subtracts all frags of a frame, while the send side adds only
the descriptors it posted, so the count has to become exact as well.

That is a separate fix. Olek, would you like to take it?


Bj=C3=B6rn
