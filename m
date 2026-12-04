Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796423084;
	b=bc866zDx4gKL1QK6olzH9bYzpqKIik551xDBoxL8bx+/2q4SQLdGqQImWG8xGPJYYxMl
	 Se91jli99nHkEg9zHiya8qbhpF4ptBd/sKaXmrw2MjbNWDwxhVj2e/ttuBv1dimuGMeuc
	 +7JNiJ6rFD55SqYY1UNZe02UndjL6qTo6UIW46SsFPbZPpsj5RhboYBIgiR8JnhFPNfsB
	 NEVPWxLjQOXbNgqVeN99Nez20LQDZQQ+oc/cmWOIYxfTanHBysxiRYltTlA5hmJFx0l15
	 fG0O0o5sZEWhakjmbPY+344/cZG2K2DePAulcf6RXedoPWQPBJRs6Of1db0AUL6pwWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
	b=fTJtaWojfHfRHszsqhYJFmnQ64OR/vcM+VVtwVEGt7RECGDO7rxaKicDnLzyeqLELk+w
	 hLXcAd4UOFbkFWWPdsqWDDqSZC62z1XwkIiNel0rqeb5FwCDXGkpT8YE7pa7tyeJHKqSi
	 07WS/grIOQf7S7pvGCnHwy0pGPCzSsRFzCdlb44wVKFomG4mshqSdeh7mh4tE4Re4vChz
	 KTPS8qVAgUnHwwdAJQEcWaiGHQYNc3YRzSig2npJbkuZQlLWuZ8NyuqEKs/J1zxNVdL9K
	 aW7Me/D/lxYheY+VXhr97QuXb8vVPxQPnvdYrEsMXu7eEfo9AjsrzsE2JqKPhHv+t9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7273D606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7273D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3908a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:24:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423083; cv=none;
        d=google.com; s=arc-20260327;
        b=MDMnvLyXDb1lyI+4Z45ZZTa8qLd6KJdmY5/6LGa4fdSP0nrUzOuMrslA6TR6RBJgv3
         sRoHM+nWK5eOeztp7ujsuIZ0neQG+B9BAN7Tzm+F9q/QaCm/WVs5WS3lBNj5wPbX2/Ky
         XnBZVwP88IEa6+pUugM+S2dt2wpoKJbBbmEMZ5Ghu2eD+2+C4Bh9jNZpX01B7ClrdcJB
         zmM9YuM6jqBcJYkP6Cp/Mn5WC5KCfJrIa2MKeh89vjAafLyJnYoHQfElGUEsR3MD3RAn
         7Cc8y8rcwF1EsPyvREegnvKY1lol1X9L+hCdTEBaTLUBnC4XQN9Iz6NmGQK1yJFRS7bI
         u+wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        fh=uo/qImsnQzfetb4RIvhNd/21MKkVvg5J3jvrfvGVUnU=;
        b=eXohZFxpRgyZratvQT/HSwBr0hBxBAOKwzozhDFyuRRhzIGgnQg3Q1Uqt5ikHgtBWJ
         B4kGijXXsF8WY5a5q6jywPvDeruICEo2X9osMkawEfUiQr7zgFyLLNGw7qfsI8XBYbA9
         vGlx9SqDEqLek1HkP/46TycIGLMYHTyLhp68IjGZcARotM945HWE5I0Sh9eqMIz7jpHj
         Oza7RVHX+SnMrDTzZE+msi14bcef89z4F2gjzuBD6cP19ahjKZq1jZTHyFqbEhfiPzF0
         S6slqnp3UtbsRwEZHsjvhzJDSgPpUNv3ahdJUWQGnMlfxZanYYyPc/cntJP41unFfCT7
         nu7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423083; x=1797027883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=LeZpcpQtCv3J/okIz+IMzdZjGNy/UpIxJqLEgGYqVwGGuwpR+J9PbwQjhIYKJJIRoz
         TsbSizX8K9OGnTqr1PvCkmCq3VIRLwX+uoRrMn54Zo8NDDztsIiayZla/LGu8BCt190m
         T4qE4ILBRDZOHdouuSr5DDR9Bq1E1YMQuix52djpS+zrMq+j6Swfujag2RGs66vAbK5k
         KsamioeGodu2GmIaLobX2BWopb6KOcKVjHHBe0a0Ro+EqHcyjL+G2Mo/18iOI5pSVscR
         G9/7U9kWr6f6I+A5o3vF843lMRswk4a5IkMAfVPc4aObSunu2KUuCPVEBwmRCjwfcg/O
         zMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423083; x=1797027883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=wdyn6F1zKL0VHaSHok2+txk39u3n9+k8GxN6HQqBLEyNwU9stXkgW4Qcx428Za5KDs
         byw87MRTSTKqjNoD8o7Ym5s6eeRWj5FVwS3Uv/bCMOjgs3CubNvsqmN2eEPBDwDCP0kR
         TFR6q0lNICQ1v6nGZuUfsYiGseJ3dTqAdEDR0uk4kw5gwsAp/Fbr1H76XOaqBGluZOf3
         c3aPh1ere6Y7X3hvb8p6xF5CwG/74Gwe2EbcHWutVg8qqtiQyLPahXL/bSMhl6G+vP8k
         JzozeOqbZ3AEJJLN+rqOhQHL3WVxJc+cAq7hrRD412ZEEDFIz2utfDFveQ1LH8tzjsZw
         E2fw==
X-Forwarded-Encrypted: i=1; AL+hErHdX4Jvqa/IpNoTnLNJAVh9nvMIkSm5i65Um67mh9uM+ol0y1I4JoygYSLnmvRrO3XwDjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnVgYzqsToEZOAPBtGkPvQXyj0yg5RwjITVJDF0cnLidna7v2s
	pOOfG1jPyvoxCq2Tya2l/99coQYU7kL3xByc8Il39A4Ag4QIUhSXiRIhqZk7ESMawZLLQJgFcIH
	iaLocG3B+HsG0zH+hVfGYKFy2m9s5pZz1UavCK5LF
X-Gm-Gg: AZFdTZfzXuNw7uiZ97x9s9e3+xDPtG9RO1M+v/GtsOy9i5GA1NvLS6k1l6QU3dOT81k
	U1aeWZy6GJHwc6+zksEHMA6aql5g8taKXEESJpgjUm3E115pNPKaqhgMJ7KR4an8uO8f4Rj5YLs
	3d6nJ6lVrcHuyhlpKKdfZydGwHE111jK2xSOxSYzbTws7Xa/KkXYn/1TfQ9NATfiujwgZoVsyV6
	14rhiof+woMIeSJEH/hBnpp7/5oUcw+cqGvMBSN97ICB7kjPhuy2NU7MemMvLmegerlpcaGzhnt
	pRn8m6taadnbw5zZzLX63FPWH3a0Ufah2nHJpO9Gqxi8TpzgHX1hKAVl9MVwctsp+kYsQKbOYCS
	kDOtypRRYJTDizQ07MB3FVxFxsDZEfWNaCYr/SA==
X-Received: by 2002:a05:6402:4441:b0:6bc:c229:a101 with SMTP id
 4fb4d7f45d1cf-6bce097ec34mr3723a12.19.1796423082266; Fri, 04 Dec 2026
 14:24:42 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
 <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
In-Reply-To: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:24:29 -0800
X-Gm-Features: Aa3M54poLyCu3srdHSvZxikSkFZsytIOcw1LVWTKuNRoKQQv2HwTZuhNM693osY
Message-ID: <CAGWr4cTqg2PKuiFr_x33P=D_7qKj-H07fSuuhksD16=VqcNxUw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 10:44 AM Mina Almasry <almasrymina@google.com> wrote:
>
> Honestly I think these explicity checks in relatively high-level
> functions, I don't like.
>
> I think in this case for example the real problem is that
> skb_copy_bits is failing. Lets make this call site handle a generic
> failure instead of explicitily checking readability.
>
> Probably something similar should happen in all the other callers. I
> think the call site should detect some skb helper failing, not
> checking explicitly for readability.

Agreed. The other TLS paths already check skb helper errors
(tls_rx_msg_size() checks skb_copy_bits() and decrypt_skb_update()
checks skb_to_sgvec()), and the real gap in tls_strp.c is the
unchecked WARN_ON_ONCE(skb_copy_bits(...)) calls.

In v2 I'll drop the explicit !skb_frags_readable() checks and instead
check skb_copy_bits() in tls_strp_skb_copy() and
tls_strp_copyin_frag(), aborting the strparser and propagating the
error (rather than turning it into -ENOMEM).
